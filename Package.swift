// swift-tools-version:5.5
// Rolla SDK for iOS
//
// Usage in Xcode:
// PROJECT → Package Dependencies → Add Package Dependency
// URL: https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios.git

import PackageDescription

let package = Package(
    name: "RollaSDK",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "RollaSDK",
            targets: ["RollaSDK"]
        )
    ],
    targets: [
        // ObjC plugin registrant (separate target: SwiftPM/Xcode doesn't allow mixed-language in one target)
        .target(
            name: "FlutterPluginRegistrant",
            dependencies: ["Flutter", "camera_avfoundation", "connectivity_plus", "device_info_plus", "flutter_local_notifications", "flutter_native_timezone_latest", "flutter_secure_storage", "flutter_web_auth_2", "health", "image_picker_ios", "mapbox_maps_flutter", "MapboxCommon", "MapboxCoreMaps", "MapboxMaps", "NordicDFU", "package_info_plus", "path_provider_foundation", "permission_handler_apple", "share_plus", "shared_preferences_foundation", "sqflite_darwin", "Turf", "url_launcher_ios", "video_player_avfoundation", "wakelock_plus", "ZIPFoundation"],
            path: "FlutterPluginRegistrant",
            publicHeadersPath: "."
        ),

        // Swift wrapper API
        .target(
            name: "RollaSDK",
            dependencies: ["FlutterPluginRegistrant", "App", "Flutter", "camera_avfoundation", "connectivity_plus", "device_info_plus", "flutter_local_notifications", "flutter_native_timezone_latest", "flutter_secure_storage", "flutter_web_auth_2", "health", "image_picker_ios", "mapbox_maps_flutter", "MapboxCommon", "MapboxCoreMaps", "MapboxMaps", "NordicDFU", "package_info_plus", "path_provider_foundation", "permission_handler_apple", "share_plus", "shared_preferences_foundation", "sqflite_darwin", "Turf", "url_launcher_ios", "video_player_avfoundation", "wakelock_plus", "ZIPFoundation"],
            path: "Sources"
        ),

        // Flutter module (Dart code compiled to native)
        .binaryTarget(
            name: "App",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.390/App.xcframework.zip",
            checksum: "4f544ef29e2adeac8561a1b3dcbc2a1f8222b9ff2004ae3b491c10b5adc1a508"
        ),

        // Flutter engine runtime
        .binaryTarget(
            name: "Flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.390/Flutter.xcframework.zip",
            checksum: "c5b102f50bb243fd902f9d99a1b85976f8c1db9023a9b3fb267bc8c74290f787"
        )
,
        // Flutter plugin: camera_avfoundation
        .binaryTarget(
            name: "camera_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.390/camera_avfoundation.xcframework.zip",
            checksum: "32e6f3228c85170941a2151876f88d6b536c579feb4823040b3668fff5bdecb4"
        )
,
        // Flutter plugin: connectivity_plus
        .binaryTarget(
            name: "connectivity_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.390/connectivity_plus.xcframework.zip",
            checksum: "cfd42c369679f4bb815e40ae502d7d40d0bfe46a694509e8284cf856dd21eeef"
        )
,
        // Flutter plugin: device_info_plus
        .binaryTarget(
            name: "device_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.390/device_info_plus.xcframework.zip",
            checksum: "14fe25d6954c9b21108a20e86d1104b342f9f562992c5500d0bfe7872c121a36"
        )
,
        // Flutter plugin: flutter_local_notifications
        .binaryTarget(
            name: "flutter_local_notifications",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.390/flutter_local_notifications.xcframework.zip",
            checksum: "3c483db72d714c4f17c680610c069ab5624377123f8ed8adddb825fd2f3cac95"
        )
,
        // Flutter plugin: flutter_native_timezone_latest
        .binaryTarget(
            name: "flutter_native_timezone_latest",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.390/flutter_native_timezone_latest.xcframework.zip",
            checksum: "b4edfb9b9886f9cafcd9979ab06c1b4522924d8458b1b4e54357da5dc5de92f6"
        )
,
        // Flutter plugin: flutter_secure_storage
        .binaryTarget(
            name: "flutter_secure_storage",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.390/flutter_secure_storage.xcframework.zip",
            checksum: "5a051b14aa3ed3fc5e3a90b43ef8f693a3705989dcbf916e0f550c1e7811498a"
        )
,
        // Flutter plugin: flutter_web_auth_2
        .binaryTarget(
            name: "flutter_web_auth_2",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.390/flutter_web_auth_2.xcframework.zip",
            checksum: "90072d64ae76ff3c06779afcc5e6db50ff9ae4f4af834ffc15e9bd586d318e64"
        )
,
        // Flutter plugin: health
        .binaryTarget(
            name: "health",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.390/health.xcframework.zip",
            checksum: "d15fa1919609c632e52c24758de33d3db30a96f47b50ed4771edfee810e19a47"
        )
,
        // Flutter plugin: image_picker_ios
        .binaryTarget(
            name: "image_picker_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.390/image_picker_ios.xcframework.zip",
            checksum: "96bc5370f63378093c2f4840c9c9e37225d18e4edb760abde48b669e9df8577f"
        )
,
        // Flutter plugin: mapbox_maps_flutter
        .binaryTarget(
            name: "mapbox_maps_flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.390/mapbox_maps_flutter.xcframework.zip",
            checksum: "5a0504015d82eb2325f29eb519d9ab1d4dd42eb9fe1be6587335d0b56b2803d2"
        )
,
        // Flutter plugin: MapboxCommon
        .binaryTarget(
            name: "MapboxCommon",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.390/MapboxCommon.xcframework.zip",
            checksum: "760798a47dc4a58804431579e520800efb2be551be80a23a102994ceaa22ec0f"
        )
,
        // Flutter plugin: MapboxCoreMaps
        .binaryTarget(
            name: "MapboxCoreMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.390/MapboxCoreMaps.xcframework.zip",
            checksum: "485f810ecc20b6db5f418afa0230576513c5f6ade214dc4cf9c08fe9719215b1"
        )
,
        // Flutter plugin: MapboxMaps
        .binaryTarget(
            name: "MapboxMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.390/MapboxMaps.xcframework.zip",
            checksum: "46cc42b46af2d0b6c598a0eb78268313b83a243498f77a91f8ff7253d2ff92bf"
        )
,
        // Flutter plugin: NordicDFU
        .binaryTarget(
            name: "NordicDFU",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.390/NordicDFU.xcframework.zip",
            checksum: "56cc5197440f9fb19a12f859ca08f80447c4ec02d10b189343abde6eaf15a5b5"
        )
,
        // Flutter plugin: package_info_plus
        .binaryTarget(
            name: "package_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.390/package_info_plus.xcframework.zip",
            checksum: "446484d6a48e540e0642f8c433ada533b2fbba4da971fd2a60b4db0a8f7f37dd"
        )
,
        // Flutter plugin: path_provider_foundation
        .binaryTarget(
            name: "path_provider_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.390/path_provider_foundation.xcframework.zip",
            checksum: "becf523b174c0081c8d420beecce468638011c5a59504e39ae198296206143b2"
        )
,
        // Flutter plugin: permission_handler_apple
        .binaryTarget(
            name: "permission_handler_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.390/permission_handler_apple.xcframework.zip",
            checksum: "0f80dee4e1eb3e7073c88dcccd009788ca939b23cb7e95f1b409327aac2e7a1b"
        )
,
        // Flutter plugin: share_plus
        .binaryTarget(
            name: "share_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.390/share_plus.xcframework.zip",
            checksum: "c32a88629b33681d5c7e4d59d88f1faa9a7d0799d8da56c20ce8e31492b2b089"
        )
,
        // Flutter plugin: shared_preferences_foundation
        .binaryTarget(
            name: "shared_preferences_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.390/shared_preferences_foundation.xcframework.zip",
            checksum: "c6e38409a77337a546230ba4034a2e895e6804e0db82064e0989fa45ef54988c"
        )
,
        // Flutter plugin: sqflite_darwin
        .binaryTarget(
            name: "sqflite_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.390/sqflite_darwin.xcframework.zip",
            checksum: "7ccf717a08907f0b55dd4359062252d5a5384dd00443cc12ae5db9dbc367c037"
        )
,
        // Flutter plugin: Turf
        .binaryTarget(
            name: "Turf",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.390/Turf.xcframework.zip",
            checksum: "91500219c6ff2f8feabadd9b086e7d4d1a943fe09243c683848eb51870777624"
        )
,
        // Flutter plugin: url_launcher_ios
        .binaryTarget(
            name: "url_launcher_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.390/url_launcher_ios.xcframework.zip",
            checksum: "11cc4e266a9af34e0861149a5c898a97a39ef9212c13284c07c76884b0e2bd6e"
        )
,
        // Flutter plugin: video_player_avfoundation
        .binaryTarget(
            name: "video_player_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.390/video_player_avfoundation.xcframework.zip",
            checksum: "aaaf9bb91d0e6126dbafb12584d878d1cf49d2a964a7d69b610e7ca3800c4700"
        )
,
        // Flutter plugin: wakelock_plus
        .binaryTarget(
            name: "wakelock_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.390/wakelock_plus.xcframework.zip",
            checksum: "d22470ddd7d15f98dd260ee14bb0c5888114c4a7f0a28f4d69e380d938f04b2a"
        )
,
        // Flutter plugin: ZIPFoundation
        .binaryTarget(
            name: "ZIPFoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.390/ZIPFoundation.xcframework.zip",
            checksum: "c0e8f4c5e4f5a36baf8504048c3879ee744dfce1c37a37de3ca4866e413f93e4"
        )
    ]
)
