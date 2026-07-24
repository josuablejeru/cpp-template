# Opt-in AddressSanitizer / UndefinedBehaviorSanitizer support.
#
# Enable at configure time:
#   cmake -B build -DENABLE_SANITIZERS=ON
# or use the "asan" preset from CMakePresets.json.

option(ENABLE_SANITIZERS "Build with AddressSanitizer and UBSan" OFF)

function(add_target_sanitizers target)
  if(NOT ENABLE_SANITIZERS)
    return()
  endif()

  if(CMAKE_CXX_COMPILER_ID MATCHES ".*Clang|GNU")
    set(sanitizers address undefined)
    list(JOIN sanitizers "," sanitizer_flag)
    target_compile_options(${target}
                           PUBLIC -fsanitize=${sanitizer_flag} -fno-omit-frame-pointer)
    target_link_options(${target} PUBLIC -fsanitize=${sanitizer_flag})
  else()
    message(WARNING "Sanitizers are not supported for ${CMAKE_CXX_COMPILER_ID}")
  endif()
endfunction()
