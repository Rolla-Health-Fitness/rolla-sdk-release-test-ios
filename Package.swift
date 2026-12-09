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
            dependencies: ["Flutter", "camera_avfoundation", "connectivity_plus", "device_info_plus", "flutter_blue_plus_darwin", "flutter_local_notifications", "flutter_native_timezone_latest", "flutter_secure_storage", "flutter_web_auth_2", "geolocator_apple", "health", "image_picker_ios", "mapbox_maps_flutter", "MapboxCommon", "MapboxCoreMaps", "MapboxMaps", "NordicDFU", "package_info_plus", "path_provider_foundation", "permission_handler_apple", "share_plus", "shared_preferences_foundation", "sqflite_darwin", "Turf", "url_launcher_ios", "video_player_avfoundation", "wakelock_plus", "ZIPFoundation"],
            path: "FlutterPluginRegistrant",
            publicHeadersPath: "."
        ),

        // Swift wrapper API
        .target(
            name: "RollaSDK",
            dependencies: ["FlutterPluginRegistrant", "App", "Flutter", "camera_avfoundation", "connectivity_plus", "device_info_plus", "flutter_blue_plus_darwin", "flutter_local_notifications", "flutter_native_timezone_latest", "flutter_secure_storage", "flutter_web_auth_2", "geolocator_apple", "health", "image_picker_ios", "mapbox_maps_flutter", "MapboxCommon", "MapboxCoreMaps", "MapboxMaps", "NordicDFU", "package_info_plus", "path_provider_foundation", "permission_handler_apple", "share_plus", "shared_preferences_foundation", "sqflite_darwin", "Turf", "url_launcher_ios", "video_player_avfoundation", "wakelock_plus", "ZIPFoundation"],
            path: "Sources"
        ),

        // Flutter module (Dart code compiled to native)
        .binaryTarget(
            name: "App",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/App.xcframework.zip",
            checksum: "4924be73e76acc582376d6e4a83ad8dc0f334696cbfa8a59e85d6291c9f9a0b8"
        ),

        // Flutter engine runtime
        .binaryTarget(
            name: "Flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/Flutter.xcframework.zip",
            checksum: "50128fbd833779b6fdd6f1f7553062a62b18d9adb7cce8efb0a740f14b603f57"
        )
,
        // Flutter plugin: camera_avfoundation
        .binaryTarget(
            name: "camera_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/camera_avfoundation.xcframework.zip",
            checksum: "3d7e0356a9e73e349e5713ff24ee9acfcd7af372d358131a9fc56ac4211a41d4"
        )
,
        // Flutter plugin: connectivity_plus
        .binaryTarget(
            name: "connectivity_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/connectivity_plus.xcframework.zip",
            checksum: "b6390db3d118494486d1edca9a3e5c5b21a0895e582c66093edbf2218ec73d35"
        )
,
        // Flutter plugin: device_info_plus
        .binaryTarget(
            name: "device_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/device_info_plus.xcframework.zip",
            checksum: "282f1a2ca553972b6aeef86c91d90cb86a4b22c01a2ab81e28e75af3ec8ddf3f"
        )
,
        // Flutter plugin: flutter_blue_plus_darwin
        .binaryTarget(
            name: "flutter_blue_plus_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/flutter_blue_plus_darwin.xcframework.zip",
            checksum: "8c0834089c22e02b2bd243de888a63ad86213a17d03dd48f768ae59654f4aad6"
        )
,
        // Flutter plugin: flutter_local_notifications
        .binaryTarget(
            name: "flutter_local_notifications",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/flutter_local_notifications.xcframework.zip",
            checksum: "108b5cec70d4a5a167b8a2d36a03e14c641a354a394138abbae477ce4fb4f535"
        )
,
        // Flutter plugin: flutter_native_timezone_latest
        .binaryTarget(
            name: "flutter_native_timezone_latest",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/flutter_native_timezone_latest.xcframework.zip",
            checksum: "205648c5655d8327cf72c2ecb3d82af4ce5ab404ae3a51b1fe1c3aefd3059d14"
        )
,
        // Flutter plugin: flutter_secure_storage
        .binaryTarget(
            name: "flutter_secure_storage",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/flutter_secure_storage.xcframework.zip",
            checksum: "8ed9905e39148cb55995019f921bde0e4813d432184079841a24f7fc0908b9f5"
        )
,
        // Flutter plugin: flutter_web_auth_2
        .binaryTarget(
            name: "flutter_web_auth_2",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/flutter_web_auth_2.xcframework.zip",
            checksum: "aeac467a59556d1daede854c0305875f6af5ba9ab109ad0388bdac986d369c0c"
        )
,
        // Flutter plugin: geolocator_apple
        .binaryTarget(
            name: "geolocator_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/geolocator_apple.xcframework.zip",
            checksum: "0a03d2e8695ac816cffcf3d55af75795a6312a43ddde815ecca5605ab86919b8"
        )
,
        // Flutter plugin: health
        .binaryTarget(
            name: "health",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/health.xcframework.zip",
            checksum: "acd76cdc953dce85e01a5a43728dc7518201d9e74a599a1d8a77a95495bc119b"
        )
,
        // Flutter plugin: image_picker_ios
        .binaryTarget(
            name: "image_picker_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/image_picker_ios.xcframework.zip",
            checksum: "7eec96faf8a20abcfdb2a7a151239eb324f0da28d4a77d1ff86fca97cf412ebd"
        )
,
        // Flutter plugin: mapbox_maps_flutter
        .binaryTarget(
            name: "mapbox_maps_flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/mapbox_maps_flutter.xcframework.zip",
            checksum: "8c3e290045af77147f25c4b45154ce44cd9be5a61566b4972610a6c13c21af8c"
        )
,
        // Flutter plugin: MapboxCommon
        .binaryTarget(
            name: "MapboxCommon",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/MapboxCommon.xcframework.zip",
            checksum: "b0da5b9f3ca1a76670d32648d95ba7b364abb65a463a8e7511a88734ed9fbca8"
        )
,
        // Flutter plugin: MapboxCoreMaps
        .binaryTarget(
            name: "MapboxCoreMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/MapboxCoreMaps.xcframework.zip",
            checksum: "24abd405c17be0effa7c82ad573368bf00e685b74dee65835e5fa6e6aa175736"
        )
,
        // Flutter plugin: MapboxMaps
        .binaryTarget(
            name: "MapboxMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/MapboxMaps.xcframework.zip",
            checksum: "9571ae371d85959fe0a5290d9f479697649bc806cf7ea08d88bc84bcd8ca7eeb"
        )
,
        // Flutter plugin: NordicDFU
        .binaryTarget(
            name: "NordicDFU",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/NordicDFU.xcframework.zip",
            checksum: "0df0636f1d24d2cebc48d052f39b3f9e5629b94333bc7637c38ef2bfb9aae1b9"
        )
,
        // Flutter plugin: package_info_plus
        .binaryTarget(
            name: "package_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/package_info_plus.xcframework.zip",
            checksum: "218010141117ca6b52ef1fce5ba13d34b97260a0822bf70f4c1a57d83ecd80d1"
        )
,
        // Flutter plugin: path_provider_foundation
        .binaryTarget(
            name: "path_provider_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/path_provider_foundation.xcframework.zip",
            checksum: "270e96bd089a22ebe83e0edd58f197d2417e3624aa8d1e51e67cad50be7a0922"
        )
,
        // Flutter plugin: permission_handler_apple
        .binaryTarget(
            name: "permission_handler_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/permission_handler_apple.xcframework.zip",
            checksum: "ab712c7d1756fd881d24066cb62b0eea12bf870d619d56d7fd1f6d738691b7c5"
        )
,
        // Flutter plugin: share_plus
        .binaryTarget(
            name: "share_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/share_plus.xcframework.zip",
            checksum: "903797b6e5c834a7442d29bd42e69e3ee48a727e340cb362707790a26a44e549"
        )
,
        // Flutter plugin: shared_preferences_foundation
        .binaryTarget(
            name: "shared_preferences_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/shared_preferences_foundation.xcframework.zip",
            checksum: "fdb3a2c1ec8c27bd6c04074991a1e90a7d1f9d649d7dca71a216b47fe8cba30b"
        )
,
        // Flutter plugin: sqflite_darwin
        .binaryTarget(
            name: "sqflite_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/sqflite_darwin.xcframework.zip",
            checksum: "e15b9b433b6f888e73c5b06cf67fa75ad5377227d40ad7593937c0e8822ed862"
        )
,
        // Flutter plugin: Turf
        .binaryTarget(
            name: "Turf",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/Turf.xcframework.zip",
            checksum: "7241a97fa965c739ccbd01d767616ba244d28c994093b17c0207e8d0b67d13d2"
        )
,
        // Flutter plugin: url_launcher_ios
        .binaryTarget(
            name: "url_launcher_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/url_launcher_ios.xcframework.zip",
            checksum: "249caaff433fa0fade99bb3012b3be72930061304fbb1597f6520b69f6e312ef"
        )
,
        // Flutter plugin: video_player_avfoundation
        .binaryTarget(
            name: "video_player_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/video_player_avfoundation.xcframework.zip",
            checksum: "21b2b118adda218a29733de54dbc320ab83a68e8b9659c787ee44a0d91c0d210"
        )
,
        // Flutter plugin: wakelock_plus
        .binaryTarget(
            name: "wakelock_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/wakelock_plus.xcframework.zip",
            checksum: "438a1e0e18aee9590b7d4ff918a3b11d5b44727a34f8e937b7fd457a5b6322dd"
        )
,
        // Flutter plugin: ZIPFoundation
        .binaryTarget(
            name: "ZIPFoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.381/ZIPFoundation.xcframework.zip",
            checksum: "89cc9e8bc8d83fc0b23075315889a1725db81036b3ebda19c0e8221f5ab97285"
        )
    ]
)
