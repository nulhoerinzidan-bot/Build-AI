#include "system_info.hpp"

#include <iostream>
#include <string>

int main(int argc, char* argv[]) {
    const bool json = argc == 2 && std::string(argv[1]) == "--json";
    if (argc > 2 || (argc == 2 && !json)) {
        std::cerr << "Usage: build-ai-info [--json]\n";
        return 2;
    }

    const auto info = build_ai::get_system_info();
    if (json) {
        std::cout << "{\"platform\":\"" << info.platform
                  << "\",\"architecture\":\"" << info.architecture
                  << "\",\"compiler\":\"" << info.compiler << "\"}\n";
    } else {
        std::cout << "Platform: " << info.platform << '\n'
                  << "Architecture: " << info.architecture << '\n'
                  << "Compiler: " << info.compiler << '\n';
    }
    return 0;
}
