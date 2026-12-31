# Formatting and linting targets:
#
#   cmake --build --preset debug --target format        # rewrite sources in place
#   cmake --build --preset debug --target format-check  # fail if anything is unformatted
#   cmake --build --preset debug --target tidy          # clang-tidy (warnings only)
#
# Targets are only created when the tool is found, so a missing clang-tidy never
# breaks configuring the project.

# Every C++ file we own. CONFIGURE_DEPENDS re-globs when files are added.
file(
  GLOB_RECURSE _tooling_all_sources
  CONFIGURE_DEPENDS
  "${PROJECT_SOURCE_DIR}/app/*.cpp"
  "${PROJECT_SOURCE_DIR}/src/*.cpp"
  "${PROJECT_SOURCE_DIR}/src/*.cppm"
  "${PROJECT_SOURCE_DIR}/include/*.hpp"
  "${PROJECT_SOURCE_DIR}/tests/*.cpp"
  "${PROJECT_SOURCE_DIR}/tests/*.hpp"
)

# --- clang-format ------------------------------------------------------------
find_program(CLANG_FORMAT_EXE NAMES clang-format)
if(CLANG_FORMAT_EXE)
  add_custom_target(
    format
    COMMAND ${CLANG_FORMAT_EXE} -i ${_tooling_all_sources}
    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
    COMMENT "Formatting sources with clang-format"
    VERBATIM
  )
  add_custom_target(
    format-check
    COMMAND ${CLANG_FORMAT_EXE} --dry-run --Werror ${_tooling_all_sources}
    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
    COMMENT "Checking formatting with clang-format"
    VERBATIM
  )
else()
  message(STATUS "clang-format not found: 'format' and 'format-check' targets disabled")
endif()

# --- clang-tidy --------------------------------------------------------------
find_program(CLANG_TIDY_EXE NAMES clang-tidy)
if(CLANG_TIDY_EXE)
  # Only translation units that are in compile_commands.json; headers are
  # covered through HeaderFilterRegex in .clang-tidy.
  set(_tooling_tidy_sources ${_tooling_all_sources})
  list(FILTER _tooling_tidy_sources EXCLUDE REGEX "\\.hpp$")
  set(_tooling_tidy_deps ${PROJECT_NAME} ${PROJECT_NAME}_app)
  if(TARGET ${PROJECT_NAME}_tests)
    list(APPEND _tooling_tidy_deps ${PROJECT_NAME}_tests)
  else()
    list(FILTER _tooling_tidy_sources EXCLUDE REGEX "/tests/")
  endif()

  add_custom_target(
    tidy
    COMMAND ${CLANG_TIDY_EXE} -p ${CMAKE_BINARY_DIR} --quiet ${_tooling_tidy_sources}
    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
    COMMENT "Running clang-tidy"
    VERBATIM
  )
  # Build first: module interfaces (BMIs) and generated headers must exist.
  add_dependencies(tidy ${_tooling_tidy_deps})
else()
  message(STATUS "clang-tidy not found: 'tidy' target disabled")
endif()
