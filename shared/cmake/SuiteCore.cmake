# Shared by the just plug-ins: edit justAudio/shared/cmake/SuiteCore.cmake, then run python3 shared/sync.py.
# The DSP and AI library of the real-time plug-ins, and the maths libraries it's built on.
FetchContent_Declare(xsimd
    URL https://codeload.github.com/xtensor-stack/xsimd/tar.gz/refs/tags/14.2.0
    URL_HASH SHA256=21e841ab684b05331e81e7f782431753a029ef7b7d9d6d3ddab837e7782a40ee
    SOURCE_SUBDIR unused)
FetchContent_MakeAvailable(xsimd)
justx_license("${xsimd_SOURCE_DIR}/LICENSE" xsimd-LICENSE.txt)

set(JUSTX_EIGEN_VERSION 5.0.1)
set(JUSTX_EIGEN_SOURCE_URL "https://gitlab.com/libeigen/eigen/-/archive/${JUSTX_EIGEN_VERSION}/eigen-${JUSTX_EIGEN_VERSION}.tar.gz")
FetchContent_Declare(eigen
    URL "${JUSTX_EIGEN_SOURCE_URL}"
    URL_HASH SHA256=e9c326dc8c05cd1e044c71f30f1b2e34a6161a3b6ecf445d56b53ff1669e3dec
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    SOURCE_SUBDIR unused)
FetchContent_MakeAvailable(eigen)
file(CONFIGURE OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/Eigen-SOURCE.txt" CONTENT [=[
This build uses Eigen @JUSTX_EIGEN_VERSION@ under the Mozilla Public License 2.0.
The unmodified Eigen source is available at @JUSTX_EIGEN_SOURCE_URL@.
See COPYING.MPL2 and the accompanying third-party notices.
]=] @ONLY)
justx_license("${CMAKE_CURRENT_BINARY_DIR}/Eigen-SOURCE.txt" Eigen/Eigen-SOURCE.txt)
foreach(notice IN ITEMS MPL2 README BSD MINPACK APACHE)
    justx_license("${eigen_SOURCE_DIR}/COPYING.${notice}" Eigen/COPYING.${notice})
endforeach()

# justx_core: needs only JUCE's DSP headers; the plug-in or tool that links it brings the JUCE modules.
#   justx_add_core(<sources>)
function(justx_add_core)
    add_library(justx_core STATIC ${ARGN})
    target_include_directories(justx_core PUBLIC src/core)
    target_include_directories(justx_core SYSTEM PRIVATE "${xsimd_SOURCE_DIR}/include"
        "$<TARGET_PROPERTY:juce::juce_dsp,INTERFACE_INCLUDE_DIRECTORIES>")
    target_include_directories(justx_core SYSTEM PUBLIC "${eigen_SOURCE_DIR}")
    target_compile_definitions(justx_core PUBLIC EIGEN_MPL2_ONLY)
    target_compile_definitions(justx_core PRIVATE
        "$<TARGET_PROPERTY:juce::juce_core,INTERFACE_COMPILE_DEFINITIONS>")
    target_link_libraries(justx_core INTERFACE juce::juce_dsp)
    justx_warnings(justx_core)
endfunction()

# A command-line developer tool on top of justx_core: justx_add_tool(<target> <source> [<libraries>...])
function(justx_add_tool target source)
    add_executable(${target} ${source})
    target_link_libraries(${target} PRIVATE justx_core ${ARGN})
    target_compile_definitions(${target} PRIVATE JUCE_USE_CURL=0)
    justx_warnings(${target})
endfunction()

# For the tools that read training data. (No SIMD: they stay usable on x86 without AVX2.)
set(CSV_BUILD_TESTS OFF)
set(CSV_BUILD_PROGRAMS OFF)
set(CSV_NO_SIMD ON)
FetchContent_Declare(csv-parser
    URL https://codeload.github.com/vincentlaucsb/csv-parser/tar.gz/refs/tags/v5.6.0
    URL_HASH SHA256=d13c8aaf7c850e0eb0e489e7fd9ccefd3db951e852ef0fc3a097f7528d375850
    EXCLUDE_FROM_ALL)
FetchContent_MakeAvailable(csv-parser)
