# Testing Guide

The repository currently contains documentation scaffolding. No executable test suite is present yet.

## When code is added

- Keep unit tests deterministic and independent of physical devices.
- Prefer mocks or fixtures for external processes and device interfaces.
- Test invalid input, error handling, and cleanup paths.
- Do not use tests that attempt to bypass device security controls or modify device partitions.
- Record the exact command, toolchain version, and result used for validation.

## Reporting results

A useful test report includes:

1. The commit or revision tested.
2. Host operating system and architecture.
3. Toolchain/runtime versions.
4. Commands executed.
5. Pass/fail result and relevant error output.

Never include private keys, access tokens, serial numbers, or other sensitive identifiers in test logs.
