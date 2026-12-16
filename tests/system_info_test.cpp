#include "system_info.hpp"

#include <cstdlib>
#include <iostream>

int main() {
    const auto info = build_ai::get_system_info();
    if (info.platform.empty() || info.architecture.empty() || info.compiler.empty()) {
        std::cerr << "System information fields must not be empty\n";
        return EXIT_FAILURE;
    }
    if (info.platform == "Unknown" || info.architecture == "unknown" ||
        info.compiler == "unknown") {
        std::cerr << "Build environment was not identified\n";
        return EXIT_FAILURE;
    }
    std::cout << "System information test passed\n";
    return EXIT_SUCCESS;
}
