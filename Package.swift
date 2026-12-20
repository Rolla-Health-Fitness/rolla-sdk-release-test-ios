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
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.5-test.392/App.xcframework.zip",
            checksum: "ad52e1f62c688a600e4159fbb0507913209bcf7b69340898baf8486fd51ff676"
        ),

        // Flutter engine runtime
        .binaryTarget(
            name: "Flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.5-test.392/Flutter.xcframework.zip",
            checksum: "e7ffdf870a3ca5b0d97a187bf3aaa1426fb90630bb0efb0417af46eb66f68c93"
        )
,
        // Flutter plugin: camera_avfoundation
        .binaryTarget(
            name: "camera_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.5-test.392/camera_avfoundation.xcframework.zip",
            checksum: "a5d33e1ebe3ee1c54a3bef3ca5e55d0eb2a903baf3ad97ea886305a8f87f7ec1"
        )
,
        // Flutter plugin: connectivity_plus
        .binaryTarget(
            name: "connectivity_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.5-test.392/connectivity_plus.xcframework.zip",
            checksum: "db6b5783010f6024c6a867ef98d6b49357319eb6812b2bac6d46cae16daa6ec9"
        )
,
        // Flutter plugin: device_info_plus
        .binaryTarget(
            name: "device_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.5-test.392/device_info_plus.xcframework.zip",
            checksum: "1ed8cbab223e2a45d1c75732ff2e5184b8cd9d60ca2c1b60967401e9b9eae861"
        )
,
        // Flutter plugin: flutter_local_notifications
        .binaryTarget(
            name: "flutter_local_notifications",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.5-test.392/flutter_local_notifications.xcframework.zip",
            checksum: "4b09bf2c88dad945fed1eb11bc0f7a167d896a39e6780131373998eb43208b2c"
        )
,
        // Flutter plugin: flutter_native_timezone_latest
        .binaryTarget(
            name: "flutter_native_timezone_latest",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.5-test.392/flutter_native_timezone_latest.xcframework.zip",
            checksum: "12330e4bec1c63aa700a5eb09a9edfa255201b4d42ae5e1fe2ee62cfd2ad3d9c"
        )
,
        // Flutter plugin: flutter_secure_storage
        .binaryTarget(
            name: "flutter_secure_storage",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.5-test.392/flutter_secure_storage.xcframework.zip",
            checksum: "77253a964b81e615cc148522d6e3ce74c640186c6e84b9a9156baed1c541f57b"
        )
,
        // Flutter plugin: flutter_web_auth_2
        .binaryTarget(
            name: "flutter_web_auth_2",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.5-test.392/flutter_web_auth_2.xcframework.zip",
            checksum: "55beaa1898f0045e9b464d84aedc55451f738cf1ffe25c8bb23fdfae177099ab"
        )
,
        // Flutter plugin: health
        .binaryTarget(
            name: "health",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.5-test.392/health.xcframework.zip",
            checksum: "b7fb794ce8066ca044a4d7a4b6fc6a6a2152c9fd40957d0482c15d2ef8334cb6"
        )
,
        // Flutter plugin: image_picker_ios
        .binaryTarget(
            name: "image_picker_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.5-test.392/image_picker_ios.xcframework.zip",
            checksum: "d754e44fc36e23d87b37e00054c1d66beb5eea8d6977420404f1fc53ffb577a7"
        )
,
        // Flutter plugin: mapbox_maps_flutter
        .binaryTarget(
            name: "mapbox_maps_flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.5-test.392/mapbox_maps_flutter.xcframework.zip",
            checksum: "0385644c1eff70dbe97eeb0f168b626c5fc77f10b5fde6d1c97fbe8cf22835d0"
        )
,
        // Flutter plugin: MapboxCommon
        .binaryTarget(
            name: "MapboxCommon",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.5-test.392/MapboxCommon.xcframework.zip",
            checksum: "ad1e7e768cd2fb0ab7086ccaac74af4dfe150955ad0d4f9477bd887d336866f1"
        )
,
        // Flutter plugin: MapboxCoreMaps
        .binaryTarget(
            name: "MapboxCoreMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.5-test.392/MapboxCoreMaps.xcframework.zip",
            checksum: "7c004cc72dfbc3e948584be41fa975e954cbb5498e334f19e3c0db63528aab55"
        )
,
        // Flutter plugin: MapboxMaps
        .binaryTarget(
            name: "MapboxMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.5-test.392/MapboxMaps.xcframework.zip",
            checksum: "2c8300a3a3203031415ffee1c342fc3d5f24a986b2486914b47c9dd8c888eede"
        )
,
        // Flutter plugin: NordicDFU
        .binaryTarget(
            name: "NordicDFU",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.5-test.392/NordicDFU.xcframework.zip",
            checksum: "fc247e54c3b7541cd0653f997a5a8d21c018618427fd862f2d5c217819b0ec97"
        )
,
        // Flutter plugin: package_info_plus
        .binaryTarget(
            name: "package_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.5-test.392/package_info_plus.xcframework.zip",
            checksum: "05784779479387aca025c4de919a7be3ad1fa07e6cceb41d6f553749893083be"
        )
,
        // Flutter plugin: path_provider_foundation
        .binaryTarget(
            name: "path_provider_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.5-test.392/path_provider_foundation.xcframework.zip",
            checksum: "e01a2032e049f29c29d2e754297cbeed511db9694742437f196f7acbef56bc63"
        )
,
        // Flutter plugin: permission_handler_apple
        .binaryTarget(
            name: "permission_handler_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.5-test.392/permission_handler_apple.xcframework.zip",
            checksum: "a4d3ec0956931a9e10b29adf93bb6144b416e12643ed5ac69029932d26b060a3"
        )
,
        // Flutter plugin: share_plus
        .binaryTarget(
            name: "share_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.5-test.392/share_plus.xcframework.zip",
            checksum: "962b65f3db7e0ac276b2f09da530fa5255c758cf205df7de026e2e23278a9e92"
        )
,
        // Flutter plugin: shared_preferences_foundation
        .binaryTarget(
            name: "shared_preferences_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.5-test.392/shared_preferences_foundation.xcframework.zip",
            checksum: "3308a34b187d8fc87685a2e56fc25281162d26a20ecadab55d609137681d630c"
        )
,
        // Flutter plugin: sqflite_darwin
        .binaryTarget(
            name: "sqflite_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.5-test.392/sqflite_darwin.xcframework.zip",
            checksum: "eed50e2fb12e19e9f8b471d9b3a7f26a2853127b077389ed510fdd5797679b6b"
        )
,
        // Flutter plugin: Turf
        .binaryTarget(
            name: "Turf",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.5-test.392/Turf.xcframework.zip",
            checksum: "54be0d5a2dfdb99e99ead7c04dda983ca33001dbb31855df852c8fab11e246c1"
        )
,
        // Flutter plugin: url_launcher_ios
        .binaryTarget(
            name: "url_launcher_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.5-test.392/url_launcher_ios.xcframework.zip",
            checksum: "bec074d1d5706f94becd9e2621ce0b5000d44b40bd56e22f1a7bdfc23ce913e7"
        )
,
        // Flutter plugin: video_player_avfoundation
        .binaryTarget(
            name: "video_player_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.5-test.392/video_player_avfoundation.xcframework.zip",
            checksum: "4f853522fdb945c16d04ac59f199c3d4e766173f78ab7bcf7d226d420f05f0e4"
        )
,
        // Flutter plugin: wakelock_plus
        .binaryTarget(
            name: "wakelock_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.5-test.392/wakelock_plus.xcframework.zip",
            checksum: "6018958926ecf23040b844ca7812d0abe37912a09c44a4f0c7ee0aac7934fca0"
        )
,
        // Flutter plugin: ZIPFoundation
        .binaryTarget(
            name: "ZIPFoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.5-test.392/ZIPFoundation.xcframework.zip",
            checksum: "b7bf85cb3af03ad94f750e42b5c1bfa014f1763533ea79635176b6d923386250"
        )
    ]
)
