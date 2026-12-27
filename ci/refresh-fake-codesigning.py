#!/usr/bin/env python3
"""Refresh Telegram's fake codesigning material for an unsigned build.

Why this exists: the provisioning profiles in upstream
build-system/fake-codesigning/profiles are real App Store profiles with a
fixed expiration date (the pinned release-13.5 copies expired 2026-10-30).
After that date the release_arm64 build compiles fine but fails in the
codesigning genrule with "App Provisioning Profile is expired" and
"SecKeychainItemCopyContent: The specified item could not be found in the
keychain". Upstream's own GenerateProfiles.py re-signs profiles with the
bundled self-signed certificate but does not touch the dates, so it does
not fix an expired profile.

This script, run ephemerally on the macOS build runner only:
  1. copies build-system/fake-codesigning to a scratch directory,
  2. imports the bundled self-signed certificate into temp.keychain
     (same keychain name/password convention as upstream
     ImportCertificates.py), fixing the keychain search list properly and
     VERIFYING the signing identity is actually visible to codesign,
     with fallbacks if the legacy empty-password .p12 import silently
     fails (upstream imports with check_result=False),
  3. rewrites each profile's CreationDate/ExpirationDate to a fresh
     validity window and re-signs it with that same self-signed identity
     via `security cms -S` (the same mechanism upstream GenerateProfiles
     uses), keeping entitlements, team, bundle ids and the embedded
     DeveloperCertificates unchanged,
  4. verifies every refreshed profile decodes, is unexpired, and still
     carries the same application-identifier.

Nothing here is committed: the refreshed material lives only in the
scratch directory inside the upstream checkout on the runner. The result
is still an unsigned/fake-signed IPA that must be re-signed before
installing; no Apple certificate, secret or third-party server involved.
"""

import argparse
import datetime
import os
import plistlib
import shutil
import subprocess
import sys
import tempfile

KEYCHAIN_NAME = "temp.keychain"
# Same convention as upstream build-system/Make/ImportCertificates.py.
KEYCHAIN_PASSWORD = "temp"
PROFILE_VALIDITY_DAYS = 364


def run(args, check=True, capture=True, timeout=60):
    # Hard timeout on every external command: several `security`
    # subcommands can block forever waiting for an authorization dialog
    # that never appears on a CI runner (run #6 hung ~47 minutes with a
    # silent log on 2026-12-26). Failing fast preserves build credits.
    try:
        result = subprocess.run(
            args,
            stdout=subprocess.PIPE if capture else None,
            stderr=subprocess.PIPE if capture else None,
            timeout=timeout,
        )
    except subprocess.TimeoutExpired:
        sys.stderr.write(
            "command timed out after {}s (killed): {}\n".format(
                timeout, " ".join(args)))
        if check:
            sys.exit(1)
        return subprocess.CompletedProcess(args, 124, b"", b"timeout")
    if check and result.returncode != 0:
        sys.stderr.write(
            "command failed ({}): {}\n{}\n".format(
                result.returncode,
                " ".join(args),
                result.stderr.decode("utf-8", "replace") if capture else "",
            )
        )
        sys.exit(1)
    return result


def cert_identity(public_cer_path):
    """Return (common_name, sha1_fingerprint_without_colons) of Public.cer."""
    subject = run(
        ["openssl", "x509", "-inform", "DER", "-in", public_cer_path,
         "-noout", "-subject", "-nameopt", "RFC2253"]
    ).stdout.decode("utf-8", "replace").strip()
    # subject=CN=Apple Distribution: Telegram FZ-LLC (C67CF9S4VU),OU=SELFSIGNED,C=US
    common_name = None
    for part in subject.split("=", 1)[-1].split(","):
        if part.startswith("CN="):
            common_name = part[3:]
            break
    fingerprint = run(
        ["openssl", "x509", "-inform", "DER", "-in", public_cer_path,
         "-noout", "-fingerprint", "-sha1"]
    ).stdout.decode("utf-8", "replace").strip()
    fingerprint = fingerprint.split("=", 1)[-1].replace(":", "").strip().upper()
    if not common_name or len(fingerprint) != 40:
        sys.stderr.write("could not parse identity from {}\n".format(public_cer_path))
        sys.exit(1)
    return common_name, fingerprint


def find_identities(keychain=None, valid_only=False):
    args = ["security", "find-identity", "-p", "codesigning"]
    if valid_only:
        args.insert(2, "-v")
    if keychain:
        args.append(keychain)
    result = run(args, check=False)
    return result.stdout.decode("utf-8", "replace")


def identity_visible(fingerprint, keychain=None):
    # NOTE: do NOT use -v here. -v lists only *valid* (trusted-chain)
    # identities, and Telegram's fake certificate is self-signed and
    # untrusted, so -v hides it even after a successful import. That is
    # exactly what made run #5 fail early on 2026-12-26 while the import
    # itself had very likely succeeded. codesign can sign with an
    # untrusted self-signed identity present in the search list; trust
    # only matters for verification, and the IPA is re-signed anyway.
    return fingerprint in find_identities(keychain).upper()


def log_identities(label, keychain=None):
    output = find_identities(keychain).strip()
    print("find-identity {}: {}".format(label, output or "(none)"))


def fix_search_list():
    """Put temp.keychain first in the user search list, preserving the rest.

    Upstream ImportCertificates.py passes the whole multi-line
    list-keychains output as a single argument (and discards its own
    quote-stripping), which security rejects silently; parse it properly.
    """
    result = run(["security", "list-keychains", "-d", "user"], check=False)
    existing = []
    for line in result.stdout.decode("utf-8", "replace").splitlines():
        path = line.strip().strip('"')
        if path and os.path.basename(path) != KEYCHAIN_NAME:
            existing.append(path)
    run(
        ["security", "list-keychains", "-d", "user", "-s", KEYCHAIN_NAME] + existing,
        check=False,
    )


def import_into_keychain(path, password, keychain=None):
    result = run(
        ["security", "import", path, "-k", keychain or KEYCHAIN_NAME,
         "-P", password,
         "-T", "/usr/bin/codesign", "-T", "/usr/bin/security"],
        check=False,
    )
    if result.returncode != 0:
        # Diagnostics only: file name + security's own message, no secrets
        # (the .p12 password here is empty / the public keychain convention).
        sys.stderr.write(
            "security import {} failed ({}): {}\n".format(
                os.path.basename(path), result.returncode,
                result.stderr.decode("utf-8", "replace").strip()))
    return result.returncode == 0


def openssl_pkcs12_extract(p12_path, out_path, extra_args):
    """Extract PEM from the legacy RC2-40 empty-password .p12.

    Plain invocation first (macOS LibreSSL reads legacy algorithms
    natively and does not know -legacy), then OpenSSL 3 -legacy.
    Returns True only if a private key actually landed in out_path.
    """
    for variant in ([], ["-legacy"]):
        if os.path.exists(out_path):
            os.unlink(out_path)
        result = run(
            ["openssl", "pkcs12"] + variant +
            ["-in", p12_path, "-passin", "pass:", "-nodes",
             "-out", out_path] + extra_args,
            check=False,
        )
        if os.path.exists(out_path):
            with open(out_path, "rb") as handle:
                if b"PRIVATE KEY" in handle.read():
                    return True
        sys.stderr.write(
            "openssl pkcs12{} extract failed ({}): {}\n".format(
                " -legacy" if variant else "", result.returncode,
                result.stderr.decode("utf-8", "replace").strip()[-300:]))
    return False


def setup_keychain(certs_dir, fingerprint):
    # Fresh temp.keychain, mirroring upstream ImportCertificates.py.
    run(["security", "delete-keychain", KEYCHAIN_NAME], check=False)
    run(["security", "create-keychain", "-p", KEYCHAIN_PASSWORD, KEYCHAIN_NAME])
    fix_search_list()
    run(["security", "set-keychain-settings", KEYCHAIN_NAME], check=False)
    run(["security", "unlock-keychain", "-p", KEYCHAIN_PASSWORD, KEYCHAIN_NAME])
    # Resolve the real keychain file (temp.keychain-db on newer macOS) and
    # use its absolute path everywhere; name-only references can resolve
    # differently between security subcommands.
    keychain = KEYCHAIN_NAME
    listing = run(["security", "list-keychains", "-d", "user"], check=False)
    for line in listing.stdout.decode("utf-8", "replace").splitlines():
        path = line.strip().strip('"')
        if os.path.basename(path).startswith(KEYCHAIN_NAME):
            keychain = path
            break
    print("using keychain: {}".format(keychain))
    run(["security", "default-keychain", "-s", keychain], check=False)

    p12_path = os.path.join(certs_dir, "SelfSigned.p12")
    public_cer = os.path.join(certs_dir, "Public.cer")

    # 1. Upstream path: direct import of the legacy empty-password .p12.
    import_into_keychain(p12_path, "", keychain)
    import_into_keychain(public_cer, "", keychain)

    if not identity_visible(fingerprint, keychain):
        # 2. The legacy RC2/empty-password .p12 import can fail silently on
        #    newer macOS. Split it with openssl and import key + cert
        #    separately; the key file lives only in a temp dir.
        print("identity not in keychain after .p12 import; trying PEM split import")
        tmp_dir = tempfile.mkdtemp(prefix="starkgram-certs-")
        try:
            key_pem = os.path.join(tmp_dir, "key.pem")
            if openssl_pkcs12_extract(p12_path, key_pem, ["-nocerts"]):
                import_into_keychain(key_pem, "", keychain)
                import_into_keychain(public_cer, "", keychain)
        finally:
            shutil.rmtree(tmp_dir, ignore_errors=True)

    if not identity_visible(fingerprint, keychain):
        # 3. Last resort: re-export a modern .p12 with a password and import.
        print("identity still missing; trying re-exported .p12 import")
        tmp_dir = tempfile.mkdtemp(prefix="starkgram-certs-")
        try:
            bundle_pem = os.path.join(tmp_dir, "bundle.pem")
            modern_p12 = os.path.join(tmp_dir, "modern.p12")
            if openssl_pkcs12_extract(p12_path, bundle_pem, []):
                run(["openssl", "pkcs12", "-export", "-in", bundle_pem,
                     "-passout", "pass:" + KEYCHAIN_PASSWORD,
                     "-out", modern_p12], check=False)
                if os.path.exists(modern_p12):
                    import_into_keychain(modern_p12, KEYCHAIN_PASSWORD, keychain)
        finally:
            shutil.rmtree(tmp_dir, ignore_errors=True)

    # Apple WWDR intermediate, as upstream does (best effort).
    wwdr = os.path.join("build-system", "AppleWWDRCAG3.cer")
    if os.path.exists(wwdr):
        import_into_keychain(wwdr, "", keychain)

    # NOTE: do NOT call `security add-trusted-cert` here. It can block
    # forever waiting for a trust-settings authorization dialog on a CI
    # runner (run #6 hung ~47 minutes at exactly this point on
    # 2026-12-26, burning macOS minutes). Trust is not required:
    # codesign signs with the untrusted self-signed identity as long as
    # it is in the keychain search list, and the IPA is re-signed
    # before installing anyway.

    run(["security", "set-key-partition-list", "-S",
         "apple-tool:,apple:,codesign:",
         "-k", KEYCHAIN_PASSWORD, keychain], check=False)
    fix_search_list()
    run(["security", "unlock-keychain", "-p", KEYCHAIN_PASSWORD, keychain],
        check=False)
    log_identities("in keychain", keychain)
    log_identities("via search list")

    if not identity_visible(fingerprint, keychain):
        sys.stderr.write(
            "::error::signing identity {} not found in {} after import; "
            "failing early instead of after the full compile\n".format(
                fingerprint, keychain)
        )
        sys.exit(1)
    if not identity_visible(fingerprint):
        sys.stderr.write(
            "::error::signing identity {} is in {} but not visible via the "
            "keychain search list; codesign would not find it\n".format(
                fingerprint, keychain)
        )
        sys.exit(1)
    print("signing identity verified in keychain search list: {}".format(fingerprint))
    return keychain


def refresh_profile_dict(profile, now):
    """Return a copy of the profile plist with a fresh validity window.

    Pure function (unit-testable off macOS): entitlements, team, bundle
    ids, UUID and DeveloperCertificates are preserved; only the dates
    move and the stale DER signature blob is dropped before re-signing.
    """
    refreshed = dict(profile)
    refreshed["CreationDate"] = now
    refreshed["ExpirationDate"] = now + datetime.timedelta(days=PROFILE_VALIDITY_DAYS)
    refreshed["TimeToLive"] = PROFILE_VALIDITY_DAYS
    refreshed.pop("DER-Encoded-Profile", None)
    return refreshed


def decode_profile(path):
    result = run(["security", "cms", "-D", "-i", path])
    return plistlib.loads(result.stdout)


def refresh_profiles(profiles_dir, common_name, keychain=KEYCHAIN_NAME):
    now = datetime.datetime.now(datetime.timezone.utc).replace(tzinfo=None)
    names = sorted(
        name for name in os.listdir(profiles_dir)
        if name.endswith(".mobileprovision")
    )
    if not names:
        sys.stderr.write("no provisioning profiles in {}\n".format(profiles_dir))
        sys.exit(1)
    for name in names:
        path = os.path.join(profiles_dir, name)
        original = decode_profile(path)
        refreshed = refresh_profile_dict(original, now)
        tmp_fd, tmp_path = tempfile.mkstemp(suffix=".plist")
        try:
            with os.fdopen(tmp_fd, "wb") as tmp_file:
                plistlib.dump(refreshed, tmp_file, fmt=plistlib.FMT_XML)
            run(["security", "cms", "-S", "-k", keychain,
                 "-N", common_name, "-i", tmp_path, "-o", path])
        finally:
            if os.path.exists(tmp_path):
                os.unlink(tmp_path)
        # Verify what we just wrote: decodes, unexpired, same app id.
        verified = decode_profile(path)
        app_id = verified.get("Entitlements", {}).get("application-identifier")
        original_app_id = original.get("Entitlements", {}).get("application-identifier")
        expires = verified.get("ExpirationDate")
        if app_id != original_app_id or expires is None or expires <= now:
            sys.stderr.write(
                "::error::refreshed profile {} failed verification "
                "(app-id {} -> {}, expires {})\n".format(
                    name, original_app_id, app_id, expires)
            )
            sys.exit(1)
        print("refreshed {}: {} expires {}".format(name, app_id, expires.isoformat()))
    return names


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--source", default="build-system/fake-codesigning")
    parser.add_argument("--destination", default="starkgram-codesigning")
    args = parser.parse_args()

    if not os.path.isdir(args.source):
        sys.stderr.write("codesigning source {} does not exist\n".format(args.source))
        sys.exit(1)
    if os.path.abspath(args.source) == os.path.abspath(args.destination):
        sys.stderr.write("destination must differ from source\n")
        sys.exit(1)
    if os.path.exists(args.destination):
        shutil.rmtree(args.destination)
    shutil.copytree(args.source, args.destination)

    certs_dir = os.path.join(args.destination, "certs")
    profiles_dir = os.path.join(args.destination, "profiles")
    common_name, fingerprint = cert_identity(os.path.join(certs_dir, "Public.cer"))
    print("fake signing identity: {} ({})".format(common_name, fingerprint))

    keychain = setup_keychain(certs_dir, fingerprint)
    refresh_profiles(profiles_dir, common_name, keychain)
    print("refreshed fake codesigning material ready in {}".format(args.destination))


if __name__ == "__main__":
    main()
