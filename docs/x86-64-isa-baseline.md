# x86-64 ISA baseline

Omarchy supports 64-bit x86 CPUs at the x86-64-v2 microarchitecture level and above as defined by the [x86-64 ABI](https://gitlab.com/x86-psABIs/x86-64-ABI/-/blob/master/x86-64-ABI/low-level-sys-info.tex). The level does not include AVX2 or AVX-512, so a v2 CPU can meet the floor without those flags. Shipped binaries must run on every v2 machine, so build at or below the floor by default and never with `-march=native` or the toolchain equivalent (`-C target-cpu=native`, `-mcpu=native`): a build that assumes AVX2 or AVX-512 by default breaks compatibility, and only an explicit, gated variant may use the higher level.

The end-user side of this is the Hardware requirements section of the manual (`manual/02-getting-started.md`): the floor, the flag check a user runs before installing a prebuilt package, and examples of application CPU requirements. This page is the contract for anyone packaging or gating software above the floor.

## Packages built above the floor

A package that needs instructions above x86-64-v2 must do one of two things:

- Ship a baseline build for x86-64-v2 as the default, and select an AVX2 or AVX-512 variant only when the system supports every feature that variant needs. A build targeting x86-64-v4 needs the whole v2 and v3 sets plus `avx512f`, `avx512dq`, `avx512cd`, `avx512bw` and `avx512vl`; a build using individual AVX-512 extensions may have different requirements. Compare the build's full requirements with the system's capabilities. [PR #20010](https://github.com/omacom/omarchy/pull/20010) proposes `omarchy-cpu-isa --atleast v3` and `--atleast v4` for checking the complete target level. Knights Landing has `avx512f` and `avx512cd` (plus `avx512er`/`avx512pf`) but no `avx512dq`/`avx512bw`/`avx512vl`, so it cannot run a v4 build. The [`voxtype-bin` install hook](https://github.com/omacom/omarchy-pkgs/blob/master/pkgbuilds/voxtype-bin/voxtype-bin.install#L55-L79) shows a baseline fallback with optimized variants. Its selector checks `avx2` and `avx512f` individually. A selector for a whole ISA level must check the full feature set.
- Mark the package as requiring the higher level and skip or warn on machines that cannot run it.

A system may reject an incompatible binary at launch or raise an illegal-instruction fault when the binary runs an unsupported instruction. Gate packages that require a higher ISA at install time.
