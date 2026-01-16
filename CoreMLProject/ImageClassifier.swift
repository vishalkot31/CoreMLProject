//
//  ImageClassifier.swift
//  CoreMLProject
//
//  Created by Vishal Kothari on 16/01/26.
//

import Foundation
import UIKit
import Vision


class ImageClassifier{
    
    func  ImageClassify(image:UIImage,completion:@escaping (String)->Void){
        guard let model = try? VNCoreMLModel(for: MobileNet().model) else {
            completion("model erro")
            return
        }
        
        let request = VNCoreMLRequest(model: model){request,_ in
            if let results = request.results as? [VNClassificationObservation],
               let first = results.first {
                let text = "\(first.identifier) (\(Int(first.confidence * 100))%)"
            }
        }
    }
}

