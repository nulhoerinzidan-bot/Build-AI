#include "system_info.hpp"

namespace build_ai {

SystemInfo get_system_info() {
    SystemInfo info{};

#if defined(__ANDROID__)
    info.platform = "Android";
#elif defined(_WIN32)
    info.platform = "Windows";
#elif defined(__APPLE__)
    info.platform = "Apple";
#elif defined(__linux__)
    info.platform = "Linux";
#else
    info.platform = "Unknown";
#endif

#if defined(__aarch64__) || defined(_M_ARM64)
    info.architecture = "arm64";
#elif defined(__arm__) || defined(_M_ARM)
    info.architecture = "arm";
#elif defined(__x86_64__) || defined(_M_X64)
    info.architecture = "x86_64";
#elif defined(__i386__) || defined(_M_IX86)
    info.architecture = "x86";
#else
    info.architecture = "unknown";
#endif

#if defined(__clang__)
    info.compiler = "Clang";
#elif defined(__GNUC__)
    info.compiler = "GCC";
#elif defined(_MSC_VER)
    info.compiler = "MSVC";
#else
    info.compiler = "unknown";
#endif

    return info;
}

}  // namespace build_ai
