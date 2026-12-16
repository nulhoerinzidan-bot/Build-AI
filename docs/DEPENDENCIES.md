# Dependencies

This document records dependency policy. No concrete toolchain or library version is currently pinned by this scaffold.

## Policy

- List every direct dependency and the version or commit used.
- Prefer official upstream release sources.
- Avoid downloading executable dependencies from unverified mirrors.
- Record platform requirements (host OS, architecture, compiler, and SDK/NDK version) for each component.
- Revisit dependencies when upstream marks them unsupported or vulnerable.

## Android/ARM64 projects

A component that targets Android/ARM64 should document, as applicable:

- Android NDK version and target API level.
- Host operating system and host architecture.
- Compiler and linker versions.
- Required system headers and libraries.
- Exact build command and expected output format.

Do not assume that a generic Linux binary is compatible with Android or Termux.

## Dependency inventory

| Component | Version | Source | Purpose | Status |
|---|---|---|---|---|
| Not yet specified | — | — | No dependencies are pinned | Pending |
