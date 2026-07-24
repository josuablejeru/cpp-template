# Reusable helper that applies a strict, sane warning set to a target.
#
#   include(CompilerWarnings)
#   add_target_warnings(my_target)
#
# Warnings are attached PRIVATE so they never leak to consumers of a library.

function(add_target_warnings target)
  set(clang_warnings
      -Wall
      -Wextra
      -Wpedantic
      -Wshadow
      -Wconversion
      -Wsign-conversion
      -Wnon-virtual-dtor
      -Wold-style-cast
      -Wcast-align
      -Wunused
      -Woverloaded-virtual
      -Wnull-dereference
      -Wdouble-promotion
      -Wformat=2)

  set(gcc_warnings
      ${clang_warnings}
      -Wmisleading-indentation
      -Wduplicated-cond
      -Wduplicated-branches
      -Wlogical-op
      -Wuseless-cast)

  if(CMAKE_CXX_COMPILER_ID MATCHES ".*Clang")
    target_compile_options(${target} PRIVATE ${clang_warnings})
  elseif(CMAKE_CXX_COMPILER_ID STREQUAL "GNU")
    target_compile_options(${target} PRIVATE ${gcc_warnings})
  endif()
endfunction()
