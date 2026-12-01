# SwiftDiv's fork of LZ4

This is [SwiftDiv](https://github.com/SwiftDiv)'s fork of [LZ4](https://github.com/lz4/lz4), which adds a Swift package to the library. SwiftDiv uses it to compress its cassettes.

## What the fork adds

The branch `release`, the default, is upstream's `release` with these files:

- `Package.swift`: the package `lz4`, with the library `LZ4`, made of `lib/lz4.c` and `lib/lz4hc.c`: the block format and the high-compression compressor. The library's files are unchanged, under the BSD 2-Clause License of `lib/LICENSE`.
- `swift/include/module.modulemap`: the module `LZ4`, which exposes only `lib/lz4.h` and `lib/lz4hc.h`.
- `.gitignore`: SwiftPM's `.build/` and `.swiftpm/`.
- `README.md`: in place of upstream's, says what the fork is.
- `.github/workflows/upstream-release.yml`: every day, opens an issue when LZ4 has published a release whose version the fork hasn't tagged yet.
- `FORK-INFO.md`: this file.

## Versions

The fork's versions are tags without a `v`, made from upstream's version:

- the major is upstream's major;
- the minor is upstream's minor × 1000 + upstream's patch;
- the patch is the fork's own, 0 for upstream's release as it is, and one more for each fix of the fork's.

| Fork | What it is |
| --- | --- |
| `1.11001.0` | LZ4 1.11.1 |
| `1.11001.1` | LZ4 1.11.1 with a fix of the fork's |
| `1.11002.0` | LZ4 1.11.2 |
| `1.12000.0` | LZ4 1.12.0 |

So the fork can release a fix between two of upstream's releases, and a package that depends on it with `from:` gets both the fixes and upstream's new releases of the same major. Every version is above upstream's tags of the same major (`v1.12.0` reads as 1.12.0, below 1.11001.0), which have no `Package.swift`, so SwiftPM never picks those.

## Updating to a release of upstream

The workflow `Upstream release` opens an issue for each new release of LZ4, with these steps.

1. Fetch upstream's tags and merge the release into `release`, for example `git merge v1.11.2`. When upstream changed its `README.md`, the merge conflicts there: keep the fork's.
2. Tag the merge with the fork's version, `1.11002.0`, and push the branch and that tag only.
