//
//  Item.swift
//  WeatherApp
//
//  Created by Gerald on 23/6/26.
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
