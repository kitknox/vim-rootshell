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
            url: "https://github.com/kitknox/vim-rootshell/releases/download/v0.2.4/vim.xcframework.zip",
            checksum: "ba093927f0ccd2909a4e1b32a9eff281ff93e7faf1938b8307214edf30e70c5a"
        ),
        .binaryTarget(
            name: "xxd",
            url: "https://github.com/kitknox/vim-rootshell/releases/download/v0.2.4/xxd.xcframework.zip",
            checksum: "133a9d12190faee5c8b462d88bd7cf8c83878b3a44945df102e5294df10016e8"
        ),
    ]
)
