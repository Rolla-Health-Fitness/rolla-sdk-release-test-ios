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
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/App.xcframework.zip",
            checksum: "22d2ac8b55b972b90635bc85737dd12aa9a8ed77ce7b4de0b42cfe0186d2ea28"
        ),

        // Flutter engine runtime
        .binaryTarget(
            name: "Flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/Flutter.xcframework.zip",
            checksum: "d25eb3925e5dc3f763d1c6008e2ed24d1e5d8ed5227167ca179a1b880fe4683b"
        )
,
        // Flutter plugin: camera_avfoundation
        .binaryTarget(
            name: "camera_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/camera_avfoundation.xcframework.zip",
            checksum: "f506cbb6ebacd9875dcfdfcdee8932ded0bba130d161ba4513fdfd09fe2daecb"
        )
,
        // Flutter plugin: connectivity_plus
        .binaryTarget(
            name: "connectivity_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/connectivity_plus.xcframework.zip",
            checksum: "bd63ca725ea64fa3101a206efd8f97209cd987870909650b2a3c88941b3d58d4"
        )
,
        // Flutter plugin: device_info_plus
        .binaryTarget(
            name: "device_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/device_info_plus.xcframework.zip",
            checksum: "b1f490a0dcf1a10c888f4e07c6e13ffc8af7baa3f87d7373753550a8ba80ec26"
        )
,
        // Flutter plugin: flutter_blue_plus_darwin
        .binaryTarget(
            name: "flutter_blue_plus_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/flutter_blue_plus_darwin.xcframework.zip",
            checksum: "2d5139db0bab27b759a0dfe59c4dc173df036539c9e395e2150942f075d9efd4"
        )
,
        // Flutter plugin: flutter_local_notifications
        .binaryTarget(
            name: "flutter_local_notifications",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/flutter_local_notifications.xcframework.zip",
            checksum: "4a4f6a2be89abd0b87e8e76cc220770b21543516461508c78094196e8d294bf5"
        )
,
        // Flutter plugin: flutter_native_timezone_latest
        .binaryTarget(
            name: "flutter_native_timezone_latest",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/flutter_native_timezone_latest.xcframework.zip",
            checksum: "83846718be638a2a74ef4716e4ef366553f60c79d5d0986d38cd8d0610fd9836"
        )
,
        // Flutter plugin: flutter_secure_storage
        .binaryTarget(
            name: "flutter_secure_storage",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/flutter_secure_storage.xcframework.zip",
            checksum: "9f4fde0c77d7a4deed8870e5922c5200e56b0c530f21f019272068f63d04319c"
        )
,
        // Flutter plugin: flutter_web_auth_2
        .binaryTarget(
            name: "flutter_web_auth_2",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/flutter_web_auth_2.xcframework.zip",
            checksum: "64e5cbdf0358f9fdb275328410ba5b6374ac72453e352e4937427f8b32059430"
        )
,
        // Flutter plugin: geolocator_apple
        .binaryTarget(
            name: "geolocator_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/geolocator_apple.xcframework.zip",
            checksum: "f8727a365b35fd17f7f38329403faa2f3ccc622be3eed9f5116288a7cd8645e1"
        )
,
        // Flutter plugin: health
        .binaryTarget(
            name: "health",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/health.xcframework.zip",
            checksum: "2180a91f69042644aac4df489a8dd71ba25709807d0c2bff147c5c0d15a6f271"
        )
,
        // Flutter plugin: image_picker_ios
        .binaryTarget(
            name: "image_picker_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/image_picker_ios.xcframework.zip",
            checksum: "0924b32d9281ae61bf411772960de6729f59e1f7f35301e7e249185d9e7d0b8e"
        )
,
        // Flutter plugin: mapbox_maps_flutter
        .binaryTarget(
            name: "mapbox_maps_flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/mapbox_maps_flutter.xcframework.zip",
            checksum: "cdffaa80b7e72e54e01dd7e1435837aaeafb678249dadccb3e90aef4ae23861f"
        )
,
        // Flutter plugin: MapboxCommon
        .binaryTarget(
            name: "MapboxCommon",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/MapboxCommon.xcframework.zip",
            checksum: "39067f284922c5c8af52ab0d3dd8e5431d3ce0d118d6d6cafd33e9c232b0cd64"
        )
,
        // Flutter plugin: MapboxCoreMaps
        .binaryTarget(
            name: "MapboxCoreMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/MapboxCoreMaps.xcframework.zip",
            checksum: "2ab203451b1ab5d83fec0bd822c293fa92cb777f584464be35af4dac66d725f8"
        )
,
        // Flutter plugin: MapboxMaps
        .binaryTarget(
            name: "MapboxMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/MapboxMaps.xcframework.zip",
            checksum: "bea15698303337a3e8e09cf8f8f13b38bd9c82541b6756a1cfc664e73724b8d8"
        )
,
        // Flutter plugin: NordicDFU
        .binaryTarget(
            name: "NordicDFU",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/NordicDFU.xcframework.zip",
            checksum: "71e84d347f7c1eba35a96c756e07f09b4d4c244121d9854337691d136780ba43"
        )
,
        // Flutter plugin: package_info_plus
        .binaryTarget(
            name: "package_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/package_info_plus.xcframework.zip",
            checksum: "52d8e8451b139e682dce64ade5d553344e6b2f1b1b4b4094cf49734fe0ea8dcf"
        )
,
        // Flutter plugin: path_provider_foundation
        .binaryTarget(
            name: "path_provider_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/path_provider_foundation.xcframework.zip",
            checksum: "78d2d1fb304f1dff2242f1a98a7582318f30810e2cab88294e134a9c97343c86"
        )
,
        // Flutter plugin: permission_handler_apple
        .binaryTarget(
            name: "permission_handler_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/permission_handler_apple.xcframework.zip",
            checksum: "f558c02e910343816f51a867dc7caa0b6e030d383f901df4035b3b4c011009f1"
        )
,
        // Flutter plugin: share_plus
        .binaryTarget(
            name: "share_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/share_plus.xcframework.zip",
            checksum: "eab7e453a9dcebe3e8316cb7b7c2c9ded7ef67971d2bb515827ab0e9a3adadf5"
        )
,
        // Flutter plugin: shared_preferences_foundation
        .binaryTarget(
            name: "shared_preferences_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/shared_preferences_foundation.xcframework.zip",
            checksum: "f998e25f1393980476b2bfb2194fc9acb04beed362bddb02fdeb3f618c5b87e9"
        )
,
        // Flutter plugin: sqflite_darwin
        .binaryTarget(
            name: "sqflite_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/sqflite_darwin.xcframework.zip",
            checksum: "4836438c76a17aa3dbd4c0dd33c29a295deb28a4d5190fb6f63915978ec54d6d"
        )
,
        // Flutter plugin: Turf
        .binaryTarget(
            name: "Turf",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/Turf.xcframework.zip",
            checksum: "f6fcb22a90e5e761568e1b1a762eca861f25d4fa2daebc7fb688c741aaf9b53f"
        )
,
        // Flutter plugin: url_launcher_ios
        .binaryTarget(
            name: "url_launcher_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/url_launcher_ios.xcframework.zip",
            checksum: "58f559bdb67f33d304018c77e60e61783a91fa4629251991ac0e31ac315be591"
        )
,
        // Flutter plugin: video_player_avfoundation
        .binaryTarget(
            name: "video_player_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/video_player_avfoundation.xcframework.zip",
            checksum: "a343623bbba929fe6177d5c8637e2b0287e6d815b2f290c0752d474eb7d44292"
        )
,
        // Flutter plugin: wakelock_plus
        .binaryTarget(
            name: "wakelock_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/wakelock_plus.xcframework.zip",
            checksum: "52604ed6c29738c48b9221c8b1ce87e95408bf071a6b709ce0f7192738264ffa"
        )
,
        // Flutter plugin: ZIPFoundation
        .binaryTarget(
            name: "ZIPFoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.377/ZIPFoundation.xcframework.zip",
            checksum: "411714f5b545723a4e93ca8ac49b8c83defe3b87fd91b6dacf7dc398ae01c7ec"
        )
    ]
)
