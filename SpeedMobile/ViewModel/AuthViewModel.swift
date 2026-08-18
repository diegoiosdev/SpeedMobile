//
//  AuthViewModel.swift
//  SpeedMobile
//
//  Created by Diego Fernando on 17/08/26.
//

import Foundation
import Foundation
import Combine

@MainActor
final class AuthViewModel: ObservableObject {
    @Published var isAuthenticated: Bool = false
    @Published var userEmail: String? = nil
    @Published var isLoading: Bool = false
    
    func signInWithGoogle() {
        isLoading = true
        Task {
            try? await Task.sleep(nanoseconds: 800_000_000)
            self.isAuthenticated = true
            self.userEmail = "passenger.user@domain.com"
            self.isLoading = false
        }
    }
    
    func signOut() {
        self.isAuthenticated = false
        self.userEmail = nil
    }
}
