# Build-AI

Build-AI is a repository for organizing Android/ARM64 development experiments, source code, documentation, and reproducible, non-invasive build checks.

## Project goals

- Keep source code, documentation, and tests organized.
- Record dependencies and supported build environments.
- Make ordinary compilation and static checks reproducible.
- Document safe handling of device information and build artifacts.

## Scope and safety

This repository is **not** intended to bypass device security controls. It does not provide BootROM exploits, signature-verification bypasses, bootloader-unlock exploits, security-disable procedures, or instructions for unauthorized partition access or modification.

Only work with devices and software you own or are explicitly authorized to test. Prefer official manufacturer procedures for device maintenance.

## Repository layout

```text
.
├── .github/    Issue templates and repository checks
├── docs/       Project, architecture, dependency, and security documentation
├── scripts/    Safe repository-maintenance scripts
├── src/        Source code for permitted, non-invasive components
└── tests/      Test plans and automated checks
```

## Getting started

1. Read [Project overview](docs/PROJECT_OVERVIEW.md).
2. Check [Dependencies](docs/DEPENDENCIES.md) before setting up a build environment.
3. Follow the repository's documented build and test instructions for the component you are working on.
4. Review [Security policy](docs/SECURITY.md) before contributing.
5. Read the [architecture](docs/ARCHITECTURE.md), [implementation plan](docs/IMPLEMENTATION_PLAN.md), and [testing guide](docs/TESTING.md).

## Read-only system information component

The first C++ component reports compile-time platform, CPU architecture, and compiler identifiers. It does not communicate with a connected device or read or change device data.

Build and test it with CMake:

```bash
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --parallel
ctest --test-dir build --output-on-failure
./build/build-ai-info
./build/build-ai-info --json
```

See [Termux build instructions](docs/TERMUX_BUILD.md) to build the utility locally. The component can identify Android and ARM64 when compiled with a suitable Android NDK toolchain. The `Android ARM64 cross-build` workflow builds a native ARM64 command-line executable and uploads it as a short-lived workflow artifact; it is not an APK and does not interact with connected devices.

## Repository checks

Run the repository checks locally:

```bash
bash scripts/check_repo.sh
python3 scripts/check_markdown_links.py
```

GitHub Actions runs both checks on pushes to `main` and pull requests. These checks validate repository structure and local Markdown links; they do not compile or test an application.

## Project policies

- [Security policy](SECURITY.md)
- [Contributing guide](CONTRIBUTING.md)
- [Code of Conduct](CODE_OF_CONDUCT.md)
- [Roadmap](docs/ROADMAP.md)
- [Versioning policy](docs/VERSIONING.md)
- [Release process](docs/RELEASE_PROCESS.md)
- [Changelog](CHANGELOG.md)

There is currently no release binary or supported device-specific flashing workflow published in this repository.

## Contributing

Keep changes focused, document new dependencies, and include tests or reproducible validation steps where practical. Do not commit credentials, private keys, device identifiers, proprietary firmware, or generated binaries unless their inclusion is explicitly permitted and documented.

## License

No license has been selected yet. Until a license is added, do not assume that this repository's contents may be reused, redistributed, or modified outside the permissions granted by applicable law.
