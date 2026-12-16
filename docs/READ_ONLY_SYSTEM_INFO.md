# Read-only system information component

## Purpose

The initial C++17 component reports three compile-time properties: operating-system family, CPU architecture, and compiler family.

## Build

```bash
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --parallel
ctest --test-dir build --output-on-failure
```

## Run

```bash
./build/build-ai-info
./build/build-ai-info --json
```

## Android ARM64

When built with an Android NDK toolchain for an ARM64 target, the component identifies the build target as Android and arm64. The current CI workflow validates a native Linux build only; an Android NDK build and device-side validation remain future work.

## Safety and limitations

This component uses compile-time macros only. It does not enumerate USB devices, connect to phones, invoke ADB or fastboot, access BootROM interfaces, inspect partitions, change device state, or bypass security controls. Reported values describe the binary's build target, not necessarily the device on which a copied binary is later executed.
