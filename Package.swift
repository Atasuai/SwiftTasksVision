// swift-tools-version:5.9
import PackageDescription
import Foundation

let package = Package(
    name: "SwiftTasksVision",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "SwiftTasksVision",
            targets: ["SwiftTasksVision"]
        ),
        .executable(
            name: "UpdatePackage",
            targets: ["UpdatePackage"]
        )
    ],
    targets: [
        .target(
            name: "SwiftTasksVision",
            dependencies: ["SwiftTasksVisionCore"]
        ),
        .target(
            name: "SwiftTasksVisionCore",
            dependencies: ["MediaPipeCommonGraphLibraries", "MediaPipeTasksVision"],
            linkerSettings: [
                // -ObjC removed (Atasuai fork): unsafeFlags make a package unconsumable by version, which is
                // contagious to any package that depends on this one (AtasuaiLive). MediaPipeTasksVision is a static
                // lib whose Obj-C classes/categories still need -ObjC — so it is set on the ROOT APP target instead
                // (Atasuaiseller OTHER_LDFLAGS), which is exempt from the rule. See AtasuaiLiveiOS CHANGELOG 1.6.1.
                .linkedFramework("CoreMedia"),
                .linkedFramework("CoreVideo"),
                .linkedFramework("AVFoundation"),
                .linkedFramework("Accelerate"),
                .linkedFramework("CoreGraphics"),
                .linkedFramework("UIKit"),
                .linkedFramework("CoreImage"),
                .linkedFramework("ImageIO"),
                .linkedLibrary("c++")
            ]
        ),
        .binaryTarget(
            name: "MediaPipeTasksVision",
            path: "Dependencies/MediaPipeTasksVision.xcframework"
        ),
        .binaryTarget(
            name: "MediaPipeCommonGraphLibraries",
            path: "Dependencies/MediaPipeCommonGraphLibraries.xcframework"
        ),
        .executableTarget(
            name: "UpdatePackage",
            resources: [
                .process("Resources/MediaPipeVision.Info.plist")
            ]
        ),
    ]
)
