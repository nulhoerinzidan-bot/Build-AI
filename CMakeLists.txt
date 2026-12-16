cmake_minimum_required(VERSION 3.16)
project(BuildAIReadOnlyInfo VERSION 0.1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

add_library(build_ai_system_info src/system_info.cpp)
target_include_directories(build_ai_system_info PUBLIC src)

add_executable(build-ai-info src/main.cpp)
target_link_libraries(build-ai-info PRIVATE build_ai_system_info)

include(CTest)
if(BUILD_TESTING)
    add_executable(system-info-test tests/system_info_test.cpp)
    target_link_libraries(system-info-test PRIVATE build_ai_system_info)
    add_test(NAME system-info-test COMMAND system-info-test)
endif()
