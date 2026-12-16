# Release Process

No application release is available yet. This document defines a process for future releases.

## Before a release

1. Confirm that the release scope matches README.md and docs/SECURITY.md.
2. Run the documented test and static-check commands.
3. Review dependency versions and their sources.
4. Update release notes with changes, limitations, and compatibility.
5. Ensure no credentials, private keys, personal data, or unintended binaries are committed.

## Release artifacts

For each future artifact, publish its version, target platform, build environment, source revision, and SHA-256 checksum. Explain how the artifact was produced.

## After a release

Record defects and compatibility reports in GitHub Issues. Do not describe an artifact as verified unless the verification was actually performed and the method is documented.
