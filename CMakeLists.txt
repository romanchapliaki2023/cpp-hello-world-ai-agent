cmake_minimum_required(VERSION 3.16)

project(hello_world VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

add_library(hello_library src/hello.cpp)
target_include_directories(hello_library PUBLIC
    "${CMAKE_CURRENT_SOURCE_DIR}/src"
)

add_executable(hello src/main.cpp)
target_link_libraries(hello PRIVATE hello_library)

include(CTest)

if(BUILD_TESTING)
    include(FetchContent)
    FetchContent_Declare(
        googletest
        URL https://github.com/google/googletest/archive/refs/tags/v1.15.2.zip
        DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    )
    FetchContent_MakeAvailable(googletest)

    add_executable(hello_tests tests/hello_test.cpp)
    target_link_libraries(hello_tests PRIVATE
        hello_library
        GTest::gtest_main
    )

    add_test(NAME hello_test COMMAND hello_tests)
endif()
