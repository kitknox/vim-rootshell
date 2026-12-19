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
            url: "https://github.com/kitknox/vim-rootshell/releases/download/v0.2.5/vim.xcframework.zip",
            checksum: "217fc106322d1e6fb9919846e0d70e4b259e522bc41acac51865a65f6372eb57"
        ),
        .binaryTarget(
            name: "xxd",
            url: "https://github.com/kitknox/vim-rootshell/releases/download/v0.2.5/xxd.xcframework.zip",
            checksum: "a5617ca282385b27044e35c6f95a66845a4e8fb432da2f6f1b8039f8bc435944"
        ),
    ]
)
