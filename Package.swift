// swift-tools-version:5.9
// Mapsted iOS SDK 26.11.1 — SwiftPM manifest (hosted binaryTargets on MapstedHQ/mapsted-ios-sdk Release 26.11.1)
// MapSDK / SDWebImage / SSZipArchive stay on their 26.7.1 URLs: they are unchanged since 26.7.1
// (CocoaPods 26.11.1 still resolves mapsted-sdk-core-map 4.4.6.2), so they are not re-hosted under a new version.
// LAUNCH-SAFE: SDWebImage/SSZipArchive vendored as dynamic binaryTargets (correct @rpath install-names).
// Docs: https://developer.mapsted.com/mobile-sdk/getting-started/ios-getting-started/
import PackageDescription

let package = Package(
    name: "MapstedSDK",
    platforms: [.iOS(.v16)],
    products: [
        .library(name: "MapstedCore", targets: ["MapstedCore", "SSZipArchive", "MapstedSDKSupport"]),
        .library(name: "MapstedTriggersCore", targets: ["MapstedTriggersCore", "MapstedCore", "SSZipArchive", "MapstedSDKSupport"]),
        .library(name: "LocationMarketing", targets: ["LocationMarketing", "MapstedTriggersCore", "MapstedCore", "SSZipArchive", "MapstedSDKSupport"]),
        .library(name: "MapstedAlerts", targets: ["MapstedAlerts", "MapstedTriggersCore", "MapstedCore", "SSZipArchive", "MapstedSDKSupport"]),
        .library(name: "MapstedLocationShare", targets: ["MapstedLocationShare", "MapstedCore", "SSZipArchive", "MapstedSDKSupport"]),
        .library(name: "MapstedGeofence", targets: ["MapstedGeofence", "MapstedCore", "SSZipArchive", "MapstedSDKSupport"]),
        .library(name: "MapstedTopBarNotification", targets: ["MapstedTopBarNotification", "MapstedLocationShare", "MapstedCore", "SSZipArchive", "MapstedSDKSupport"]),
        .library(name: "MapstedComponentsUI", targets: ["MapstedComponentsUI", "MapstedComponentsCore", "LocationMarketing", "MapstedAlerts", "MapstedTopBarNotification", "MapstedLocationShare", "MapstedTriggersCore", "MapstedCore", "SDWebImage", "SSZipArchive", "MapstedSDKSupport"]),
        .library(name: "MapstedMap", targets: ["MapstedMap", "MapstedMapLibreDeps", "MapSDK", "MapstedCore", "SSZipArchive", "MapstedSDKSupport"]),
        .library(name: "MapstedMapUi", targets: ["MapstedMapUi", "MapstedMap", "MapstedMapLibreDeps", "MapSDK", "MapstedComponentsUI", "MapstedComponentsCore", "LocationMarketing", "MapstedAlerts", "MapstedLocationShare", "MapstedTopBarNotification", "MapstedTriggersCore", "MapstedCore", "SDWebImage", "SSZipArchive", "MapstedSDKSupport"]),
        .library(name: "AppTemplate", targets: ["AppTemplate", "MapstedMapUi", "MapstedMap", "MapstedMapLibreDeps", "MapSDK", "MapstedComponentsUI", "MapstedComponentsCore", "LocationMarketing", "MapstedAlerts", "MapstedLocationShare", "MapstedTopBarNotification", "MapstedTriggersCore", "MapstedCore", "SDWebImage", "SSZipArchive", "MapstedSDKSupport"]),
    ],
    dependencies: [
        .package(url: "https://github.com/maplibre/maplibre-gl-native-distribution", exact: "6.30.0"),
    ],
    targets: [
        .target(
            name: "MapstedMapLibreDeps",
            dependencies: [.product(name: "MapLibre", package: "maplibre-gl-native-distribution")],
            path: "Sources/MapstedMapLibreDeps"
        ),
        .target(
            name: "MapstedSDKSupport",
            path: "Sources/MapstedSDKSupport",
            linkerSettings: [
                .linkedFramework("GLKit"),
                .linkedLibrary("c++"),
                .linkedLibrary("z"),
            ]
        ),
        .binaryTarget(
            name: "MapstedCore",
            url: "https://github.com/MapstedHQ/mapsted-ios-sdk/releases/download/26.11.1/MapstedCore.xcframework.zip",
            checksum: "87792e4292cf9197ee30cd884e927c4125e9dea2bbd47a4d2e86282c2282fd72"
        ),
        .binaryTarget(
            name: "MapstedTriggersCore",
            url: "https://github.com/MapstedHQ/mapsted-ios-sdk/releases/download/26.11.1/MapstedTriggersCore.xcframework.zip",
            checksum: "228019cb7e877d5bd4c1883429c65695c229c3a0cd3c0248018503ba44e1805a"
        ),
        .binaryTarget(
            name: "MapstedComponentsCore",
            url: "https://github.com/MapstedHQ/mapsted-ios-sdk/releases/download/26.11.1/MapstedComponentsCore.xcframework.zip",
            checksum: "e16579cf8919cded8405fef1b77a9e01a9dd0eb4be38a51a1cf72522197b24b8"
        ),
        .binaryTarget(
            name: "LocationMarketing",
            url: "https://github.com/MapstedHQ/mapsted-ios-sdk/releases/download/26.11.1/LocationMarketing.xcframework.zip",
            checksum: "e960e9b75b6da072b8ff1e7de417c0f50e166e612bb500e1b90f252268f330a2"
        ),
        .binaryTarget(
            name: "MapstedAlerts",
            url: "https://github.com/MapstedHQ/mapsted-ios-sdk/releases/download/26.11.1/MapstedAlerts.xcframework.zip",
            checksum: "96b34a41c7e14efc75d2cd712d892ba5bb929646e4e5d8059d282f8d54fce5ae"
        ),
        .binaryTarget(
            name: "MapstedLocationShare",
            url: "https://github.com/MapstedHQ/mapsted-ios-sdk/releases/download/26.11.1/MapstedLocationShare.xcframework.zip",
            checksum: "7fc3729c98f22ccef9e2b2bfdad5312c00c23d8d3b825f3e773e0d6cc617f4c9"
        ),
        .binaryTarget(
            name: "MapstedGeofence",
            url: "https://github.com/MapstedHQ/mapsted-ios-sdk/releases/download/26.11.1/MapstedGeofence.xcframework.zip",
            checksum: "b23d6aea016a15462b363cfc8c480d1f15a16fcc4435a8a936fc2375e1436ae9"
        ),
        .binaryTarget(
            name: "MapstedTopBarNotification",
            url: "https://github.com/MapstedHQ/mapsted-ios-sdk/releases/download/26.11.1/MapstedTopBarNotification.xcframework.zip",
            checksum: "31bcca251ab08a450dcf3a7be9e494e510f37c1a41009da632d6c61613cd1854"
        ),
        .binaryTarget(
            name: "MapstedComponentsUI",
            url: "https://github.com/MapstedHQ/mapsted-ios-sdk/releases/download/26.11.1/MapstedComponentsUI.xcframework.zip",
            checksum: "82a8e0b10a2a63b8e78a41d035c8dc8c99fd758e50f31b3e746fe2b59a24dc0e"
        ),
        .binaryTarget(
            name: "MapstedMap",
            url: "https://github.com/MapstedHQ/mapsted-ios-sdk/releases/download/26.11.1/MapstedMap.xcframework.zip",
            checksum: "a279d0110acb2c48bc6a0b5028c675df87e9b6c2bf0b6b09d7b32ecb24227049"
        ),
        .binaryTarget(
            name: "MapstedMapUi",
            url: "https://github.com/MapstedHQ/mapsted-ios-sdk/releases/download/26.11.1/MapstedMapUi.xcframework.zip",
            checksum: "f6c293c5c119853c8d085691f3d3afcf0a9359545f42e931530df669a5a5bc57"
        ),
        .binaryTarget(
            name: "AppTemplate",
            url: "https://github.com/MapstedHQ/mapsted-ios-sdk/releases/download/26.11.1/AppTemplate.xcframework.zip",
            checksum: "246d8d49df3200e1787b438c06bb7080b6df71b405c7505541e574e61fc0d62a"
        ),
        .binaryTarget(
            name: "MapSDK",
            url: "https://github.com/MapstedHQ/mapsted-ios-sdk/releases/download/26.7.1/MapSDK.xcframework.zip",
            checksum: "6dfdd874e4d564eae744f08fc777da3aaef516c613083dd926baf75c43802b9a"
        ),
        .binaryTarget(
            name: "SDWebImage",
            url: "https://github.com/MapstedHQ/mapsted-ios-sdk/releases/download/26.7.1/SDWebImage.xcframework.zip",
            checksum: "9f17947257e52ca6d6ec74034f8bb2bc08602bca09ff8374a76b1ad712d27375"
        ),
        .binaryTarget(
            name: "SSZipArchive",
            url: "https://github.com/MapstedHQ/mapsted-ios-sdk/releases/download/26.7.1/SSZipArchive.xcframework.zip",
            checksum: "f6c47056955e047ddcff2a073b1c254a36d1860e924750bac5dc0f95b451453e"
        ),
    ]
)
