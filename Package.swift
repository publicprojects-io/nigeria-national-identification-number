// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "nigeria-national-identification-number-with-swift",
    platforms: [.macOS(.v10_15), .iOS(.v13), .tvOS(.v13), .watchOS(.v6)],
    products: [
        .library(name: "PublicProjectsNigeriaNationalIdentificationNumber", targets: ["PublicProjectsNigeriaNationalIdentificationNumber"]),
    ],
    targets: [
        .target(name: "PublicProjectsNigeriaNationalIdentificationNumber", path: "implementations/swift/Sources/PublicProjectsNigeriaNationalIdentificationNumber"),
        .testTarget(name: "PublicProjectsNigeriaNationalIdentificationNumberTests", dependencies: ["PublicProjectsNigeriaNationalIdentificationNumber"], path: "implementations/swift/Tests/PublicProjectsNigeriaNationalIdentificationNumberTests"),
    ]
)
