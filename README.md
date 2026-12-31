# cpp-template

[![Copier](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/copier-org/copier/master/img/badge/badge-grayscale-inverted-border-orange.json)](https://github.com/copier-org/copier)

A personal template for spinning up
modern C++ projects that are ready for quick experiments but can grow into
something real.

**Repository:** <https://github.com/josuablejeru/cpp-template>

## What you get

- **C++26** by default (selectable down to C++20), extensions off, standard forced
- **C++ modules** toggle (`use_modules`) — the core library ships as a `.cppm`
  module (default on C++20+) or a classic header library
- **CMake-only** build with `FetchContent` dependencies pinned to exact commits
- **Library + executable + tests** layout so logic never lives in `main()`
- **GoogleTest** wired up with `gtest_discover_tests`
- **CMakePresets.json** — `debug`, `release`, and an `asan` (ASan/UBSan) preset
- **clang-format**, **clang-tidy** and **gersemi** (CMake) configs, plus `.editorconfig`
- **`format` / `format-check` / `tidy`** CMake targets
- **`.clangd`** wired to the debug preset's compile database for editor diagnostics
- **pre-commit** hooks for formatting and basic hygiene, with pinned tool versions
- **GitHub Actions** CI (`use_ci`) — pre-commit lint job + build/test/clang-tidy job
- **In-source builds blocked** — everything goes to `build/<preset>/`
- Strict, per-target warning flags for Clang and GCC

## Requirements

- [Copier](https://copier.readthedocs.io/) ≥ 9 — `pipx install copier` (or `uv tool install copier`)

## Generate a project

```sh
# Straight from GitHub (recommended):
copier copy --trust gh:josuablejeru/cpp-template ~/Code/my-project

# Equivalently, the full URL:
copier copy --trust https://github.com/josuablejeru/cpp-template.git ~/Code/my-project

# Or from a local checkout:
copier copy --trust /path/to/cpp-template ~/Code/my-project
```

Copier will ask for the project name, namespace, C++ standard, and author info.

`--trust` lets the template run its post-generation task: `git init` plus an
initial commit (which `copier update` relies on). To skip the flag, add the
template to `trust:` in Copier's `settings.yml`.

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
    └── .clang-format  .clang-tidy  .clangd  .gersemirc  .editorconfig  .pre-commit-config.yaml.jinja
```
