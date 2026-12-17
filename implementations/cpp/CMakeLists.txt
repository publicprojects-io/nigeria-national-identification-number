cmake_minimum_required(VERSION 3.16)

project(nigeria_national_identification_number
  VERSION 0.1.0
  DESCRIPTION "Validate the National Identification Number (NIN) of Nigeria"
  HOMEPAGE_URL "https://github.com/publicprojects-io/nigeria-national-identification-number/tree/main/implementations/cpp"
  LANGUAGES CXX)

include(GNUInstallDirs)

# The header-only library: link publicprojects::nigeria_national_identification_number to get the include path and C++17.
add_library(nigeria_national_identification_number INTERFACE)
add_library(publicprojects::nigeria_national_identification_number ALIAS nigeria_national_identification_number)
target_include_directories(nigeria_national_identification_number INTERFACE
  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
  $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
target_compile_features(nigeria_national_identification_number INTERFACE cxx_std_17)

# cmake --install puts the header and a package configuration in place, so that
# find_package(nigeria_national_identification_number CONFIG REQUIRED) provides publicprojects::nigeria_national_identification_number.
install(TARGETS nigeria_national_identification_number EXPORT nigeria_national_identification_number-targets)
install(DIRECTORY include/ DESTINATION ${CMAKE_INSTALL_INCLUDEDIR})
install(EXPORT nigeria_national_identification_number-targets
  FILE nigeria_national_identification_numberConfig.cmake
  NAMESPACE publicprojects::
  DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/nigeria_national_identification_number)

# The tests build only when this is the top-level project, not when it is fetched by another.
if(CMAKE_SOURCE_DIR STREQUAL CMAKE_CURRENT_SOURCE_DIR)
  option(BUILD_TESTING "Build the tests" ON)
  if(BUILD_TESTING)
    enable_testing()
    add_executable(test_nigeria_national_identification_number tests/test_nigeria_national_identification_number.cpp tests/second_unit.cpp)
    target_link_libraries(test_nigeria_national_identification_number PRIVATE publicprojects::nigeria_national_identification_number)
    set_target_properties(test_nigeria_national_identification_number PROPERTIES CXX_EXTENSIONS OFF)
    if(MSVC)
      target_compile_options(test_nigeria_national_identification_number PRIVATE /W4 /WX /utf-8)
    else()
      target_compile_options(test_nigeria_national_identification_number PRIVATE -Wall -Wextra -Wpedantic -Werror -Wconversion -Wsign-conversion -Wshadow)
    endif()
    add_test(NAME test_nigeria_national_identification_number COMMAND test_nigeria_national_identification_number)
  endif()
endif()
