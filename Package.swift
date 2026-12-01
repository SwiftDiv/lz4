// swift-tools-version: 6.0

// LZ4's library as a Swift package: the block format (lz4.c) and the high-compression compressor (lz4hc.c), unchanged,
// under the BSD 2-Clause License of the lib directory.

import PackageDescription

let package = Package(
    name: "lz4",
    products: [
        .library(name: "LZ4", targets: ["LZ4"]),
    ],
    targets: [
        .target(
            name: "LZ4",
            path: ".",
            sources: ["lib/lz4.c", "lib/lz4hc.c"],
            publicHeadersPath: "swift/include"
        ),
    ],
    cLanguageStandard: .c99
)
