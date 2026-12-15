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
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/App.xcframework.zip",
            checksum: "546617a2018bd8142dd35401cbcdc34e69ed81dee8c49e9c344a689e7d32993c"
        ),

        // Flutter engine runtime
        .binaryTarget(
            name: "Flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/Flutter.xcframework.zip",
            checksum: "b4792e1a8649f336b8c525e4d8d9c41a2d9af5a8346c8ec0f364d02df3275e21"
        )
,
        // Flutter plugin: camera_avfoundation
        .binaryTarget(
            name: "camera_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/camera_avfoundation.xcframework.zip",
            checksum: "b96d3bce708d07d020a6d71f331825aec013b5275833c61050de80148ce50d46"
        )
,
        // Flutter plugin: connectivity_plus
        .binaryTarget(
            name: "connectivity_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/connectivity_plus.xcframework.zip",
            checksum: "f0e63705cef978a9d47a1c2894742cba029c786af595a17de0958fdf6a40c28d"
        )
,
        // Flutter plugin: device_info_plus
        .binaryTarget(
            name: "device_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/device_info_plus.xcframework.zip",
            checksum: "2b9c17d51b421743a136ae311fe79b0cbf8aef3160a4eb56ea9d4d36fae11cd1"
        )
,
        // Flutter plugin: flutter_blue_plus_darwin
        .binaryTarget(
            name: "flutter_blue_plus_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/flutter_blue_plus_darwin.xcframework.zip",
            checksum: "2f28847a25dbe9f3ff631ff4e666dfabc0b0e06efde5eb7b623897de5163b91c"
        )
,
        // Flutter plugin: flutter_local_notifications
        .binaryTarget(
            name: "flutter_local_notifications",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/flutter_local_notifications.xcframework.zip",
            checksum: "df0ffa5e088e611881984cdbce00a45ca3d9059fd9f072abd108675eac1e7b31"
        )
,
        // Flutter plugin: flutter_native_timezone_latest
        .binaryTarget(
            name: "flutter_native_timezone_latest",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/flutter_native_timezone_latest.xcframework.zip",
            checksum: "7589f4cd02bc8668818f2ccbdce9b1006d41c9645195b4aaafe364331eabd7ee"
        )
,
        // Flutter plugin: flutter_secure_storage
        .binaryTarget(
            name: "flutter_secure_storage",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/flutter_secure_storage.xcframework.zip",
            checksum: "d2ca26aec8c40305e9011dc961c710d0ff5a9117d235907fd8ecd402a029ed64"
        )
,
        // Flutter plugin: flutter_web_auth_2
        .binaryTarget(
            name: "flutter_web_auth_2",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/flutter_web_auth_2.xcframework.zip",
            checksum: "97d9f1916787db4164937c955fcfb80c811d244d7cd3524c6137bfbf38922eda"
        )
,
        // Flutter plugin: geolocator_apple
        .binaryTarget(
            name: "geolocator_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/geolocator_apple.xcframework.zip",
            checksum: "0ff759a8c376466d1bd0b788c3fedb94ae8903abef95a96a76b3755e3394987c"
        )
,
        // Flutter plugin: health
        .binaryTarget(
            name: "health",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/health.xcframework.zip",
            checksum: "61a73474818e6aec297023f791eff2c111adee8232982740781a10fbfc87ced6"
        )
,
        // Flutter plugin: image_picker_ios
        .binaryTarget(
            name: "image_picker_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/image_picker_ios.xcframework.zip",
            checksum: "41869c590f12c81682d4ad396779c4215e622b78a3575b587ca73e96c0895825"
        )
,
        // Flutter plugin: mapbox_maps_flutter
        .binaryTarget(
            name: "mapbox_maps_flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/mapbox_maps_flutter.xcframework.zip",
            checksum: "1b22cc2be604fd1e043e88b035060cb4674e2a7e418aa4841bc55f70512e34b6"
        )
,
        // Flutter plugin: MapboxCommon
        .binaryTarget(
            name: "MapboxCommon",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/MapboxCommon.xcframework.zip",
            checksum: "40d2823e4123797243cac016ba7239c172665ef20349b175faea63fd66fd02ad"
        )
,
        // Flutter plugin: MapboxCoreMaps
        .binaryTarget(
            name: "MapboxCoreMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/MapboxCoreMaps.xcframework.zip",
            checksum: "557c3a65c25a997462be7896a53e193f67b39028754025d799dccafbb936db17"
        )
,
        // Flutter plugin: MapboxMaps
        .binaryTarget(
            name: "MapboxMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/MapboxMaps.xcframework.zip",
            checksum: "0c5373163634973c91da4346dcafad6fadc78f6e65247b757e4307bc331387c3"
        )
,
        // Flutter plugin: NordicDFU
        .binaryTarget(
            name: "NordicDFU",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/NordicDFU.xcframework.zip",
            checksum: "a70a41e451e54b748b2c064422bd726097ddc24436afeb0436e39d25537d5034"
        )
,
        // Flutter plugin: package_info_plus
        .binaryTarget(
            name: "package_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/package_info_plus.xcframework.zip",
            checksum: "165c355a8374dd57e811b8cd53ea9d235f8faed142ea322abed89d80b297eebb"
        )
,
        // Flutter plugin: path_provider_foundation
        .binaryTarget(
            name: "path_provider_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/path_provider_foundation.xcframework.zip",
            checksum: "fc997001f9c220d512f2ba7010e78b72c5fc9554f5751f023f448007b7a349a8"
        )
,
        // Flutter plugin: permission_handler_apple
        .binaryTarget(
            name: "permission_handler_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/permission_handler_apple.xcframework.zip",
            checksum: "50aac0197cd06e6e584a5ed28604907430914dc0f28d6c5710abf583c38ec727"
        )
,
        // Flutter plugin: share_plus
        .binaryTarget(
            name: "share_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/share_plus.xcframework.zip",
            checksum: "5e324ea6689ceaebe37dd565afbeec0438e7cee0f81739504b480cdf4ad8df3f"
        )
,
        // Flutter plugin: shared_preferences_foundation
        .binaryTarget(
            name: "shared_preferences_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/shared_preferences_foundation.xcframework.zip",
            checksum: "b2cac098db68fc4baf9df5910a0d8e9b05cf36d399025c31c46127e57f7b8847"
        )
,
        // Flutter plugin: sqflite_darwin
        .binaryTarget(
            name: "sqflite_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/sqflite_darwin.xcframework.zip",
            checksum: "d913376abf487c1a4048ac4a7bd76742516d6bd2623ea83880bf87347a1bf6fc"
        )
,
        // Flutter plugin: Turf
        .binaryTarget(
            name: "Turf",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/Turf.xcframework.zip",
            checksum: "424d33fd9808025fa65a6d3d925a7f5545e1e8cfb2382ac6f4b0dc25067ef20e"
        )
,
        // Flutter plugin: url_launcher_ios
        .binaryTarget(
            name: "url_launcher_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/url_launcher_ios.xcframework.zip",
            checksum: "e0f5d0c093f676ef8df42c19bd77d29c3b6c6db23ac9d46e695639bf47dd7a55"
        )
,
        // Flutter plugin: video_player_avfoundation
        .binaryTarget(
            name: "video_player_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/video_player_avfoundation.xcframework.zip",
            checksum: "03d5d69e6d4ab985861232dac5bacb6c15ff34cc24e5b9d7e0a56ad8e8528d72"
        )
,
        // Flutter plugin: wakelock_plus
        .binaryTarget(
            name: "wakelock_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/wakelock_plus.xcframework.zip",
            checksum: "a8ab6d84ba402291090c3ece252e39ecf8d89d665d9c76a71d2a0fdb34075520"
        )
,
        // Flutter plugin: ZIPFoundation
        .binaryTarget(
            name: "ZIPFoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.3-test.387/ZIPFoundation.xcframework.zip",
            checksum: "a128fc99519d0ce6ab914f7f22b193a1e84a283463d9f28bf77c5bf97b2196ec"
        )
    ]
)
