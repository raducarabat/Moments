//
//  Moment.swift
//  GratefulMoments
//
//  Created by Doppler on 23.02.2026.
//

import Foundation
import SwiftData
import UIKit

@Model
class Moment {
    var title: String
    var note: String
    var imageData: Data?
    var thumbnailData: Data?
    var timestamp: Date
    
    init(title: String, note: String, imageData: Data? = nil, timestamp: Date = .now) {
        self.title = title
        self.note = note
        self.imageData = imageData
        self.timestamp = timestamp
        
        self.thumbnailData = imageData
                .flatMap { UIImage(data: $0) }
                .flatMap { $0.preparingThumbnail(of: CGSize(width: 132, height: 132)) }
                .flatMap { $0.jpegData(compressionQuality: 0.8) }
    }
    
    var image: UIImage? {
        imageData.flatMap {
            UIImage(data: $0)
        }
    }
    
    var thumbnail: UIImage? {
        thumbnailData.flatMap {
            UIImage(data: $0)
        }
    }
}

extension Moment {
    static let sample = sampleData[0]
    static let longTextSample = sampleData[1]
    static let imageSample = sampleData[4]


    static let sampleData = [
        Moment(
            title: "🍅🥳",
            note: "Picked my first homegrown tomato!"
        ),
        Moment(
            title: "Passed the test!",
            note: "The chem exam was tough, but I think I did well 🙌 I’m so glad I reached out to Guillermo and Lee for a study session. It really helped!",
            imageData: UIImage(named: "Study")?.pngData()
        ),
        Moment(
            title: "Down time",
            note: "So grateful for a relaxing evening after a busy week.",
            imageData: UIImage(named: "Relax")?.pngData()
        ),
        Moment(
            title: "Family ❤️",
            note: ""
        ),
        Moment(
            title: "Rock on!",
            note: "Went to a great concert with Blair 🎶",
            imageData: UIImage(named: "Concert")?.pngData()
        ),
        Moment(
            title: "Lambda calculus is sooo anoying that I'm just playing Tetris instead!",
            note: "This was such a ridiculous lecture...",
            imageData: UIImage(named: "Study")?.pngData()
        ),
    ]
}
