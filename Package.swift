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
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/App.xcframework.zip",
            checksum: "a8e2542b161c9f58ba2bd9647f86a05f472c12415a011a2423be8c9802b08fde"
        ),

        // Flutter engine runtime
        .binaryTarget(
            name: "Flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/Flutter.xcframework.zip",
            checksum: "9a69a6d6b5caac860755081d8ebe3bc8be1e60f7d46324d21365eb48053ccb13"
        )
,
        // Flutter plugin: camera_avfoundation
        .binaryTarget(
            name: "camera_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/camera_avfoundation.xcframework.zip",
            checksum: "3e84fc78787f99a6adcfb953a82b720aaf0e8ff5d3d1fc83da5239e696b860a3"
        )
,
        // Flutter plugin: connectivity_plus
        .binaryTarget(
            name: "connectivity_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/connectivity_plus.xcframework.zip",
            checksum: "9062739c379164e66ee4d17306b78379c652fa70716ce58db9efcf341c2d29c1"
        )
,
        // Flutter plugin: device_info_plus
        .binaryTarget(
            name: "device_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/device_info_plus.xcframework.zip",
            checksum: "6bc3b05954040bba96f6e000ddb9c343728516fb32fa7b83e8c83bbb867c2754"
        )
,
        // Flutter plugin: flutter_blue_plus_darwin
        .binaryTarget(
            name: "flutter_blue_plus_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/flutter_blue_plus_darwin.xcframework.zip",
            checksum: "47e16285692230a592e5affcb50f35736be4a336c0fd5e4c9c94af91fb27600a"
        )
,
        // Flutter plugin: flutter_local_notifications
        .binaryTarget(
            name: "flutter_local_notifications",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/flutter_local_notifications.xcframework.zip",
            checksum: "a8a601482fe659a3ade1fe1a2881a173cd99f8ab965f50f63d8748b7cd1da720"
        )
,
        // Flutter plugin: flutter_native_timezone_latest
        .binaryTarget(
            name: "flutter_native_timezone_latest",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/flutter_native_timezone_latest.xcframework.zip",
            checksum: "f73e22de2136fecfa07f33cb09d04a4773638367fee50148dc3b04a49fe8fe1c"
        )
,
        // Flutter plugin: flutter_secure_storage
        .binaryTarget(
            name: "flutter_secure_storage",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/flutter_secure_storage.xcframework.zip",
            checksum: "f4aa2a0cd9c3be9769212dfde49b1b2d402c963b595f54b7cf28958e45314eeb"
        )
,
        // Flutter plugin: flutter_web_auth_2
        .binaryTarget(
            name: "flutter_web_auth_2",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/flutter_web_auth_2.xcframework.zip",
            checksum: "5c3f69c1a2771ea7846dd7a6a4e6a9abf8010a19699250f1692a66a003c23461"
        )
,
        // Flutter plugin: geolocator_apple
        .binaryTarget(
            name: "geolocator_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/geolocator_apple.xcframework.zip",
            checksum: "6f657e8b3cb907210e2f925aec0098549623aa6f52c91123c38c9444ea3bc92b"
        )
,
        // Flutter plugin: health
        .binaryTarget(
            name: "health",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/health.xcframework.zip",
            checksum: "4e9a5ab24118e7e94bfae07c25ab60abda38065f8949985cd05181a9bb3cc0b9"
        )
,
        // Flutter plugin: image_picker_ios
        .binaryTarget(
            name: "image_picker_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/image_picker_ios.xcframework.zip",
            checksum: "6e9a447048106077c991539a1e88aacadf7b0f27ee62610bfbed3b089581d52d"
        )
,
        // Flutter plugin: mapbox_maps_flutter
        .binaryTarget(
            name: "mapbox_maps_flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/mapbox_maps_flutter.xcframework.zip",
            checksum: "4bae6f913d795afbb5118901bccebe33cab2e1a1128291da4d6679911a3be11f"
        )
,
        // Flutter plugin: MapboxCommon
        .binaryTarget(
            name: "MapboxCommon",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/MapboxCommon.xcframework.zip",
            checksum: "ce2d66a796d1b04911f6735abd8b0918d363bc0e04674ca8505070a50c74982a"
        )
,
        // Flutter plugin: MapboxCoreMaps
        .binaryTarget(
            name: "MapboxCoreMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/MapboxCoreMaps.xcframework.zip",
            checksum: "108cb1efe1e4393e7027ae45a7bb40bee6274faa3e41a0605b78901bcf594f24"
        )
,
        // Flutter plugin: MapboxMaps
        .binaryTarget(
            name: "MapboxMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/MapboxMaps.xcframework.zip",
            checksum: "9024b2f45b7a1a5c190522b2850c336e8c333a2147491b522bd8e2853d36a47f"
        )
,
        // Flutter plugin: NordicDFU
        .binaryTarget(
            name: "NordicDFU",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/NordicDFU.xcframework.zip",
            checksum: "b204cf12181cec3fba1ab6f041257a4662e4779e460d4833924254c4829a7641"
        )
,
        // Flutter plugin: package_info_plus
        .binaryTarget(
            name: "package_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/package_info_plus.xcframework.zip",
            checksum: "3c6ad94643623d472b7c89208771b4a6f201ce956e9368ea52c8c32950ff5f0a"
        )
,
        // Flutter plugin: path_provider_foundation
        .binaryTarget(
            name: "path_provider_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/path_provider_foundation.xcframework.zip",
            checksum: "42a3ff21e0551e4a3739d028010ffe77ab93a29862383f082b4b24a5b01a7a3a"
        )
,
        // Flutter plugin: permission_handler_apple
        .binaryTarget(
            name: "permission_handler_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/permission_handler_apple.xcframework.zip",
            checksum: "011e989bed06e856ad4a5f5f66d547b7a3058926342ab63f053ec4d7656533e3"
        )
,
        // Flutter plugin: share_plus
        .binaryTarget(
            name: "share_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/share_plus.xcframework.zip",
            checksum: "47524e42ae7fb6a6b98556703a1e77d0d5ea1f6454715d054b48c7bd1a734a19"
        )
,
        // Flutter plugin: shared_preferences_foundation
        .binaryTarget(
            name: "shared_preferences_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/shared_preferences_foundation.xcframework.zip",
            checksum: "88e10189477b512f67060529a3e9d33cda7c138e96c49d94011c8fb703ae2b89"
        )
,
        // Flutter plugin: sqflite_darwin
        .binaryTarget(
            name: "sqflite_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/sqflite_darwin.xcframework.zip",
            checksum: "9a82163839276cef997ce39e48ca0c7f664c87b7d264f616e28eb45816428f9b"
        )
,
        // Flutter plugin: Turf
        .binaryTarget(
            name: "Turf",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/Turf.xcframework.zip",
            checksum: "63bc1354b98d8e65daebe5d8d6f38213177c41b7db1038f6d49fcedcde6bf56f"
        )
,
        // Flutter plugin: url_launcher_ios
        .binaryTarget(
            name: "url_launcher_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/url_launcher_ios.xcframework.zip",
            checksum: "82ec98443ac961dd5ecac8ef4d01ed353fa78d4c61678dbcd41a6ca73aa4c32b"
        )
,
        // Flutter plugin: video_player_avfoundation
        .binaryTarget(
            name: "video_player_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/video_player_avfoundation.xcframework.zip",
            checksum: "5915af01cdc85e2827cf8e1cdfd4e57ac32af08c833335511676b77c5e0c2760"
        )
,
        // Flutter plugin: wakelock_plus
        .binaryTarget(
            name: "wakelock_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/wakelock_plus.xcframework.zip",
            checksum: "3ff16bc6634c7602830b7070c4249922fe603cc2a31f528e57f51f8189a4dc3e"
        )
,
        // Flutter plugin: ZIPFoundation
        .binaryTarget(
            name: "ZIPFoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.380/ZIPFoundation.xcframework.zip",
            checksum: "a4e7b15901d5e5fd4b6dac2862dcb9e0eef45376000c7ed9faa91eed3ef88cfb"
        )
    ]
)
