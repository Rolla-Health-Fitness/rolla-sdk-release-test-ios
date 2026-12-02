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
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/App.xcframework.zip",
            checksum: "6d87128415f3a3efea62b7bf9f940ad90c260108f1176deca5a1d51e299d2bd1"
        ),

        // Flutter engine runtime
        .binaryTarget(
            name: "Flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/Flutter.xcframework.zip",
            checksum: "a0339acbc908896029e3111bd5f25bd8949f63678c831e7300bb041941972684"
        )
,
        // Flutter plugin: camera_avfoundation
        .binaryTarget(
            name: "camera_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/camera_avfoundation.xcframework.zip",
            checksum: "4aeb52533c2dfe7dbdb01896312b6ae934a58c3a400d15c4f82c3f6b317d6a09"
        )
,
        // Flutter plugin: connectivity_plus
        .binaryTarget(
            name: "connectivity_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/connectivity_plus.xcframework.zip",
            checksum: "4644dc9b3c350ef85542c8ca403dc95c84e636aa8fa5d4ef12f5087b770b4ae7"
        )
,
        // Flutter plugin: device_info_plus
        .binaryTarget(
            name: "device_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/device_info_plus.xcframework.zip",
            checksum: "8faa0a2a6ccb149728a0633b5cbe9afdb3965807aba1abc97fe28537deebf6c9"
        )
,
        // Flutter plugin: flutter_blue_plus_darwin
        .binaryTarget(
            name: "flutter_blue_plus_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/flutter_blue_plus_darwin.xcframework.zip",
            checksum: "d4dc01788b1e0165b6c52a5ee9de77ef010ce25d677edeb117a0641fbc34fda4"
        )
,
        // Flutter plugin: flutter_local_notifications
        .binaryTarget(
            name: "flutter_local_notifications",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/flutter_local_notifications.xcframework.zip",
            checksum: "c71224d689f91147d40b964d647168c2cd68b21ca831c10f02d871f823db034d"
        )
,
        // Flutter plugin: flutter_native_timezone_latest
        .binaryTarget(
            name: "flutter_native_timezone_latest",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/flutter_native_timezone_latest.xcframework.zip",
            checksum: "2a4f71e8c5ed9adc5f989163d75c1198ae9df7eaf054e4c7548a0e5fc78cc5fc"
        )
,
        // Flutter plugin: flutter_secure_storage
        .binaryTarget(
            name: "flutter_secure_storage",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/flutter_secure_storage.xcframework.zip",
            checksum: "95546b8f6c96aea75184217951c76ddc33399d988f96888a3404ee69901bb651"
        )
,
        // Flutter plugin: flutter_web_auth_2
        .binaryTarget(
            name: "flutter_web_auth_2",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/flutter_web_auth_2.xcframework.zip",
            checksum: "d3e4e31372a0a3d754d86d584bbcdc2697979b8ecd1fd99e4aa5b87235badd37"
        )
,
        // Flutter plugin: geolocator_apple
        .binaryTarget(
            name: "geolocator_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/geolocator_apple.xcframework.zip",
            checksum: "6354de3728d3bb18d2fe3c4600ae82b1c475148aaadfdf429a558db78ec2b1ec"
        )
,
        // Flutter plugin: health
        .binaryTarget(
            name: "health",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/health.xcframework.zip",
            checksum: "c8935409b83dd92f6e93954cbc2673ec251ca5d5237ed22309d3e165fa159122"
        )
,
        // Flutter plugin: image_picker_ios
        .binaryTarget(
            name: "image_picker_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/image_picker_ios.xcframework.zip",
            checksum: "c60e713c82ce98318300a7ef8f1f0515051d4174b32c4edf2e1a2f3a02dc3a8d"
        )
,
        // Flutter plugin: mapbox_maps_flutter
        .binaryTarget(
            name: "mapbox_maps_flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/mapbox_maps_flutter.xcframework.zip",
            checksum: "d34dbe795fc7c74c67bf24cc62cba9b172ce6092d9a7320a21bf7ef99eaee33e"
        )
,
        // Flutter plugin: MapboxCommon
        .binaryTarget(
            name: "MapboxCommon",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/MapboxCommon.xcframework.zip",
            checksum: "636afc94173698a56cf3efe024df37afab53737e20b84b489fa5fe43afdb2a55"
        )
,
        // Flutter plugin: MapboxCoreMaps
        .binaryTarget(
            name: "MapboxCoreMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/MapboxCoreMaps.xcframework.zip",
            checksum: "774c113d16de7248a93280d08cb0d84fce7f57ec2f2b79f04a507584a828e715"
        )
,
        // Flutter plugin: MapboxMaps
        .binaryTarget(
            name: "MapboxMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/MapboxMaps.xcframework.zip",
            checksum: "ddce3034c02c39e44d0ce152089d218a9b1cc47f7b9ffd028fb379776ba39817"
        )
,
        // Flutter plugin: NordicDFU
        .binaryTarget(
            name: "NordicDFU",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/NordicDFU.xcframework.zip",
            checksum: "38eabdc1b685a57e0527eb57f2e9723b343e255ca2fbd1e7db762e9dcc758512"
        )
,
        // Flutter plugin: package_info_plus
        .binaryTarget(
            name: "package_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/package_info_plus.xcframework.zip",
            checksum: "2e34e9f059cbe34a1e9c71d134fab8373e99e70b2557cdee3724c04a1c1fb96d"
        )
,
        // Flutter plugin: path_provider_foundation
        .binaryTarget(
            name: "path_provider_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/path_provider_foundation.xcframework.zip",
            checksum: "da93aa80928b6378aff7761c6bdce1597c6847f362c8074e6e6fdfc5d77e7fb2"
        )
,
        // Flutter plugin: permission_handler_apple
        .binaryTarget(
            name: "permission_handler_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/permission_handler_apple.xcframework.zip",
            checksum: "0956e54b74b6717c7c83414d5fdf49be83b8f9d65dc61adf1f205c6b97b5f2f7"
        )
,
        // Flutter plugin: share_plus
        .binaryTarget(
            name: "share_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/share_plus.xcframework.zip",
            checksum: "c0ef9e67d9e41178b7a5f164e7d274ced5e9694d61820005b692cbf7758de86b"
        )
,
        // Flutter plugin: shared_preferences_foundation
        .binaryTarget(
            name: "shared_preferences_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/shared_preferences_foundation.xcframework.zip",
            checksum: "8291edf06549b3c165e27f3b12c74c098519a3cdaed9d7d5596f41afa3e15403"
        )
,
        // Flutter plugin: sqflite_darwin
        .binaryTarget(
            name: "sqflite_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/sqflite_darwin.xcframework.zip",
            checksum: "9a30dd7530bd9bb1925bfed69925cdb378017c99ff5bd9dfca36e847d1dc7056"
        )
,
        // Flutter plugin: Turf
        .binaryTarget(
            name: "Turf",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/Turf.xcframework.zip",
            checksum: "0182cece8fc12369aab9923e5455147d01d74a67889b7012c83ac1bb6cb4d3c4"
        )
,
        // Flutter plugin: url_launcher_ios
        .binaryTarget(
            name: "url_launcher_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/url_launcher_ios.xcframework.zip",
            checksum: "e980f98517cf0242ed45cbeab5d7c04e1472f58679845956a90b8c6cd589e2f6"
        )
,
        // Flutter plugin: video_player_avfoundation
        .binaryTarget(
            name: "video_player_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/video_player_avfoundation.xcframework.zip",
            checksum: "4f46cfa24148235564ce0aa8991cc4f7e87cc3033bb5be60deaf2cb7f749f8ab"
        )
,
        // Flutter plugin: wakelock_plus
        .binaryTarget(
            name: "wakelock_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/wakelock_plus.xcframework.zip",
            checksum: "e2ec2dc231fce571f5f728832b3e4d6de213c6c0627e93fc9730115527b45f8d"
        )
,
        // Flutter plugin: ZIPFoundation
        .binaryTarget(
            name: "ZIPFoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.376/ZIPFoundation.xcframework.zip",
            checksum: "d1f335a4e10ba7e27944f8688ceefb1b51adefbee4c07919b629bcfa11211ef7"
        )
    ]
)
