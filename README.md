# simdutf for Buckmod

Use [simdutf v9.6.0](https://github.com/simdutf/simdutf/tree/v9.6.0) in a Linux Buck2
project. Buck2 verifies the upstream source archive by SHA-256 and builds
the target with the consuming project's toolchain.

## Use the library

From a [Buck2 C++ Starter](https://github.com/buckmod/buck2-cpp-starter)
workspace with this checkout in `vendor/simdutf`, run

```sh
./buckmod add buckmod/simdutf --path vendor/simdutf --yes
./buck2 mod check
./buck2 mod inspect simdutf --targets
```

The Registry package ID for this revision is `buckmod/simdutf@9.6.0.1`.
Include `<simdutf.h>` and add the dependency in your BUCK file.

```python
cxx_binary(
    name = "example",
    srcs = ["main.cc"],
    deps = ["simdutf//:simdutf"],
)
```

The library supports UTF validation, transcoding and Base64 operations.
C callers can include `<simdutf_c.h>`. Link with a C++ runtime in either
case. The library selects an implementation at runtime.

## Verify the port

Run from this repository with DotSlash, Python 3, binutils and the
selected compiler installed. Clang uses libc++ and GCC uses libstdc++.

```sh
./buck2 mod check
for compiler in clang gcc; do
    ./buck2 test //tests: -c cxx.compiler="$compiler" -j 6
    tests/consumer.sh "$compiler"
done
```

The C++20 suite uses upstream's fast test settings for loop lengths,
randomized trials and Base64 input sizes. It includes the C API and
atomic Base64 tests. The consumer exercises both runtime selection
and `SIMDUTF_FORCE_IMPLEMENTATION=fallback` on the x86-64 test host.

[The consumer test](tests/consumer.cc) runs in a separate workspace that
imports this package via a local dependency. It tests static and shared linkage and
checks the dynamic loader's library paths.
