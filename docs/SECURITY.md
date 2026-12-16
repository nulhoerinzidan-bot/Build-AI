# Security policy

## Supported scope

Build-AI is intended for legitimate development, documentation, and non-invasive testing on systems the contributor owns or is authorized to assess.

## Excluded activities

Do not add code, binaries, workflows, or instructions designed to:
- exploit BootROM or other pre-boot vulnerabilities;
- bypass firmware signatures or device authorization;
- unlock bootloaders through security vulnerabilities;
- disable verified boot or other security protections;
- access, erase, or modify device partitions without a documented, authorized maintenance purpose.

## Secrets and sensitive files

Never commit passwords, access tokens, private keys, signing keys, personal device identifiers, or proprietary firmware without permission. Use local environment variables or an approved secret manager for development credentials.

## Reporting

If you find a security issue in this repository, avoid publishing exploit details or sensitive data in a public issue. Report the concern privately to the repository maintainer through an available private channel.

## Safe validation

Prefer static analysis, unit tests, mock inputs, and read-only checks. Test only in an environment you own or are authorized to use.
