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
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/App.xcframework.zip",
            checksum: "7146ef99a44eecb45f26e4ddb57e0568cfe4b80997b469e04a732fa9016722c7"
        ),

        // Flutter engine runtime
        .binaryTarget(
            name: "Flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/Flutter.xcframework.zip",
            checksum: "2dbf3ee7bb6b4ac5cbac41a166e73b7786fca647cf24c82dc429e973eeedfbdf"
        )
,
        // Flutter plugin: camera_avfoundation
        .binaryTarget(
            name: "camera_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/camera_avfoundation.xcframework.zip",
            checksum: "bfb14682316dac72aef3f193fba61a08809a52f0f906201668187c93a035d458"
        )
,
        // Flutter plugin: connectivity_plus
        .binaryTarget(
            name: "connectivity_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/connectivity_plus.xcframework.zip",
            checksum: "7ca564e8c8fdae8476309df6d431dde90b9d4da68768635653ddb19e02c43555"
        )
,
        // Flutter plugin: device_info_plus
        .binaryTarget(
            name: "device_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/device_info_plus.xcframework.zip",
            checksum: "f9316d4ac9bbc262aa5e23b25479957dee7486fb7e65bcdd8baa0cfc09442b31"
        )
,
        // Flutter plugin: flutter_blue_plus_darwin
        .binaryTarget(
            name: "flutter_blue_plus_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/flutter_blue_plus_darwin.xcframework.zip",
            checksum: "e8a01ad5077d294cabba968bfe5314affb6fecb8859974d4afd97b5d97aff96f"
        )
,
        // Flutter plugin: flutter_local_notifications
        .binaryTarget(
            name: "flutter_local_notifications",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/flutter_local_notifications.xcframework.zip",
            checksum: "307fde21e7cd2701713a932dd946dd6b87af8506e385aaa47659826adf3932f3"
        )
,
        // Flutter plugin: flutter_native_timezone_latest
        .binaryTarget(
            name: "flutter_native_timezone_latest",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/flutter_native_timezone_latest.xcframework.zip",
            checksum: "38d61493033f88e9bfa8d93b5635e7c8d483b853abb0c1111b225cfe3ed8ff13"
        )
,
        // Flutter plugin: flutter_secure_storage
        .binaryTarget(
            name: "flutter_secure_storage",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/flutter_secure_storage.xcframework.zip",
            checksum: "faf7fcefe4efb3ccb610be7c1400bc680ef0c49c3c424f9fddae09ef204b8aa8"
        )
,
        // Flutter plugin: flutter_web_auth_2
        .binaryTarget(
            name: "flutter_web_auth_2",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/flutter_web_auth_2.xcframework.zip",
            checksum: "2649a300f69e23c70884703502c345afe3ad978e44e1bc94933b21b38a858de1"
        )
,
        // Flutter plugin: geolocator_apple
        .binaryTarget(
            name: "geolocator_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/geolocator_apple.xcframework.zip",
            checksum: "1575393e8fa0fdd144899d6dab905012daaff681ed9f3081167d0bd65e9b2d98"
        )
,
        // Flutter plugin: health
        .binaryTarget(
            name: "health",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/health.xcframework.zip",
            checksum: "5567b42d5fd39b600560d86c9b586cfa275495bff98ac43ee5bbf09a0fe90f75"
        )
,
        // Flutter plugin: image_picker_ios
        .binaryTarget(
            name: "image_picker_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/image_picker_ios.xcframework.zip",
            checksum: "14b7c5a80e3d618a135f21618ec8cc1ad362a6ecc9f4699da3a057d962183beb"
        )
,
        // Flutter plugin: mapbox_maps_flutter
        .binaryTarget(
            name: "mapbox_maps_flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/mapbox_maps_flutter.xcframework.zip",
            checksum: "42ca3821295f4293283a6f382e406a1eac1f48a899b27bb7db3a8ef0777edb07"
        )
,
        // Flutter plugin: MapboxCommon
        .binaryTarget(
            name: "MapboxCommon",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/MapboxCommon.xcframework.zip",
            checksum: "e03e322a5642bdaadbfe53c6e041bae51e037c139eece95015478f1c58533398"
        )
,
        // Flutter plugin: MapboxCoreMaps
        .binaryTarget(
            name: "MapboxCoreMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/MapboxCoreMaps.xcframework.zip",
            checksum: "d9612ebdd6384ff458fcfd1156b108ec190770f18d84088cc704a29cd72eb9d2"
        )
,
        // Flutter plugin: MapboxMaps
        .binaryTarget(
            name: "MapboxMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/MapboxMaps.xcframework.zip",
            checksum: "6517a35fd46445a3a5a0b58e74cd9bd616f21b96eafb88ab05323b9330f7c26a"
        )
,
        // Flutter plugin: NordicDFU
        .binaryTarget(
            name: "NordicDFU",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/NordicDFU.xcframework.zip",
            checksum: "8f05c371641cc4cb416f82e418bf5d26992f715756b2297daede807ade9c6dd3"
        )
,
        // Flutter plugin: package_info_plus
        .binaryTarget(
            name: "package_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/package_info_plus.xcframework.zip",
            checksum: "71edbbf8d1ef3bde285953b3081dc0bc3381556bbd710d8128f9e58221a62dc0"
        )
,
        // Flutter plugin: path_provider_foundation
        .binaryTarget(
            name: "path_provider_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/path_provider_foundation.xcframework.zip",
            checksum: "23f86c402fa951c0a51bc956f21ea6507ede7a9aeaad1e26f260a30ff73b4af7"
        )
,
        // Flutter plugin: permission_handler_apple
        .binaryTarget(
            name: "permission_handler_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/permission_handler_apple.xcframework.zip",
            checksum: "56e4d60b1ccb3fb9595e93e63217870794e7719009fd43994c9d5df384dc1426"
        )
,
        // Flutter plugin: share_plus
        .binaryTarget(
            name: "share_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/share_plus.xcframework.zip",
            checksum: "a1d4d4a91643fa336c9d699fecf2d70d5be48b7bd7a6964280674b2e43e55b46"
        )
,
        // Flutter plugin: shared_preferences_foundation
        .binaryTarget(
            name: "shared_preferences_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/shared_preferences_foundation.xcframework.zip",
            checksum: "091528fc420c5ce4ba4205c634e4059b02f9ff88b7755e7de8ceda9849fbbd12"
        )
,
        // Flutter plugin: sqflite_darwin
        .binaryTarget(
            name: "sqflite_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/sqflite_darwin.xcframework.zip",
            checksum: "dbd7a773fb84edcdc79d15cd2310d4484eef748271021c40733f92c8fc41b0ad"
        )
,
        // Flutter plugin: Turf
        .binaryTarget(
            name: "Turf",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/Turf.xcframework.zip",
            checksum: "9c4049dd5a35b5a86d36ea1d70e95dc234ad52e3fdd866789681a678c382d2f2"
        )
,
        // Flutter plugin: url_launcher_ios
        .binaryTarget(
            name: "url_launcher_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/url_launcher_ios.xcframework.zip",
            checksum: "d74540fdcc1a26329498ef61ea569db23b9141e1904d2f9fb842d78e96348cd9"
        )
,
        // Flutter plugin: video_player_avfoundation
        .binaryTarget(
            name: "video_player_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/video_player_avfoundation.xcframework.zip",
            checksum: "fc8689ea4a61a8bb38846b893827696355ed1cf239ebf7e8eecdb90a7102daa5"
        )
,
        // Flutter plugin: wakelock_plus
        .binaryTarget(
            name: "wakelock_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/wakelock_plus.xcframework.zip",
            checksum: "bbb7fd3b640584932e341f3d08f15d17cd2a7cb418c11a14b9cdc84018eef3dc"
        )
,
        // Flutter plugin: ZIPFoundation
        .binaryTarget(
            name: "ZIPFoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.382/ZIPFoundation.xcframework.zip",
            checksum: "fb4263dedb9cc9c422a2d39f866b042291529211dbc4e07456fb2dd672cf7e50"
        )
    ]
)
