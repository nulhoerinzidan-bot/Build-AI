#pragma once

#include <string>

namespace build_ai {

struct SystemInfo {
    std::string platform;
    std::string architecture;
    std::string compiler;
};

// Returns compile-time build information only. Does not inspect or modify devices.
SystemInfo get_system_info();

}  // namespace build_ai
