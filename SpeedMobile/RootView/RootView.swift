//
//  RootView.swift
//  SpeedMobile
//
//  Created by Diego Fernando on 17/08/26.
//

import Foundation
import SwiftUI

struct RootView: View {
    @StateObject private var authViewModel = AuthViewModel()
    
    var body: some View {
        Group {
            if authViewModel.isAuthenticated {
                SpeedMonitorDashboardView(authViewModel: authViewModel)
            } else {
                LoginView(authViewModel: authViewModel)
            }
        }
    }
}
