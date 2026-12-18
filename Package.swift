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
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.389/App.xcframework.zip",
            checksum: "f056978927ebc65a9138ebaaf739fb47196cba5c947999ee298a9d66efbc2661"
        ),

        // Flutter engine runtime
        .binaryTarget(
            name: "Flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.389/Flutter.xcframework.zip",
            checksum: "9ee738cff68562676d5987f25b4ec75db607dbcee4e10bc0cf59c3ad84cafaba"
        )
,
        // Flutter plugin: camera_avfoundation
        .binaryTarget(
            name: "camera_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.389/camera_avfoundation.xcframework.zip",
            checksum: "1c39e591662de6e495aeac410640910cc30268bc8245669490d38f3c3bb9c24f"
        )
,
        // Flutter plugin: connectivity_plus
        .binaryTarget(
            name: "connectivity_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.389/connectivity_plus.xcframework.zip",
            checksum: "2bbdf0f7ac702386e46f45ce8eaee03b611945d9c9f319b8d1b20829b0dc1d8e"
        )
,
        // Flutter plugin: device_info_plus
        .binaryTarget(
            name: "device_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.389/device_info_plus.xcframework.zip",
            checksum: "a78a7ae49bfa45e8fa6aafd7f9b6ebbb3cba9c4703a908286d4a98b938cb4dec"
        )
,
        // Flutter plugin: flutter_local_notifications
        .binaryTarget(
            name: "flutter_local_notifications",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.389/flutter_local_notifications.xcframework.zip",
            checksum: "714667d4a21e7f2224497f465c2a955f829dd8829edbf7b40ed94bdaf11ac1c6"
        )
,
        // Flutter plugin: flutter_native_timezone_latest
        .binaryTarget(
            name: "flutter_native_timezone_latest",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.389/flutter_native_timezone_latest.xcframework.zip",
            checksum: "54de8d2febd493e320ed492ba232efaaf2398e08115c319ec7583ad581d64861"
        )
,
        // Flutter plugin: flutter_secure_storage
        .binaryTarget(
            name: "flutter_secure_storage",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.389/flutter_secure_storage.xcframework.zip",
            checksum: "2a427bdbce49f0b0370eddb29cfb214d44f60b14600b23f4d324474231703d0f"
        )
,
        // Flutter plugin: flutter_web_auth_2
        .binaryTarget(
            name: "flutter_web_auth_2",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.389/flutter_web_auth_2.xcframework.zip",
            checksum: "eb62dc4fec7b081a28eeecf15b0c4e0cefb24c02c3e1d638586b5b160065972f"
        )
,
        // Flutter plugin: health
        .binaryTarget(
            name: "health",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.389/health.xcframework.zip",
            checksum: "7f3ce714f1b6ca4fb9c32acf63a53db2622884da753121242536e5ffb4efaf49"
        )
,
        // Flutter plugin: image_picker_ios
        .binaryTarget(
            name: "image_picker_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.389/image_picker_ios.xcframework.zip",
            checksum: "645d5946459dec9b11f5f9cd77c9e926316ab7a8ceeadc3d5edaca653a16ee87"
        )
,
        // Flutter plugin: mapbox_maps_flutter
        .binaryTarget(
            name: "mapbox_maps_flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.389/mapbox_maps_flutter.xcframework.zip",
            checksum: "17488427744dfc0e61a69fa81fc4019c3d3b7eea228c438e6b32ed8e9ee0aeb9"
        )
,
        // Flutter plugin: MapboxCommon
        .binaryTarget(
            name: "MapboxCommon",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.389/MapboxCommon.xcframework.zip",
            checksum: "325cc8996ac9b265e0d145765111a9e39db5e9487ca5f7d5eae8c62b52550398"
        )
,
        // Flutter plugin: MapboxCoreMaps
        .binaryTarget(
            name: "MapboxCoreMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.389/MapboxCoreMaps.xcframework.zip",
            checksum: "43d305d468010d38ea1609209e2fdc53dfb465e854d47ba302d6582b13ad54eb"
        )
,
        // Flutter plugin: MapboxMaps
        .binaryTarget(
            name: "MapboxMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.389/MapboxMaps.xcframework.zip",
            checksum: "b0e9f9bbdc17d3f576ebb78dd276539efa9fb69687725c45ff1d4ece9395ee6c"
        )
,
        // Flutter plugin: NordicDFU
        .binaryTarget(
            name: "NordicDFU",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.389/NordicDFU.xcframework.zip",
            checksum: "d9d0d9a8a772a816fb6208aaa104e2e05aa3cde91b6d598392939ff4dac8f3c1"
        )
,
        // Flutter plugin: package_info_plus
        .binaryTarget(
            name: "package_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.389/package_info_plus.xcframework.zip",
            checksum: "e38ef79f61d5c868f9f7b8321d0dd7ca80cd0bf47f6a4465388ea08faeacd2c7"
        )
,
        // Flutter plugin: path_provider_foundation
        .binaryTarget(
            name: "path_provider_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.389/path_provider_foundation.xcframework.zip",
            checksum: "4210475b0504784ee9a3d2924b81cbdc29474beb1b77bd6b165016486755a191"
        )
,
        // Flutter plugin: permission_handler_apple
        .binaryTarget(
            name: "permission_handler_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.389/permission_handler_apple.xcframework.zip",
            checksum: "66e30eee20f21bd8418ab4b0d519a3c185d5f5134831b737024a340fc8525048"
        )
,
        // Flutter plugin: share_plus
        .binaryTarget(
            name: "share_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.389/share_plus.xcframework.zip",
            checksum: "6afe7b111766e78c9f982eabe66d09d642d17121d72dd7b8640f6ef3c2a58772"
        )
,
        // Flutter plugin: shared_preferences_foundation
        .binaryTarget(
            name: "shared_preferences_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.389/shared_preferences_foundation.xcframework.zip",
            checksum: "8f9a9c939b7e2dcab308b5cb7807c7a42602a87672455b348e8691fade18529a"
        )
,
        // Flutter plugin: sqflite_darwin
        .binaryTarget(
            name: "sqflite_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.389/sqflite_darwin.xcframework.zip",
            checksum: "8db6dc6c84de3ef05cdef881fa81c9b95cf08de060cf3eb5eea805c4a2fb888c"
        )
,
        // Flutter plugin: Turf
        .binaryTarget(
            name: "Turf",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.389/Turf.xcframework.zip",
            checksum: "2a247ed1794e990f621a747b99462ade0868e975c1680153e1e11af5f333fc29"
        )
,
        // Flutter plugin: url_launcher_ios
        .binaryTarget(
            name: "url_launcher_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.389/url_launcher_ios.xcframework.zip",
            checksum: "9cfc1dd4a7e6a3ddb364c655decc6b245162da29b23834b051965f3734288095"
        )
,
        // Flutter plugin: video_player_avfoundation
        .binaryTarget(
            name: "video_player_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.389/video_player_avfoundation.xcframework.zip",
            checksum: "c57aff319259c283ccba1227f6eafe8733147012ae48c17dc1851d718571264f"
        )
,
        // Flutter plugin: wakelock_plus
        .binaryTarget(
            name: "wakelock_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.389/wakelock_plus.xcframework.zip",
            checksum: "d48f054614c0594749a1a45bcb638f207738d3a4e78fec3fada51eed705bcfe6"
        )
,
        // Flutter plugin: ZIPFoundation
        .binaryTarget(
            name: "ZIPFoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.4-test.389/ZIPFoundation.xcframework.zip",
            checksum: "9eb7a7768179f24bc7fe2479e3290326ebdd03aa6c3278424d560f6c63c6f8f9"
        )
    ]
)
