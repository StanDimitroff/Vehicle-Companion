//
//  GarageTabView.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 18.09.25.
//

import SwiftUI

struct GarageTabView: View {

  @Environment(\.modelContext) private var context

  @State private var showAddVehicleSheet = false
  @State private var showEditVehicleSheet = false

  var body: some View {
    NavigationStack {
      ZStack {
        let viewModel = VehiclesListView.ViewModel(context: context)
        VehiclesListView(viewModel: viewModel)
          .navigationTitle("Garage")
          .navigationBarTitleDisplayMode(.inline)
          .toolbarBackground(.visible, for: .navigationBar)
          .sheet(isPresented: $showAddVehicleSheet) {
            AddEditVehicleView(
              viewModel: .init(context: context, vehicleDidSave: {
                showAddVehicleSheet.toggle()
                viewModel.loadVehicles()
              })
            )
          }
          .toolbar {
            Button(action: { showAddVehicleSheet.toggle() }) {
              Image(systemName: "plus")
            }
          }
      }
      .navigationDestination(for: Vehicle.self) { vehicle in
        VehicleDetailsView(viewModel: .init(vehicle: vehicle))
          .sheet(isPresented: $showEditVehicleSheet) {
            AddEditVehicleView(
              viewModel: .init(context: context, vehicle: vehicle, vehicleDidSave: {
                showEditVehicleSheet.toggle()
              })
            )
          }
          .toolbar {
            Button(action: { showEditVehicleSheet.toggle() }) {
              Image(systemName: "square.and.pencil")
            }
          }
      }
    }
  }
}
