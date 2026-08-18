//
//  LoginView.swift
//  SpeedMobile
//
//  Created by Diego Fernando on 17/08/26.
//

import Foundation
import SwiftUI

struct LoginView: View {
    @ObservedObject var authViewModel: AuthViewModel
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 30) {
                Spacer()
                
                Image(systemName: "shield.checkered")
                    .font(.system(size: 80))
                    .foregroundStyle(.blue)
                
                VStack(spacing: 8) {
                    Text("Login App")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("Monitore a velocidade em tempo real")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                
                Spacer()
                
                Button(action: {
                    authViewModel.signInWithGoogle()
                }) {
                    HStack(spacing: 12) {
                        if authViewModel.isLoading {
                            ProgressView()
                                .tint(.white)
                        } else {
                            Image(systemName: "globe")
                            Text("Entrar com o Google")
                                .fontWeight(.semibold)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                }
                .padding(.horizontal, 24)
                .disabled(authViewModel.isLoading)
                
                Spacer().frame(height: 20)
            }
            .padding()
        }
    }
}
