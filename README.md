# cpp-template

A personal [Copier](https://copier.readthedocs.io/) template for spinning up
modern C++ projects that are ready for quick experiments but can grow into
something real.

## What you get

- **C++26** by default (selectable down to C++20), extensions off, standard forced
- **CMake-only** build with `FetchContent` dependencies pinned to exact commits
- **Library + executable + tests** layout so logic never lives in `main()`
- **GoogleTest** wired up with `gtest_discover_tests`
- **CMakePresets.json** — `debug`, `release`, and an `asan` (ASan/UBSan) preset
- **clang-format** + **clang-tidy** configs
- **pre-commit** hooks for formatting and basic hygiene
- Strict, per-target warning flags for Clang and GCC

## Requirements

- [Copier](https://copier.readthedocs.io/) ≥ 9 — `pipx install copier` (or `uv tool install copier`)

## Generate a project

```sh
# From a local checkout:
copier copy /path/to/cpp-template ~/Code/my-project

# Or straight from the Git remote:
copier copy gh:josublejeru/cpp-template ~/Code/my-project
```

Copier will ask for the project name, namespace, C++ standard, and author info.

## Update an existing project

Generated projects keep a `.copier-answers.yml`. To pull in later template
improvements:

```sh
cd my-project
copier update
```

## Template layout

```
.
├── copier.yaml          Questions + Copier config
└── template/            Everything rendered into a new project
    ├── CMakeLists.txt.jinja
    ├── CMakePresets.json.jinja
    ├── app/  src/  include/  tests/  cmake/
    └── .clang-format  .clang-tidy  .pre-commit-config.yaml.jinja
```
