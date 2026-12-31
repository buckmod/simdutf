load(":sources.bzl", "TESTS")

def register_tests():
    native.prebuilt_cxx_library(
        name = "test_include",
        header_only = True,
        header_dirs = ["//:source"],
    )

    native.cxx_library(
        name = "helpers",
        srcs = ["//:source[helpers]"],
        exported_deps = ["//:simdutf", ":test_include"],
        exported_preprocessor_flags = ["-DSIMDUTF_TEST_LOOP_TRIALS=10"],
    )

    # Match the upstream SIMDUTF_FAST_TESTS workload.
    flags = {
        "base64_tests": ["-DSIMDUTF_BASE64_TEST_MAXLEN=100"],
        "basic_fuzzer": ["-DSIMDUTF_TEST_FUZZER_TRIALS=100"],
        "count_utf8": ["-DSIMDUTF_FAST_TESTS=1"],
        "random_fuzzer": ["-DSIMDUTF_TEST_FUZZER_TRIALS=10"],
    }

    for name in TESTS:
        native.cxx_test(
            name = name,
            srcs = ["//:source[{}]".format(name)],
            preprocessor_flags = flags.get(name, []),
            deps = [":helpers"],
        )

    native.cxx_test(
        name = "straight_c_test",
        srcs = ["//:source[straight_c_test]"],
        deps = ["//:simdutf"],
    )
