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
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/App.xcframework.zip",
            checksum: "2a183c5226708355ad660f2188e403355fba863b63d5d15a07a3a491bc904767"
        ),

        // Flutter engine runtime
        .binaryTarget(
            name: "Flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/Flutter.xcframework.zip",
            checksum: "7f9587d5a86e4c2e0243c02700f4500402d4f8c919d8ca5f3afe1ad31811e888"
        )
,
        // Flutter plugin: camera_avfoundation
        .binaryTarget(
            name: "camera_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/camera_avfoundation.xcframework.zip",
            checksum: "8a19c13d4db1a896c2260838a16a2e8ce3a21fc9256f66fbc20487dfb828a46e"
        )
,
        // Flutter plugin: connectivity_plus
        .binaryTarget(
            name: "connectivity_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/connectivity_plus.xcframework.zip",
            checksum: "66fa594f44105e8175089c2d12c9ff1fcad989670aca5ccc2e80f2305dde8085"
        )
,
        // Flutter plugin: device_info_plus
        .binaryTarget(
            name: "device_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/device_info_plus.xcframework.zip",
            checksum: "cc8e0d359e7e3cbedf361c5e8dcd5328513f55c0013e5fd4082ca740c84248cb"
        )
,
        // Flutter plugin: flutter_blue_plus_darwin
        .binaryTarget(
            name: "flutter_blue_plus_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/flutter_blue_plus_darwin.xcframework.zip",
            checksum: "61d82ee54ebe5ab451d3bf63340059157410e7c2021005f84ec84dfffc7d8ed6"
        )
,
        // Flutter plugin: flutter_local_notifications
        .binaryTarget(
            name: "flutter_local_notifications",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/flutter_local_notifications.xcframework.zip",
            checksum: "6c4ec2affd466786f2469a849b7611895880259c0c49ce8fb1de91b0d63a4f01"
        )
,
        // Flutter plugin: flutter_native_timezone_latest
        .binaryTarget(
            name: "flutter_native_timezone_latest",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/flutter_native_timezone_latest.xcframework.zip",
            checksum: "c0f0eb56b689e13c22b57a5d5d5f83485a1f575f6eb19d926202b8b78e188bbc"
        )
,
        // Flutter plugin: flutter_secure_storage
        .binaryTarget(
            name: "flutter_secure_storage",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/flutter_secure_storage.xcframework.zip",
            checksum: "ccd4b84d99b35df79f19d03734b7e329390dd2c0d9b08c959e137b0ed8cb2465"
        )
,
        // Flutter plugin: flutter_web_auth_2
        .binaryTarget(
            name: "flutter_web_auth_2",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/flutter_web_auth_2.xcframework.zip",
            checksum: "76f1fd2cd0a0ec5f0cc48fdf065f4638c5772c5be402931f8bdcada11a85e20f"
        )
,
        // Flutter plugin: geolocator_apple
        .binaryTarget(
            name: "geolocator_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/geolocator_apple.xcframework.zip",
            checksum: "9d66cc2de8f46d9bdf4ecaf8edda62869adf7b0486e8d6248a6de33fa8918d3d"
        )
,
        // Flutter plugin: health
        .binaryTarget(
            name: "health",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/health.xcframework.zip",
            checksum: "0f3c43b7de69f1e026ed76cca695ede31e35751e67275340d947a4ac109da78e"
        )
,
        // Flutter plugin: image_picker_ios
        .binaryTarget(
            name: "image_picker_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/image_picker_ios.xcframework.zip",
            checksum: "a0019f3ae33f8d519b41aff70f041efe3e4469ff7946c302842e2332e1de1d54"
        )
,
        // Flutter plugin: mapbox_maps_flutter
        .binaryTarget(
            name: "mapbox_maps_flutter",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/mapbox_maps_flutter.xcframework.zip",
            checksum: "cd2647bb617d8cc4a469171d7db643363e9499dc28906ba0bcd92bac85b7cfb0"
        )
,
        // Flutter plugin: MapboxCommon
        .binaryTarget(
            name: "MapboxCommon",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/MapboxCommon.xcframework.zip",
            checksum: "d59a7e41ef8ff3428ab90d9b8a4ac4e5abf04420f05436c45727e705686a50b6"
        )
,
        // Flutter plugin: MapboxCoreMaps
        .binaryTarget(
            name: "MapboxCoreMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/MapboxCoreMaps.xcframework.zip",
            checksum: "4c425b5c106dafc65e31f8375339321db5ba371264e188d91aaecbc5e4b349ff"
        )
,
        // Flutter plugin: MapboxMaps
        .binaryTarget(
            name: "MapboxMaps",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/MapboxMaps.xcframework.zip",
            checksum: "602bfaac1ddaa79cebc1b931f25130a6376ab64739519d3fdbe827b438935851"
        )
,
        // Flutter plugin: NordicDFU
        .binaryTarget(
            name: "NordicDFU",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/NordicDFU.xcframework.zip",
            checksum: "bc7acfd4bc2cc387d38a781ae414ad988057d0f365637cbc6b6894a033082093"
        )
,
        // Flutter plugin: package_info_plus
        .binaryTarget(
            name: "package_info_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/package_info_plus.xcframework.zip",
            checksum: "a71b6d24e7632bbeaf4071d658277718a904912b32bff6130f34af1259beb0ff"
        )
,
        // Flutter plugin: path_provider_foundation
        .binaryTarget(
            name: "path_provider_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/path_provider_foundation.xcframework.zip",
            checksum: "98594700693856535dec9c469f35aba5ba3af9ee03957eb0cc56ebf405a1b444"
        )
,
        // Flutter plugin: permission_handler_apple
        .binaryTarget(
            name: "permission_handler_apple",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/permission_handler_apple.xcframework.zip",
            checksum: "653101e8b1eeb2982b624070c5a013a4560b73b19b99cceecbc463f9c4f8ae5e"
        )
,
        // Flutter plugin: share_plus
        .binaryTarget(
            name: "share_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/share_plus.xcframework.zip",
            checksum: "8fa9dfbe8a85cbe5ac6e948deb326e8708850367f4c1c8c7066ef0a15d3d8279"
        )
,
        // Flutter plugin: shared_preferences_foundation
        .binaryTarget(
            name: "shared_preferences_foundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/shared_preferences_foundation.xcframework.zip",
            checksum: "c291ccc2e7536976206d645f61fb4c09361282ef63248446a704d959e7533b30"
        )
,
        // Flutter plugin: sqflite_darwin
        .binaryTarget(
            name: "sqflite_darwin",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/sqflite_darwin.xcframework.zip",
            checksum: "626053db853087ef4e27c766f9f7dadb58a41620cb8b0708f5aac7964fb76eaa"
        )
,
        // Flutter plugin: Turf
        .binaryTarget(
            name: "Turf",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/Turf.xcframework.zip",
            checksum: "248abcbfbeb27e99fc2cdd1dbe4a29549b94bf22b81626d151f7b7ada9416772"
        )
,
        // Flutter plugin: url_launcher_ios
        .binaryTarget(
            name: "url_launcher_ios",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/url_launcher_ios.xcframework.zip",
            checksum: "e2b8a03f58d9a595fe7fea2ef2d0a1d38b477b03f7daf07a884a24f640238aad"
        )
,
        // Flutter plugin: video_player_avfoundation
        .binaryTarget(
            name: "video_player_avfoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/video_player_avfoundation.xcframework.zip",
            checksum: "c9b30447e98fad080a4f040a62a0a81cf636ecaa6e00e7bbb0d22f11296cfe80"
        )
,
        // Flutter plugin: wakelock_plus
        .binaryTarget(
            name: "wakelock_plus",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/wakelock_plus.xcframework.zip",
            checksum: "11b6af6716c0a14399010498535b7d2bfbcf688cdfac3fc9a0f93dc413a29a08"
        )
,
        // Flutter plugin: ZIPFoundation
        .binaryTarget(
            name: "ZIPFoundation",
            url: "https://github.com/Rolla-Health-Fitness/rolla-sdk-release-test-ios/releases/download/0.2.2-test.384/ZIPFoundation.xcframework.zip",
            checksum: "4b9e52b19af42cd55afef4b8a18212248e1cd769f9473688e08581088ef9fe77"
        )
    ]
)
