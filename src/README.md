# Source code

Place source code for permitted, non-invasive components here.

Each component should include:
- a short purpose statement;
- supported platforms and architectures;
- dependency and toolchain versions;
- build instructions;
- tests or validation steps;
- a note describing whether it reads or changes device state.

Do not add exploit code, security-bypass functionality, or unauthorized device-modification features.

## Initial component

- `system_info.hpp/.cpp`: compile-time platform, architecture, and compiler identification.
- `main.cpp`: command-line output in human-readable or JSON form.

This component is read-only and does not access USB, ADB, fastboot, BootROM, partitions, or device authorization interfaces.
