// swift-tools-version:5.9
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
    dependencies: [
        // Firmware updates. Brings ZIPFoundation. Same version as the podspec.
        .package(url: "https://github.com/NordicSemiconductor/IOS-DFU-Library", exact: "4.16.0")
    ],
    targets: [
        // ObjC plugin registrant (separate target: SwiftPM/Xcode doesn't allow mixed-language in one target)
        .target(
            name: "FlutterPluginRegistrant",
            dependencies: ["Flutter", "camera_avfoundation", "connectivity_plus", "device_info_plus", "flutter_local_notifications", "flutter_native_timezone_latest", "flutter_secure_storage", "flutter_web_auth_2", "health", "image_picker_ios", "mapbox_maps_flutter", "MapboxCommon", "MapboxCoreMaps", "MapboxMaps", "package_info_plus", "path_provider_foundation", "permission_handler_apple", "share_plus", "shared_preferences_foundation", "sqflite_darwin", "Turf", "url_launcher_ios", "video_player_avfoundation", "wakelock_plus"],
            path: "FlutterPluginRegistrant",
            publicHeadersPath: "."
        ),

        // Swift wrapper API
        .target(
            name: "RollaSDK",
            dependencies: [.product(name: "NordicDFU", package: "IOS-DFU-Library"), "FlutterPluginRegistrant", "App", "Flutter", "camera_avfoundation", "connectivity_plus", "device_info_plus", "flutter_local_notifications", "flutter_native_timezone_latest", "flutter_secure_storage", "flutter_web_auth_2", "health", "image_picker_ios", "mapbox_maps_flutter", "MapboxCommon", "MapboxCoreMaps", "MapboxMaps", "package_info_plus", "path_provider_foundation", "permission_handler_apple", "share_plus", "shared_preferences_foundation", "sqflite_darwin", "Turf", "url_launcher_ios", "video_player_avfoundation", "wakelock_plus"],
            path: "Sources"
        ),

        // Flutter module (Dart code compiled to native)
        .binaryTarget(
            name: "App",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.6-test.394/App.xcframework.zip",
            checksum: "f53cf1ea895583132c15c6ed2800b68ad48d44806ad3a769abbe12ccce879b82"
        ),

        // Flutter engine runtime
        .binaryTarget(
            name: "Flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.6-test.394/Flutter.xcframework.zip",
            checksum: "0b1db1cf23ab9dfc74afcc28c88742b88967a89a1424d766adfde2fe14074050"
        )
,
        // Flutter plugin: camera_avfoundation
        .binaryTarget(
            name: "camera_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.6-test.394/camera_avfoundation.xcframework.zip",
            checksum: "9722eb1a3d90b24ad2e14ad719f583039163db5ced4408ca68c443dc69e02148"
        )
,
        // Flutter plugin: connectivity_plus
        .binaryTarget(
            name: "connectivity_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.6-test.394/connectivity_plus.xcframework.zip",
            checksum: "f4ad7fafa716b4204faa41f49cdc8a4593af1b95f050e2ed8d3d5e141d450f8e"
        )
,
        // Flutter plugin: device_info_plus
        .binaryTarget(
            name: "device_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.6-test.394/device_info_plus.xcframework.zip",
            checksum: "8044a2e69d98640caf77248f900dcb75be61d5b45ed36f1bff4a9e8a31c857dd"
        )
,
        // Flutter plugin: flutter_local_notifications
        .binaryTarget(
            name: "flutter_local_notifications",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.6-test.394/flutter_local_notifications.xcframework.zip",
            checksum: "b07a41bcb9b7bd9ed3faf106aa0911e8c6b6007d46a4bfe7463671c9fab2d0e4"
        )
,
        // Flutter plugin: flutter_native_timezone_latest
        .binaryTarget(
            name: "flutter_native_timezone_latest",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.6-test.394/flutter_native_timezone_latest.xcframework.zip",
            checksum: "f0babb1bd9b7e5e8234e5a9dba0f5ea36dbd3fe97cde9f2525ef16276cf25b9e"
        )
,
        // Flutter plugin: flutter_secure_storage
        .binaryTarget(
            name: "flutter_secure_storage",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.6-test.394/flutter_secure_storage.xcframework.zip",
            checksum: "0cbf6b1571b65dbd9c5c9a2a32e37ea4310071eaa40d4d6e5fdf12769a3a2f33"
        )
,
        // Flutter plugin: flutter_web_auth_2
        .binaryTarget(
            name: "flutter_web_auth_2",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.6-test.394/flutter_web_auth_2.xcframework.zip",
            checksum: "78d9ddbce8bf48d9a6f7c06eac677c2776f51aac664c7f1f5b06daf11346a1b8"
        )
,
        // Flutter plugin: health
        .binaryTarget(
            name: "health",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.6-test.394/health.xcframework.zip",
            checksum: "9797cab5abc97678df6899c08b5598f555e821a10f28ab7ce448618ab9da583a"
        )
,
        // Flutter plugin: image_picker_ios
        .binaryTarget(
            name: "image_picker_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.6-test.394/image_picker_ios.xcframework.zip",
            checksum: "118be9558ba6e16a1bea2e6f9e6c38130278b8e822412ed460289e489ad0c1db"
        )
,
        // Flutter plugin: mapbox_maps_flutter
        .binaryTarget(
            name: "mapbox_maps_flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.6-test.394/mapbox_maps_flutter.xcframework.zip",
            checksum: "c44396bfb380862a5659333666c7a7371054ab3940defcce70131a00ece50855"
        )
,
        // Flutter plugin: MapboxCommon
        .binaryTarget(
            name: "MapboxCommon",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.6-test.394/MapboxCommon.xcframework.zip",
            checksum: "2deca6186ca870810c58d222683da482ac667f0ffbad997d8fbd67aa95b3d7de"
        )
,
        // Flutter plugin: MapboxCoreMaps
        .binaryTarget(
            name: "MapboxCoreMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.6-test.394/MapboxCoreMaps.xcframework.zip",
            checksum: "8bcebdab0d72ae3c2803c14f09f04ae4d983d8c68445369100b44d367972edd5"
        )
,
        // Flutter plugin: MapboxMaps
        .binaryTarget(
            name: "MapboxMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.6-test.394/MapboxMaps.xcframework.zip",
            checksum: "69df228a44de930d8f1b7e3d3ae23e53d5fa4ebc9c345721678323f71a578a4a"
        )
,
        // Flutter plugin: package_info_plus
        .binaryTarget(
            name: "package_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.6-test.394/package_info_plus.xcframework.zip",
            checksum: "4a4b260422836466928d2d25b3665bbed8250285797561ec1658fe161180d411"
        )
,
        // Flutter plugin: path_provider_foundation
        .binaryTarget(
            name: "path_provider_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.6-test.394/path_provider_foundation.xcframework.zip",
            checksum: "586acccc90723db60c44519277f27b5a5b642b3d5750b247f90ffa53c6c99fb3"
        )
,
        // Flutter plugin: permission_handler_apple
        .binaryTarget(
            name: "permission_handler_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.6-test.394/permission_handler_apple.xcframework.zip",
            checksum: "3f6b753c43db8a7d4b835f71f90c41e2962cf5ae50f65a878f8dea605ed2d036"
        )
,
        // Flutter plugin: share_plus
        .binaryTarget(
            name: "share_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.6-test.394/share_plus.xcframework.zip",
            checksum: "870d5e0073d65b7d9178db46707e4b7494ed9870f9b653e7cfe5ea7fb3727e19"
        )
,
        // Flutter plugin: shared_preferences_foundation
        .binaryTarget(
            name: "shared_preferences_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.6-test.394/shared_preferences_foundation.xcframework.zip",
            checksum: "53d011cc1505bd271b0ae06981130986c0d7d4bf3faee4ebcf33ecea86118abf"
        )
,
        // Flutter plugin: sqflite_darwin
        .binaryTarget(
            name: "sqflite_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.6-test.394/sqflite_darwin.xcframework.zip",
            checksum: "d9464e2a13f4a63e9b01e31f97500a7911252bd0a101284219d2d8ef60e381de"
        )
,
        // Flutter plugin: Turf
        .binaryTarget(
            name: "Turf",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.6-test.394/Turf.xcframework.zip",
            checksum: "d85973cf221669388ff4a036aee3955ad010ecca867ab7605723e99fa47946a8"
        )
,
        // Flutter plugin: url_launcher_ios
        .binaryTarget(
            name: "url_launcher_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.6-test.394/url_launcher_ios.xcframework.zip",
            checksum: "34d5d3cfe37ab2f1ff28a8c4c6f1a069ee4ded42ef97a01fe20bf9f6d7d636cf"
        )
,
        // Flutter plugin: video_player_avfoundation
        .binaryTarget(
            name: "video_player_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.6-test.394/video_player_avfoundation.xcframework.zip",
            checksum: "ed35a479ea92db19e71cfa49cac8d97baf2fd6a521af191fb939a29ff43fa0b9"
        )
,
        // Flutter plugin: wakelock_plus
        .binaryTarget(
            name: "wakelock_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.6-test.394/wakelock_plus.xcframework.zip",
            checksum: "247843fa0872317536373896e862b859a443f3fab868c29648cae1e1ffaa8cc0"
        )
    ]
)
