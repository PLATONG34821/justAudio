# Shared by the just plug-ins: edit justAudio/shared/cmake/SuiteTargets.cmake, then run python3 shared/sync.py.
# The targets every plug-in in the suite has: the plug-in itself, and the two tests that run it.
FetchContent_Declare(neargye-semver
    URL https://codeload.github.com/Neargye/semver/tar.gz/refs/tags/v1.0.1
    URL_HASH SHA256=3fc9c17e993e1dc1c5de95a253c632807d4c2b1cf4862b61aa9a55680ed15ac1
    SOURCE_SUBDIR unused)
FetchContent_MakeAvailable(neargye-semver)
justx_license("${neargye-semver_SOURCE_DIR}/LICENSE" Neargye-semver-LICENSE.txt)

# Inter (SIL Open Font License), embedded so the UI looks the same on every OS.
set(fonts ExtraLight Light Regular SemiBold)
list(TRANSFORM fonts REPLACE ".+" "${CMAKE_CURRENT_SOURCE_DIR}/resources/fonts/Inter-\\0.ttf")
juce_add_binary_data(justx_fonts SOURCES ${fonts})

# Warnings for the suite's own code (the plug-in target gets JUCE's set, which includes these).
function(justx_warnings target)
    if(MSVC)
        target_compile_options(${target} PRIVATE /W4)
    else()
        target_compile_options(${target} PRIVATE -Wall -Wextra)
    endif()
endfunction()

# Settings shared by every JUCE target built from src/. The plug-in needs them PUBLIC (JUCE's format wrappers must
# see the same configuration); the developer tools use PRIVATE. After `scope`: the JUCE modules the target needs.
function(justx_juce_settings target scope)
    target_compile_definitions(${target} ${scope} JUCE_WEB_BROWSER=0 JUSTX_VERSION="${PROJECT_VERSION}")
    target_include_directories(${target} SYSTEM PRIVATE "${neargye-semver_SOURCE_DIR}/include")
    target_link_libraries(${target} PRIVATE justx_core ${JUSTX_EXTRA_LIBRARIES} ${ARGN})
endfunction()

# The plug-in: VST3, plus AU on macOS. A project's own justx_add_bundle_files(<target>) is called for each format,
# before it's signed.
#   justx_add_plugin(CODE <plug-in code> AU_TYPE <kAudioUnitType_...> VST3_CATEGORIES <...>
#                    SOURCES <...> MODULES <JUCE modules> [FORMATS <more>] [MIDI_INPUT])
# DAWs save these identifiers in projects: a shipped value never changes (CONVENTIONS.md).
function(justx_add_plugin)
    cmake_parse_arguments(PARSE_ARGV 0 ARG "MIDI_INPUT" "CODE;AU_TYPE" "VST3_CATEGORIES;SOURCES;MODULES;FORMATS")
    set(formats VST3 ${ARG_FORMATS})
    set(plist "")
    if(APPLE)
        list(APPEND formats AU)
        set(plist PLIST_TO_MERGE "<plist><dict><key>LSMinimumSystemVersion</key><string>${CMAKE_OSX_DEPLOYMENT_TARGET}</string></dict></plist>")
    endif()
    juce_add_plugin(justX
        COMPANY_NAME "just"            # the family's name in DAWs
        BUNDLE_ID "com.justx.justx"
        PLUGIN_MANUFACTURER_CODE Cvtl  # the family's code
        PLUGIN_CODE ${ARG_CODE}
        FORMATS ${formats}
        PRODUCT_NAME "justX"
        IS_SYNTH FALSE
        NEEDS_MIDI_INPUT ${ARG_MIDI_INPUT}
        NEEDS_MIDI_OUTPUT FALSE
        IS_MIDI_EFFECT FALSE
        EDITOR_WANTS_KEYBOARD_FOCUS TRUE
        COPY_PLUGIN_AFTER_BUILD FALSE  # justx_package installs instead
        NEEDS_CURL TRUE                # Linux: HTTPS (the daily update check) needs libcurl
        VST3_CATEGORIES ${ARG_VST3_CATEGORIES}
        AU_MAIN_TYPE ${ARG_AU_TYPE}
        ${plist})
    target_sources(justX PRIVATE ${ARG_SOURCES})
    justx_juce_settings(justX PUBLIC ${ARG_MODULES})
    target_compile_definitions(justX PUBLIC JUCE_VST3_CAN_REPLACE_VST2=0)
    target_link_libraries(justX
        PRIVATE justx_fonts
        PUBLIC juce::juce_recommended_config_flags juce::juce_recommended_lto_flags
               juce::juce_recommended_warning_flags)
    foreach(format IN LISTS formats)
        if(COMMAND justx_add_bundle_files)
            justx_add_bundle_files(justX_${format})
        endif()
        justx_package(justX_${format})
    endforeach()
endfunction()

# justx_uitest: runs the real plug-in code without a DAW (screenshots, audio, save and reload).
#   justx_add_uitest(SOURCES <the plug-in's> MODULES <JUCE modules>)
function(justx_add_uitest)
    cmake_parse_arguments(PARSE_ARGV 0 ARG "" "" "SOURCES;MODULES")
    juce_add_console_app(justx_uitest PRODUCT_NAME "justx_uitest" NEEDS_CURL TRUE)
    target_sources(justx_uitest PRIVATE tools/uitest.cpp ${ARG_SOURCES})
    justx_juce_settings(justx_uitest PRIVATE ${ARG_MODULES})
    target_compile_definitions(justx_uitest PRIVATE
        JUCE_MODAL_LOOPS_PERMITTED=1 JucePlugin_Name="justX" JucePlugin_Build_Standalone=0)
    target_link_libraries(justx_uitest PRIVATE justx_fonts juce::juce_recommended_config_flags)
endfunction()

# A test that loads the INSTALLED plug-ins (VST3 + AU) through JUCE's real plug-in hosting, like a DAW.
#   justx_add_host_test(<target> AU_ID <type,code,manufacturer> SOURCES <...>)
function(justx_add_host_test target)
    cmake_parse_arguments(PARSE_ARGV 1 ARG "" "AU_ID" "SOURCES")
    juce_add_console_app(${target} PRODUCT_NAME "${target}")
    target_sources(${target} PRIVATE ${ARG_SOURCES})
    target_compile_definitions(${target} PRIVATE
        HOST_TEST_PLUGIN="justX"
        HOST_TEST_AU_ID="AudioUnit:Effects/${ARG_AU_ID}"
        JUCE_WEB_BROWSER=0
        JUCE_USE_CURL=0
        JUCE_MODAL_LOOPS_PERMITTED=1
        JUCE_PLUGINHOST_VST3=1
        JUCE_PLUGINHOST_AU=$<BOOL:${APPLE}>)
    target_link_libraries(${target} PRIVATE
        juce::juce_audio_processors juce::juce_gui_basics juce::juce_recommended_config_flags)
    if(APPLE)
        target_link_libraries(${target} PRIVATE "-framework CoreAudioKit") # AU generic views
    endif()
endfunction()
