# Project overview

## Purpose

Build-AI is a workspace for maintaining Android/ARM64 development experiments and their supporting documentation. The repository prioritizes clear provenance, repeatable checks, and safe handling of build outputs.

## Current status

This repository is a project scaffold. It does not currently define a supported product, device list, release artifact, or device-modification workflow. Do not infer hardware compatibility from the repository name.

## Development principles

- Keep each component small and independently understandable.
- Record the source and version of external dependencies.
- Separate source files, tests, documentation, and generated outputs.
- Prefer read-only inspection and official device-support procedures.
- Never include secrets or private signing material in commits.

## Out of scope

BootROM exploitation, security-verification bypasses, exploit-based bootloader unlocking, disabling device security protections, and unauthorized firmware or partition modification are outside this project's scope.

## Adding a component

Before adding a component, document its purpose, supported platforms, dependencies, build prerequisites, and safe test procedure. A component should not claim device support until that support has been verified and documented.
