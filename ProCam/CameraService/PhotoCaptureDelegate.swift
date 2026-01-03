//
//  PhotoCaptureDelegate.swift
//  ProCam
//
//  Created by Ahmed Mgua on 28/11/22.
//

import AVFoundation

extension CameraService: AVCapturePhotoCaptureDelegate {
    
    /// Delegate method to handle photo capture.
    func photoOutput(_ output: AVCapturePhotoOutput, didFinishProcessingPhoto photo: AVCapturePhoto, error: Error?) {
        if let error = error {
            print("Error capturing photo: \(error.localizedDescription)")
            return
        }
        
        // Send captured photo to the photo stream.
        addToPhotoStream?(photo)
    }
}
