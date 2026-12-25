# C++ project configuration templates (XMake)

# xmake.lua — minimal working config
set_project("<project-name>")
set_version("0.1.0")
set_languages("c++20")

add_rules("mode.debug", "mode.release")

add_cxxflags("-Wall -Wextra -Wpedantic", {configs = {debug = true}})

add_requires("system.zlib", {optional = true})

target("<project-name>")
    set_kind("static")
    add_files("src/*.cpp")
    add_includedirs("include")
    add_deps()

target("tests")
    set_kind("console")
    add_files("tests/*.cpp")
    add_deps("<project-name>")
    add_requires("gtest")

# Build
#   xmake build
#   xmake run tests

# Format (clang-format)
# Copy .clang-format to project root:
# ---
# BasedOnStyle: Google
# IndentWidth: 4
# ColumnLimit: 100
# PointerAlignment: Left
# ---

# Lint (clang-tidy)
# .clang-tidy file:
# ---
# Checks: '-*,bugprone-*,clang-analyzer-*,modernize-*,performance-*,readability-*,portability-*'
# WarningsAsErrors: ''
# ---
