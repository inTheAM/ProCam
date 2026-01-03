//
//  VideoOutputDelegate.swift
//  ProCam
//
//  Created by Ahmed Mgua on 28/11/22.
//

import AVFoundation
import UIKit

extension CameraService: AVCaptureVideoDataOutputSampleBufferDelegate {
    /// The current device orientation.
    var deviceOrientation: UIDeviceOrientation {
        var orientation = UIDevice.current.orientation
        if orientation == UIDeviceOrientation.unknown {
            orientation = UIScreen.main.orientation
        }
        return orientation
    }
    
    /// Delegate method to handle capture output.
    func captureOutput(
        _ output: AVCaptureOutput,
        didOutput sampleBuffer: CMSampleBuffer,
        from connection: AVCaptureConnection
    ) {
        // Get the pixel buffer
        guard let pixelBuffer = sampleBuffer.imageBuffer
        else { return }
        
        // Set the video orientation for the current device orientation
        if connection.isVideoOrientationSupported,
           let videoOrientation = videoOrientationFor(deviceOrientation) {
            connection.videoOrientation = videoOrientation
        }

        // Add the frame to the preview stream
        addToPreviewStream?(CIImage(cvPixelBuffer: pixelBuffer))
    }
}
