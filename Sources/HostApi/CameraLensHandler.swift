import AVFoundation

/// Names the back camera the meal camera opens and where its lenses sit on its zoom scale.
///
/// The camera plugin lists the ultra-wide, wide and telephoto lenses as separate cameras and
/// says nothing about how far apart they are. The multi-lens virtual camera spans all of them:
/// it is opened like any other camera (the plugin opens a camera by its unique ID), its zoom
/// factor runs across every lens, and it switches lens itself as the zoom crosses a
/// switch-over factor, so the preview never restarts.
final class CameraLensHandler: CameraLensHostApi {
    /// Most lenses first; the first one this device has is the one that spans them all.
    private static let backCameraTypes: [AVCaptureDevice.DeviceType] = [
        .builtInTripleCamera,
        .builtInDualWideCamera,
        .builtInDualCamera,
        .builtInWideAngleCamera,
    ]

    func backCameraLensLayout() throws -> CameraLensLayout? {
        for type in Self.backCameraTypes {
            if let device = AVCaptureDevice.default(type, for: .video, position: .back) {
                return Self.layout(of: device)
            }
        }
        return nil
    }

    private static func layout(of device: AVCaptureDevice) -> CameraLensLayout {
        let switchOvers = device.virtualDeviceSwitchOverVideoZoomFactors.map { $0.doubleValue }
        // The wide lens is what people call 1x. When the widest lens is an ultra-wide, the wide
        // lens takes over at the first switch-over factor, so that factor is what reads 1x.
        let widestIsUltraWide = device.constituentDevices.first?.deviceType == .builtInUltraWideCamera
        let multiplier = widestIsUltraWide && !switchOvers.isEmpty ? 1 / switchOvers[0] : 1
        return CameraLensLayout(
            cameraName: device.uniqueID,
            lensZoomFactors: [1] + switchOvers,
            displayZoomFactorMultiplier: multiplier
        )
    }
}
