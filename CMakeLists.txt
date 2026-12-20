# Standalone build of AudioPluginsCore: only its own tests (TemplateSharedTests).
# Plugin repositories do not add this directory; they include cmake/TemplateCore.cmake.
cmake_minimum_required(VERSION 3.25)

file(READ "${CMAKE_CURRENT_SOURCE_DIR}/VERSION" _core_version)
string(STRIP "${_core_version}" _core_version)
project(AudioPluginsCore VERSION ${_core_version} LANGUAGES C CXX)

if(NOT PROJECT_IS_TOP_LEVEL)
    message(FATAL_ERROR "Do not add_subdirectory() AudioPluginsCore. Include cmake/TemplateCore.cmake "
                        "instead (see README.md).")
endif()

# Its own tests need no pluginval (there is no plugin here).
set(TEMPLATE_ENABLE_PLUGINVAL OFF CACHE BOOL "" FORCE)
include(cmake/TemplateCore.cmake)

if(TEMPLATE_BUILD_TESTS)
    add_subdirectory(tests)
endif()
