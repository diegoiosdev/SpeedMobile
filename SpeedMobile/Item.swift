//
//  Item.swift
//  SpeedMobile
//
//  Created by Diego Fernando on 17/08/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
