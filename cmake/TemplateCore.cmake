# AudioPluginsCore entry point. A plugin repository includes this file from its top-level
# CMakeLists.txt, after project() and its vendor settings (TEMPLATE_COMPANY_NAME,
# TEMPLATE_MANUFACTURER_CODE, ...), and before add_subdirectory(plugins):
#
#   include(cmake/FetchCore.cmake)                      # provides TEMPLATE_CORE_DIR
#   include("${TEMPLATE_CORE_DIR}/cmake/TemplateCore.cmake")
#
# It sets the shared options and compiler settings, fetches JUCE (+ CLAP, Catch2, pluginval) at the
# versions pinned in CoreVersions.cmake, and provides:
#   add_template_plugin(), template_add_plugin_tests()   (AddTemplatePlugin.cmake)
#   template::shared        header-only helpers (include/tmpl/)
#   template::test_harness  offline renderer + aliasing meter (harness/include/tmpl_test/)
#
# Included, not add_subdirectory()'d: the variables it sets (TEMPLATE_PLUGINVAL_COMMAND,
# TEMPLATE_TEST_MAIN, ...) have to be visible in the plugin repository's directory scope.

include_guard(GLOBAL)

get_filename_component(TEMPLATE_CORE_DIR "${CMAKE_CURRENT_LIST_DIR}/.." ABSOLUTE)
file(READ "${TEMPLATE_CORE_DIR}/VERSION" TEMPLATE_CORE_VERSION_STRING)
string(STRIP "${TEMPLATE_CORE_VERSION_STRING}" TEMPLATE_CORE_VERSION_STRING)
message(STATUS "AudioPluginsCore ${TEMPLATE_CORE_VERSION_STRING}: ${TEMPLATE_CORE_DIR}")

# =================================================================================================
# Options
# =================================================================================================
option(TEMPLATE_BUILD_TESTS "Build unit tests and register them with CTest" ${PROJECT_IS_TOP_LEVEL})
option(TEMPLATE_ENABLE_PLUGINVAL "Download pluginval and run it as CTest tests" ON)
option(TEMPLATE_ENABLE_CLAP "Also build CLAP plugins (clap-juce-extensions)" OFF)
option(TEMPLATE_ENABLE_SANITIZERS "Build everything with AddressSanitizer + UBSan (GCC/Clang)" OFF)
set(TEMPLATE_ALIASING_THRESHOLD_DB "-90" CACHE STRING
    "Aliasing tests fail above this level (non-harmonic energy in dB relative to the fundamental)")
option(TEMPLATE_COPY_PLUGIN_AFTER_BUILD "Install plugins into the user plugin folders after building" OFF)

# =================================================================================================
# Global compiler settings
# =================================================================================================
set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_POSITION_INDEPENDENT_CODE ON)
set(CMAKE_CXX_VISIBILITY_PRESET hidden)
set(CMAKE_VISIBILITY_INLINES_HIDDEN ON)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
# Static MSVC runtime: plugins must not depend on a VC++ redistributable being installed.
set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
set_property(GLOBAL PROPERTY USE_FOLDERS ON)

if(TEMPLATE_ENABLE_SANITIZERS)
    if(MSVC)
        message(FATAL_ERROR "TEMPLATE_ENABLE_SANITIZERS is only supported with GCC/Clang")
    endif()
    # Applies to everything below, JUCE included, so instrumented and plain code never mix.
    add_compile_options(-fsanitize=address,undefined -fno-sanitize-recover=undefined -fno-omit-frame-pointer)
    add_link_options(-fsanitize=address,undefined)
endif()

list(APPEND CMAKE_MODULE_PATH "${TEMPLATE_CORE_DIR}/cmake")
include(CoreVersions)
include(Dependencies)
include(CompilerWarnings)

# =================================================================================================
# Dependencies
# =================================================================================================
# No patches at the moment. Add them with PATCHES <file>... (see cmake/patches/README.md).
template_fetch_git(JUCE "https://github.com/juce-framework/JUCE.git" "${TEMPLATE_JUCE_VERSION}")

if(TEMPLATE_ENABLE_CLAP)
    template_fetch_git(clap-juce-extensions "https://github.com/free-audio/clap-juce-extensions.git"
                       "${TEMPLATE_CLAP_JUCE_EXTENSIONS_VERSION}")
endif()

if(TEMPLATE_BUILD_TESTS)
    enable_testing()
endif()
include(Testing)
include(AddTemplatePlugin)

# =================================================================================================
# Libraries
# =================================================================================================
# Header-only on purpose: every consumer already compiles JUCE with its own plugin-specific
# configuration, so a separately compiled library would need a second, matching JUCE build.
add_library(template_shared INTERFACE)
add_library(template::shared ALIAS template_shared)
target_include_directories(template_shared INTERFACE "${TEMPLATE_CORE_DIR}/include")
target_compile_features(template_shared INTERFACE cxx_std_20)

# Offline-render harness and aliasing meter (header-only, used by every <Plugin>Tests executable).
add_library(template_test_harness INTERFACE)
add_library(template::test_harness ALIAS template_test_harness)
target_include_directories(template_test_harness INTERFACE "${TEMPLATE_CORE_DIR}/harness/include")
# Default limit for the aliasing tests (tmpl_test::aliasingThresholdDb, see harness/.../Aliasing.h).
target_compile_definitions(template_test_harness INTERFACE
    TMPL_ALIASING_THRESHOLD_DB=${TEMPLATE_ALIASING_THRESHOLD_DB})
