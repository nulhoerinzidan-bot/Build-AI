# Versioning Policy

Build-AI will use Semantic Versioning for tagged releases once a versioned application or library exists.

## Version format

Use `MAJOR.MINOR.PATCH`:

- **MAJOR** for incompatible public interface changes.
- **MINOR** for backward-compatible functionality.
- **PATCH** for backward-compatible fixes.

While the project is at version `0.y.z`, public interfaces may change before the first stable release. Release notes must clearly identify those changes.

## Tags and release notes

- Use tags in the form `vMAJOR.MINOR.PATCH`.
- Each release must have a matching changelog entry.
- Identify the source commit and supported target platforms.
- Record build environment, dependency versions, and artifact SHA-256 checksums.
- Do not publish an artifact as tested or supported unless that validation was actually completed.

No application version or release tag is defined yet.
