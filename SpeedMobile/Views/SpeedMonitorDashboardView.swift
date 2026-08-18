//
//  SpeedMonitorDashboardView.swift
//  SpeedMobile
//
//  Created by Diego Fernando on 17/08/26.
//

import SwiftUI

struct SpeedMonitorDashboardView: View {
    @ObservedObject var authViewModel: AuthViewModel
    @StateObject private var monitorViewModel = SpeedMonitorViewModel()
    
    var body: some View {
        NavigationStack {
            ZStack {
                (monitorViewModel.isOverSpeedLimit ? Color.red.opacity(0.15) : Color(.systemGroupedBackground))
                    .ignoresSafeArea()
                
                VStack(spacing: 24) {
                    
                    Picker("Vehicle Type", selection: $monitorViewModel.selectedVehicle) {
                        ForEach(VehicleType.allCases) { vehicle in
                            Label(vehicle.rawValue, systemImage: vehicle.systemImage).tag(vehicle)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal)
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Road Speed Limit (km/h)")
                            .font(.headline)
                            .foregroundStyle(.secondary)
                        
                        TextField("Enter limit", text: $monitorViewModel.speedLimitInput)
                            .keyboardType(.numberPad)
                            .font(.system(size: 32, weight: .bold))
                            .padding()
                            .background(Color(.secondarySystemBackground))
                            .cornerRadius(10)
                    }
                    .padding(.horizontal)
                    
                    VStack(spacing: 12) {
                        Text("Current Speed")
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .foregroundStyle(.secondary)
                        
                        Text("\(Int(monitorViewModel.currentSpeedKmh))")
                            .font(.system(size: 72, weight: .bold, design: .rounded))
                            .foregroundStyle(monitorViewModel.isOverSpeedLimit ? .red : .primary)
                        
                        Text("KM/H")
                            .font(.caption)
                            .fontWeight(.bold)
                            .foregroundStyle(.secondary)
                        
                        if monitorViewModel.isOverSpeedLimit {
                            Label("SPEED LIMIT EXCEEDED!", systemImage: "exclamationmark.triangle.fill")
                                .font(.subheadline)
                                .fontWeight(.bold)
                                .foregroundStyle(.white)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .background(Color.red)
                                .cornerRadius(8)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 30)
                    .background(Color(.systemBackground))
                    .cornerRadius(20)
                    .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
                    .padding(.horizontal)
                    
                    Spacer()
                    
                    Button(action: {
                        monitorViewModel.toggleMonitoringState()
                    }) {
                        Text(monitorViewModel.isMonitoringActive ? "Stop Monitoring" : "Start Monitoring")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(monitorViewModel.isMonitoringActive ? Color.red : Color.green)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                    .padding(.horizontal, 24)
                }
                .padding(.vertical)
            }
            .navigationTitle("Verificar Velocidade")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Sair") {
                        monitorViewModel.stopMonitoring()
                        authViewModel.signOut()
                    }
                }
            }
        }
    }
}
