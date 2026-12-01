# LZ4 for Swift

This is [SwiftDiv](https://github.com/SwiftDiv)'s fork of [LZ4](https://github.com/lz4/lz4), Yann Collet's lossless compression library, which adds a Swift package to it. The library's files are unchanged.

The package has the library `LZ4`, with LZ4's block format and its high-compression compressor (`lib/lz4.c` and `lib/lz4hc.c`), for macOS, Windows and Linux. Add it to a package with:

```swift
.package(url: "https://github.com/SwiftDiv/lz4.git", from: "1.11001.0"),
```

and the product to a target:

```swift
.product(name: "LZ4", package: "lz4"),
```

Then `import LZ4` gives LZ4's C functions, such as `LZ4_compress_HC` and `LZ4_decompress_safe`.

[FORK-INFO.md](FORK-INFO.md) says what the fork changes, how its versions are numbered from LZ4's, and how it's updated. For LZ4 itself, its documentation and its command-line tool, see [upstream's repository](https://github.com/lz4/lz4).

## Licence

The library, in `lib`, is under the BSD 2-Clause License, in [lib/LICENSE](lib/LICENSE). The rest of the repository is under the GPL-2.0-or-later, as [LICENSE](LICENSE) says; the Swift package builds only the library.
