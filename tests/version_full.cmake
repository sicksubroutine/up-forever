# Checks how the generated files get their full version string (0.6.0.dev1), which project() can't hold.
#
#   cmake -DUP_FOREVER_ROOT=<repo> -P version_full.cmake
cmake_minimum_required(VERSION 3.25)

if(NOT DEFINED UP_FOREVER_ROOT)
    message(FATAL_ERROR "version_full.cmake needs -DUP_FOREVER_ROOT=...")
endif()
include("${UP_FOREVER_ROOT}/cmake/UpForever.cmake")

set(failures 0)
function(expect case project_version explicit want_full want_suffix want_ok)
    set(PROJECT_VERSION "${project_version}")
    _up_forever_split_version("${explicit}" full suffix ok)
    if(NOT "${full}|${suffix}|${ok}" STREQUAL "${want_full}|${want_suffix}|${want_ok}")
        message(SEND_ERROR "${case}: got '${full}' / '${suffix}' / ${ok}, want '${want_full}' / '${want_suffix}' / ${want_ok}")
    endif()
endfunction()

expect("plain release"                0.6.0 ""                0.6.0      ""     TRUE)
expect("explicit dev version"         0.6.0 0.6.0.dev1        0.6.0.dev1 dev1   TRUE)
expect("release candidate, no dot"    0.6.0 0.6.0rc2          0.6.0rc2   rc2    TRUE)
expect("a local label"                0.6.0 0.6.0+g1a2b3c     0.6.0+g1a2b3c g1a2b3c TRUE)
expect("numbers don't match"          0.6.0 0.5.0.dev1        0.5.0.dev1 ""     FALSE)
expect("a longer number isn't a suffix" 0.6.0 0.6.01          0.6.01     ""     FALSE)

# scikit-build-core's full version is used when nothing is passed explicitly, and an explicit one beats it.
set(SKBUILD_PROJECT_VERSION_FULL 0.6.0.dev3)
expect("scikit-build-core's full version" 0.6.0 ""            0.6.0.dev3 dev3   TRUE)
expect("explicit beats scikit-build-core" 0.6.0 0.6.0.dev9    0.6.0.dev9 dev9   TRUE)
