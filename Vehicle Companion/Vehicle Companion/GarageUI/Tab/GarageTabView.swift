//
//  GarageTabView.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 18.09.25.
//

import SwiftUI

struct GarageTabView: View {

  @Environment(\.modelContext) private var context

  @State private var showAddEditVehicleSheet = false

  var body: some View {
    NavigationStack {
      let viewModel = VehiclesListView.ViewModel(context: context)
      VehiclesListView(viewModel: viewModel)
        .navigationTitle("Garage")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.visible, for: .navigationBar)
        .sheet(isPresented: $showAddEditVehicleSheet) {
          AddEditVehicleView(
            viewModel: .init(context: context, vehicle: .init(), vehicleDidSave: {
              showAddEditVehicleSheet.toggle()
              viewModel.loadVehicles()
            })
          )
        }
        .toolbar {
          Button(action: { showAddEditVehicleSheet.toggle() }) {
            Image(systemName: "plus")
          }
        }
        .navigationDestination(for: Vehicle.self) { vehicle in
          VehicleDetailsView(viewModel: .init(vehicle: vehicle))
            .toolbar {
              Button(action: { showAddEditVehicleSheet.toggle() }) {
                Image(systemName: "square.and.pencil")
              }
            }
        }
    }
  }
}
