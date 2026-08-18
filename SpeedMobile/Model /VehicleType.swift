//
//  VehicleType.swift
//  SpeedMobile
//
//  Created by Diego Fernando on 17/08/26.
//

import Foundation

enum VehicleType: String, CaseIterable, Identifiable {
    case motorcycle = "Moto"
    case car = "Carro"
    case bus = "Ônibus"
    
    var id: String { self.rawValue }
    
    var systemImage: String {
        switch self {
        case .motorcycle: return "bicycle"
        case .car: return "car.fill"
        case .bus: return "bus.fill"
        }
    }
}
