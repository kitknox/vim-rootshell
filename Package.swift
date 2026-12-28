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
            url: "https://github.com/kitknox/vim-rootshell/releases/download/v0.2.6/vim.xcframework.zip",
            checksum: "5bba5adf1cde0420000f6396c6e74a1babcad440babd47e58849cfbba4c7e039"
        ),
        .binaryTarget(
            name: "xxd",
            url: "https://github.com/kitknox/vim-rootshell/releases/download/v0.2.6/xxd.xcframework.zip",
            checksum: "575a61abc8a1d57f7ac3d847cbe48f254d4ad5a78b37aa45ee994315bea05c49"
        ),
    ]
)
