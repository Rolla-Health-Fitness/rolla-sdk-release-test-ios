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
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/App.xcframework.zip",
            checksum: "97ac1a3ae623e5357a0063b6580593dd547cf8ccf74bff8cbe229e9f03662e98"
        ),

        // Flutter engine runtime
        .binaryTarget(
            name: "Flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/Flutter.xcframework.zip",
            checksum: "8f1c635f72f26b1781d66f47d1b8952d2d56bb0ce4775ae447a3beb590ba7ec4"
        )
,
        // Flutter plugin: camera_avfoundation
        .binaryTarget(
            name: "camera_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/camera_avfoundation.xcframework.zip",
            checksum: "79b5bee08b3e35796c6cb077ed042a5e46149bf934a19aeed15131accfaf6072"
        )
,
        // Flutter plugin: connectivity_plus
        .binaryTarget(
            name: "connectivity_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/connectivity_plus.xcframework.zip",
            checksum: "6079fdebbb04266468aa143483487d6cf972df160b94ecc889ebd7cf79f4fb5e"
        )
,
        // Flutter plugin: device_info_plus
        .binaryTarget(
            name: "device_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/device_info_plus.xcframework.zip",
            checksum: "ebab811e8bacb40bf565d975c0e1afe45aa5c3eee740b9e7223cc72bd23e6e84"
        )
,
        // Flutter plugin: flutter_blue_plus_darwin
        .binaryTarget(
            name: "flutter_blue_plus_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/flutter_blue_plus_darwin.xcframework.zip",
            checksum: "b33a6d2e992a2e5b624c141fb8ce2741cce1ee95a2b6711e7da28fd73e25adb4"
        )
,
        // Flutter plugin: flutter_local_notifications
        .binaryTarget(
            name: "flutter_local_notifications",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/flutter_local_notifications.xcframework.zip",
            checksum: "199fe15bf66361e23c90016358153af3035fe0ba569fe41f07f4b853b6a1135f"
        )
,
        // Flutter plugin: flutter_native_timezone_latest
        .binaryTarget(
            name: "flutter_native_timezone_latest",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/flutter_native_timezone_latest.xcframework.zip",
            checksum: "f46282ae82284abf04033e61ab5da71b9f299e8909384fca2e6095d9d2e052db"
        )
,
        // Flutter plugin: flutter_secure_storage
        .binaryTarget(
            name: "flutter_secure_storage",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/flutter_secure_storage.xcframework.zip",
            checksum: "7ea9646c721b5108d423165043311e0cf219d8b275d1336d71f111a870aedf72"
        )
,
        // Flutter plugin: flutter_web_auth_2
        .binaryTarget(
            name: "flutter_web_auth_2",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/flutter_web_auth_2.xcframework.zip",
            checksum: "3646fbdb79e9497048c7e43d4e19eff231493ed485c94cfaaa43b068b674716e"
        )
,
        // Flutter plugin: geolocator_apple
        .binaryTarget(
            name: "geolocator_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/geolocator_apple.xcframework.zip",
            checksum: "44fcb54a53664e007b7a1d158b83d555ae6fddfbbbc311f317efdc68d11c9977"
        )
,
        // Flutter plugin: health
        .binaryTarget(
            name: "health",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/health.xcframework.zip",
            checksum: "258430d28212ec966cbf4534db453a1ce4bbfd07b951d050470d4218f174321f"
        )
,
        // Flutter plugin: image_picker_ios
        .binaryTarget(
            name: "image_picker_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/image_picker_ios.xcframework.zip",
            checksum: "a63ff9057252ae5cfadc0b99bbdb93ad083eff2b3413140add15e237075388d9"
        )
,
        // Flutter plugin: mapbox_maps_flutter
        .binaryTarget(
            name: "mapbox_maps_flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/mapbox_maps_flutter.xcframework.zip",
            checksum: "a98e05592b9008ac945f8dcbbf074794328ef9201fe202b1ea8d552523092f82"
        )
,
        // Flutter plugin: MapboxCommon
        .binaryTarget(
            name: "MapboxCommon",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/MapboxCommon.xcframework.zip",
            checksum: "f377daf64382bb67abd5599fa570cb7e724d15e6449076f9a03ef3e6b48df379"
        )
,
        // Flutter plugin: MapboxCoreMaps
        .binaryTarget(
            name: "MapboxCoreMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/MapboxCoreMaps.xcframework.zip",
            checksum: "2c112d9a9cd59ec3e6db1911585b29677ad0cf9599dc768f932ab2c4fefea853"
        )
,
        // Flutter plugin: MapboxMaps
        .binaryTarget(
            name: "MapboxMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/MapboxMaps.xcframework.zip",
            checksum: "7dcc7f234b53dd4db4ee525b1855f6de8d4aeee40bb7292b5714bcb61d3d09e7"
        )
,
        // Flutter plugin: NordicDFU
        .binaryTarget(
            name: "NordicDFU",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/NordicDFU.xcframework.zip",
            checksum: "63488d21d52ed561e8081b5434c8cb8d585407249974aed3733a7b2912623dbd"
        )
,
        // Flutter plugin: package_info_plus
        .binaryTarget(
            name: "package_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/package_info_plus.xcframework.zip",
            checksum: "e071bad38c9af1abf32a2e5713cb96a834f94b8c5b48bdfb112a184162228633"
        )
,
        // Flutter plugin: path_provider_foundation
        .binaryTarget(
            name: "path_provider_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/path_provider_foundation.xcframework.zip",
            checksum: "f10dc92a7a5d653cff349ea2c4e4b5ee8af9b753494988dfbca5c77ed70d97af"
        )
,
        // Flutter plugin: permission_handler_apple
        .binaryTarget(
            name: "permission_handler_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/permission_handler_apple.xcframework.zip",
            checksum: "df1c996f872023efa8ed11d3c17e9a594add1516dbc0dad623765c41b414aa87"
        )
,
        // Flutter plugin: share_plus
        .binaryTarget(
            name: "share_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/share_plus.xcframework.zip",
            checksum: "ab7f2ae4526c5fae7d87a8326cc27d283bf7b7b4029505fe4abf67cfc51ef3cd"
        )
,
        // Flutter plugin: shared_preferences_foundation
        .binaryTarget(
            name: "shared_preferences_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/shared_preferences_foundation.xcframework.zip",
            checksum: "a05ac827fcc17ae8e8bc56ead71edfb0eca03f5eb1d673f04165f5c8e8e5636f"
        )
,
        // Flutter plugin: sqflite_darwin
        .binaryTarget(
            name: "sqflite_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/sqflite_darwin.xcframework.zip",
            checksum: "20eb6a5db7b01d80bfd58a2626f725b8f2f49dbf048da475bc81a39660ffd46e"
        )
,
        // Flutter plugin: Turf
        .binaryTarget(
            name: "Turf",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/Turf.xcframework.zip",
            checksum: "baca8e93af9bcde88ad5370061006e0ff5ba898a9731de971db150cdcc9f05f0"
        )
,
        // Flutter plugin: url_launcher_ios
        .binaryTarget(
            name: "url_launcher_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/url_launcher_ios.xcframework.zip",
            checksum: "3fb270d7928394f3488d1d9c6aaf49edbeb94465fab2d001e72bfee27dd7c18a"
        )
,
        // Flutter plugin: video_player_avfoundation
        .binaryTarget(
            name: "video_player_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/video_player_avfoundation.xcframework.zip",
            checksum: "81c021a9a2ebbb39d30a742d48cac1c18d5cb74edd32b148a739aa55ee228453"
        )
,
        // Flutter plugin: wakelock_plus
        .binaryTarget(
            name: "wakelock_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/wakelock_plus.xcframework.zip",
            checksum: "1a9f3d7904edfd3c5fea5389f931d0eed8d83f614b5978fcb6fc8be297cca031"
        )
,
        // Flutter plugin: ZIPFoundation
        .binaryTarget(
            name: "ZIPFoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.383/ZIPFoundation.xcframework.zip",
            checksum: "36bec0dfe42830ce8f152da67116d6db37dbfa2c292173299e12e39541fa4017"
        )
    ]
)
