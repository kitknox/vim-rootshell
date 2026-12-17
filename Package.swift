// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "vim",
    platforms: [
        .iOS(.v14),
        .macCatalyst(.v14),
        .visionOS(.v1),
    ],
    products: [
        .library(name: "vim", targets: ["vim", "xxd"]),
    ],
    targets: [
        .binaryTarget(
            name: "vim",
            url: "https://github.com/kitknox/vim-rootshell/releases/download/v0.2.3/vim.xcframework.zip",
            checksum: "8a0b40031cf6394cec29a67c4be219144b4fb95b7121f0221974f902ae5d25a7"
        ),
        .binaryTarget(
            name: "xxd",
            url: "https://github.com/kitknox/vim-rootshell/releases/download/v0.2.3/xxd.xcframework.zip",
            checksum: "fac0cc24864d049e3992ef4c5ccb9e85bdea14abf6cf63aa1f7f3b52cd9c3551"
        ),
    ]
)
