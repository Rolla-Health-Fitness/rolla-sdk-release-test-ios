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
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/App.xcframework.zip",
            checksum: "3cef87f6a269e3a78c2ef1fb4649e8a9b75783bacc72f2e5222b2f6436a39ad1"
        ),

        // Flutter engine runtime
        .binaryTarget(
            name: "Flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/Flutter.xcframework.zip",
            checksum: "096f628580b530b59c062a03e7207b3f447e5a6a70fd880c258285b7c479b4bf"
        )
,
        // Flutter plugin: camera_avfoundation
        .binaryTarget(
            name: "camera_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/camera_avfoundation.xcframework.zip",
            checksum: "c9c19398fceb23824b388b46dacd32059a5c431f994a99476a99940ec8ae7dc7"
        )
,
        // Flutter plugin: connectivity_plus
        .binaryTarget(
            name: "connectivity_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/connectivity_plus.xcframework.zip",
            checksum: "eda4be6d89ab207ab02acc4be704c5eb0978fc22638772f66ba3f231dc999f6a"
        )
,
        // Flutter plugin: device_info_plus
        .binaryTarget(
            name: "device_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/device_info_plus.xcframework.zip",
            checksum: "a43400e47a66179e6bdb8e1c1141fde97e2a504c56e5d4098beb235349c5c1e9"
        )
,
        // Flutter plugin: flutter_blue_plus_darwin
        .binaryTarget(
            name: "flutter_blue_plus_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/flutter_blue_plus_darwin.xcframework.zip",
            checksum: "979522974a88afa47537fb7c2b190b086d8f96e000e5c7629ce6c1e8b69d274c"
        )
,
        // Flutter plugin: flutter_local_notifications
        .binaryTarget(
            name: "flutter_local_notifications",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/flutter_local_notifications.xcframework.zip",
            checksum: "594210150f69f1d4ec9b0804f25dc711e17b02201d57df750cf8bdc628ad8b94"
        )
,
        // Flutter plugin: flutter_native_timezone_latest
        .binaryTarget(
            name: "flutter_native_timezone_latest",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/flutter_native_timezone_latest.xcframework.zip",
            checksum: "4cd4358ea2b250b1969cde8fbd708e2224ab54cfdebff4f78f0bc045d6c7f064"
        )
,
        // Flutter plugin: flutter_secure_storage
        .binaryTarget(
            name: "flutter_secure_storage",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/flutter_secure_storage.xcframework.zip",
            checksum: "442c6bdb53eafd368f49da2c1f06c296bacd1bd931890daeb2ba29bf722a48d2"
        )
,
        // Flutter plugin: flutter_web_auth_2
        .binaryTarget(
            name: "flutter_web_auth_2",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/flutter_web_auth_2.xcframework.zip",
            checksum: "8b4ad7658201f1cbb35a0ed56306e0b97f88d0ce8857b1988c1926e3a8b85227"
        )
,
        // Flutter plugin: geolocator_apple
        .binaryTarget(
            name: "geolocator_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/geolocator_apple.xcframework.zip",
            checksum: "87737b60e796b35b56ce8547eaea66d1e2816a1486bd50761acd9feb76ffa7e7"
        )
,
        // Flutter plugin: health
        .binaryTarget(
            name: "health",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/health.xcframework.zip",
            checksum: "141c7d74366c29eef4f06e74b9d358162e23e3e9a093d8a65220a3ce00e38c6e"
        )
,
        // Flutter plugin: image_picker_ios
        .binaryTarget(
            name: "image_picker_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/image_picker_ios.xcframework.zip",
            checksum: "764938c810c3ec98bfcacda49bb334d338fcc52946579daa2a2d3c009505ea51"
        )
,
        // Flutter plugin: mapbox_maps_flutter
        .binaryTarget(
            name: "mapbox_maps_flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/mapbox_maps_flutter.xcframework.zip",
            checksum: "6e608193d50e357194e54619b75e7d1d129a9f08bbcc9ecf63e88dac84977613"
        )
,
        // Flutter plugin: MapboxCommon
        .binaryTarget(
            name: "MapboxCommon",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/MapboxCommon.xcframework.zip",
            checksum: "a93dd44c806586ff36ea3b237558bfccc58bf5e0180697e259e261a427b1e5cd"
        )
,
        // Flutter plugin: MapboxCoreMaps
        .binaryTarget(
            name: "MapboxCoreMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/MapboxCoreMaps.xcframework.zip",
            checksum: "56be2bc784ccae45a387afc32177e035395022cdf2adbbde23f978243852b731"
        )
,
        // Flutter plugin: MapboxMaps
        .binaryTarget(
            name: "MapboxMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/MapboxMaps.xcframework.zip",
            checksum: "b5e269d6cd044f447b9af35deea8c93c60da6daa600e8c70f02166d483d1b8a2"
        )
,
        // Flutter plugin: NordicDFU
        .binaryTarget(
            name: "NordicDFU",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/NordicDFU.xcframework.zip",
            checksum: "dce8ff1dbac0cad5b9e9044f24b12552130c118265d6176d63af119d0c8c2968"
        )
,
        // Flutter plugin: package_info_plus
        .binaryTarget(
            name: "package_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/package_info_plus.xcframework.zip",
            checksum: "23b64e37068a24a81d5b55025e9548ebdee7b929c34fe83c7f4f6e30570199d0"
        )
,
        // Flutter plugin: path_provider_foundation
        .binaryTarget(
            name: "path_provider_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/path_provider_foundation.xcframework.zip",
            checksum: "4716dd39e403d6009571ec76dd64e7c585294c29c205ac89f536793dc5e42b6a"
        )
,
        // Flutter plugin: permission_handler_apple
        .binaryTarget(
            name: "permission_handler_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/permission_handler_apple.xcframework.zip",
            checksum: "ba1fce32923506e74f94add8dc8f3d77b30f3d7677058edfa410ef83bf7b2d7b"
        )
,
        // Flutter plugin: share_plus
        .binaryTarget(
            name: "share_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/share_plus.xcframework.zip",
            checksum: "6d78db3d0c44f83eb8dedd60ecc8c13f2ca2b707bc4d2cb48960e6962dfdddde"
        )
,
        // Flutter plugin: shared_preferences_foundation
        .binaryTarget(
            name: "shared_preferences_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/shared_preferences_foundation.xcframework.zip",
            checksum: "bffe0346698c1c9d78912bb9db9d1549a77b8130bcb057f985b6895a0926a5af"
        )
,
        // Flutter plugin: sqflite_darwin
        .binaryTarget(
            name: "sqflite_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/sqflite_darwin.xcframework.zip",
            checksum: "235590d0d344a4e6bcd9bdac575f6eba812e7ce156b4567591af2e568202bfea"
        )
,
        // Flutter plugin: Turf
        .binaryTarget(
            name: "Turf",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/Turf.xcframework.zip",
            checksum: "9df1755482d9874708edf707994a1e229de0217a4071398fc10e589f8758a4da"
        )
,
        // Flutter plugin: url_launcher_ios
        .binaryTarget(
            name: "url_launcher_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/url_launcher_ios.xcframework.zip",
            checksum: "86ffa4dae317cea64f33044726ffb49c9f597aa137f5e37bf542b30782920cc7"
        )
,
        // Flutter plugin: video_player_avfoundation
        .binaryTarget(
            name: "video_player_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/video_player_avfoundation.xcframework.zip",
            checksum: "950f15554d16bcb13e35c5898fd69c6c788a39bb8e9b9e2764bf3a01a9b162a1"
        )
,
        // Flutter plugin: wakelock_plus
        .binaryTarget(
            name: "wakelock_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/wakelock_plus.xcframework.zip",
            checksum: "c61b680dc9cd4961b956290427e786b964b3108d25724cc0e162977000e8cb98"
        )
,
        // Flutter plugin: ZIPFoundation
        .binaryTarget(
            name: "ZIPFoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.379/ZIPFoundation.xcframework.zip",
            checksum: "be223fc86470750c00b222bba4e9f6035dc0f75da31a2765c54b5c36e0664e1f"
        )
    ]
)
