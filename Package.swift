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
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/App.xcframework.zip",
            checksum: "3636d375f619db844b51dce315f8aab29729f899dfb885358d352fbd48ede959"
        ),

        // Flutter engine runtime
        .binaryTarget(
            name: "Flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/Flutter.xcframework.zip",
            checksum: "18fdc67c112d84786bab6d30edfa20590375200a0496e626ec4bb60ec698c8a7"
        )
,
        // Flutter plugin: camera_avfoundation
        .binaryTarget(
            name: "camera_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/camera_avfoundation.xcframework.zip",
            checksum: "d60f99ea30db5ff107fb3e28065415588aa47b9df4f5c71c3eb50eb1c3b514bc"
        )
,
        // Flutter plugin: connectivity_plus
        .binaryTarget(
            name: "connectivity_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/connectivity_plus.xcframework.zip",
            checksum: "9eca1cae33a3e30eac9b957911041fa7fdef9f5b7091ef299514a0e34f849b66"
        )
,
        // Flutter plugin: device_info_plus
        .binaryTarget(
            name: "device_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/device_info_plus.xcframework.zip",
            checksum: "d8e944f346060d775f12d69d27ab947a9dd3a12bfd0848c97842d0660a231208"
        )
,
        // Flutter plugin: flutter_blue_plus_darwin
        .binaryTarget(
            name: "flutter_blue_plus_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/flutter_blue_plus_darwin.xcframework.zip",
            checksum: "22c80b174a0237201ae71d61cb49b53f2ddbe83d0c873dd51bd57be2f77c19c1"
        )
,
        // Flutter plugin: flutter_local_notifications
        .binaryTarget(
            name: "flutter_local_notifications",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/flutter_local_notifications.xcframework.zip",
            checksum: "1e47d7eca12466e2e67ddcdbb6013cdd79a752839d331177e022d5bbef695e7c"
        )
,
        // Flutter plugin: flutter_native_timezone_latest
        .binaryTarget(
            name: "flutter_native_timezone_latest",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/flutter_native_timezone_latest.xcframework.zip",
            checksum: "5ff3ff57a32693bdf91c51db9f316378af159425325f35a24852d809eda6b0da"
        )
,
        // Flutter plugin: flutter_secure_storage
        .binaryTarget(
            name: "flutter_secure_storage",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/flutter_secure_storage.xcframework.zip",
            checksum: "7f0a2e9cc74a7b81749d8d42eaeeef6021f19018e4c17a5f0011f9d86e93a6e8"
        )
,
        // Flutter plugin: flutter_web_auth_2
        .binaryTarget(
            name: "flutter_web_auth_2",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/flutter_web_auth_2.xcframework.zip",
            checksum: "a11c93ff205530c066f0102c8b578cf663339dde14cfc9ac27cf41b8f95b1945"
        )
,
        // Flutter plugin: geolocator_apple
        .binaryTarget(
            name: "geolocator_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/geolocator_apple.xcframework.zip",
            checksum: "d53d040a921697c22088c9eaedc8e4688f4ea0ebe41e840da02057557322925b"
        )
,
        // Flutter plugin: health
        .binaryTarget(
            name: "health",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/health.xcframework.zip",
            checksum: "7c5e1c18abb39e0c48bc4237ea4e898a74e15df0e6f61f2d93a9b96480356392"
        )
,
        // Flutter plugin: image_picker_ios
        .binaryTarget(
            name: "image_picker_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/image_picker_ios.xcframework.zip",
            checksum: "62dc1a8cdbbba4a3c81062a66ba8774b285e5a36d192ee4c5818b8b0cf4f9d15"
        )
,
        // Flutter plugin: mapbox_maps_flutter
        .binaryTarget(
            name: "mapbox_maps_flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/mapbox_maps_flutter.xcframework.zip",
            checksum: "5fb3cb468877bcc2124ef7a19543c2b1aee906933d82900dbf1bd090e2efe7f7"
        )
,
        // Flutter plugin: MapboxCommon
        .binaryTarget(
            name: "MapboxCommon",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/MapboxCommon.xcframework.zip",
            checksum: "5c474edcff6a093018e163366a531aee6041fa654119d29b9885d6fdaadb0898"
        )
,
        // Flutter plugin: MapboxCoreMaps
        .binaryTarget(
            name: "MapboxCoreMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/MapboxCoreMaps.xcframework.zip",
            checksum: "30cf5afa5fbfbc4a1864f973d4cbb90db3f944ac3495050b2640ef33ce740735"
        )
,
        // Flutter plugin: MapboxMaps
        .binaryTarget(
            name: "MapboxMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/MapboxMaps.xcframework.zip",
            checksum: "d4c2ca4b9adc812324aedbf596b40cbc15e965f3cdfe29340768799b35b6ebb4"
        )
,
        // Flutter plugin: NordicDFU
        .binaryTarget(
            name: "NordicDFU",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/NordicDFU.xcframework.zip",
            checksum: "27ae84c9a1cbabbc757c99a212e2690aa0ad2797a93a522834d9f29c43b3cde3"
        )
,
        // Flutter plugin: package_info_plus
        .binaryTarget(
            name: "package_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/package_info_plus.xcframework.zip",
            checksum: "699d23d04ef0ec5ebce62ff8576ae8b32fb4af6bb818c0e65e9d691d1a905111"
        )
,
        // Flutter plugin: path_provider_foundation
        .binaryTarget(
            name: "path_provider_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/path_provider_foundation.xcframework.zip",
            checksum: "9e3bb15a0cdf934dfa5624baa2792f25ea01dcdddaaaf1ae397b7b079c6a56bb"
        )
,
        // Flutter plugin: permission_handler_apple
        .binaryTarget(
            name: "permission_handler_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/permission_handler_apple.xcframework.zip",
            checksum: "d52e7ac44685a8dc9b7088cd6f80ab19254c954822f34c123b61fb2834f226c8"
        )
,
        // Flutter plugin: share_plus
        .binaryTarget(
            name: "share_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/share_plus.xcframework.zip",
            checksum: "4ccedfec6ce4d2970253ce55252338f07b356651ce1bd8b77797b5681b403c36"
        )
,
        // Flutter plugin: shared_preferences_foundation
        .binaryTarget(
            name: "shared_preferences_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/shared_preferences_foundation.xcframework.zip",
            checksum: "01f3ee056fa5a2025d9edaf1321e94c6f1324ae7bca09e69a35065d2365e40bc"
        )
,
        // Flutter plugin: sqflite_darwin
        .binaryTarget(
            name: "sqflite_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/sqflite_darwin.xcframework.zip",
            checksum: "0180c23cefbbaf8ee6a047f72fafb151c47651cfca8ff8bba00892198d1c33fc"
        )
,
        // Flutter plugin: Turf
        .binaryTarget(
            name: "Turf",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/Turf.xcframework.zip",
            checksum: "fb435f1bb96eef4b1511813e87a1d074a2a8996d8d91ab3926965fcea3c8c685"
        )
,
        // Flutter plugin: url_launcher_ios
        .binaryTarget(
            name: "url_launcher_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/url_launcher_ios.xcframework.zip",
            checksum: "a94cca898140747bf46920870688427998147e6499cd67ec1ca41285968a1439"
        )
,
        // Flutter plugin: video_player_avfoundation
        .binaryTarget(
            name: "video_player_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/video_player_avfoundation.xcframework.zip",
            checksum: "18b9135a1cb66fef22ecc994bfc050570ed09f8b7e8c5704dee9ad1cc53304e2"
        )
,
        // Flutter plugin: wakelock_plus
        .binaryTarget(
            name: "wakelock_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/wakelock_plus.xcframework.zip",
            checksum: "259b6d2e8c0ee498cd128b41c1c5ec527a4782650b49f29b061eab2be332da5b"
        )
,
        // Flutter plugin: ZIPFoundation
        .binaryTarget(
            name: "ZIPFoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.375/ZIPFoundation.xcframework.zip",
            checksum: "7c04c868413bcad24fc5e164ccc4bd6997a953d5c9811c135a14652c1f366b96"
        )
    ]
)
