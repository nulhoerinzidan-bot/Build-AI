# Build on Termux

These steps build the read-only system-information utility locally in Termux. They do not install or modify firmware on a connected phone.

## Install build tools

```bash
pkg update
pkg install clang cmake make
```

## Configure, build, and test

From the cloned repository root:

```bash
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --parallel 2
ctest --test-dir build --output-on-failure
```

## Run

```bash
./build/build-ai-info
./build/build-ai-info --json
```

The reported platform, architecture, and compiler are compile-time target identifiers. They are not a complete inventory of the phone and do not describe connected devices.

## Troubleshooting

- Confirm `clang`, `cmake`, and `make` are available with their version commands.
- If CMake cached an old configuration, remove only the generated build directory and configure again.
- Keep build outputs out of Git; the repository ignore rules exclude common build directories.
