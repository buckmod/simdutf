load("//tests:sources.bzl", "TEST_FILES")

http_archive(
    name = "source",
    urls = ["https://codeload.github.com/simdutf/simdutf/tar.gz/refs/tags/v9.6.0"],
    sha256 = "ed3d1a58a617bd377ee146bc55aed914cd87c6cecfffa2304ba34717199ca276",
    strip_prefix = "simdutf-9.6.0",
    type = "tar.gz",
    sub_targets = {
        "include": ["include"],
        "src": ["src"],
        "library": ["src/simdutf.cpp"],
    } | TEST_FILES,
    visibility = ["//tests:"],
)

prebuilt_cxx_library(
    name = "headers",
    header_only = True,
    header_dirs = [":source[include]"],
)

prebuilt_cxx_library(
    name = "internal_headers",
    header_only = True,
    header_dirs = [":source[src]"],
)

cxx_library(
    name = "simdutf",
    srcs = [":source[library]"],
    deps = [":internal_headers"],
    exported_deps = [":headers"],
    soname = "libsimdutf.so.40",
    visibility = ["PUBLIC"],
)
