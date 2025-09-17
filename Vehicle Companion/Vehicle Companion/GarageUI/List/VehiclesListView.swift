//
//  VehiclesListView.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 15.09.25.
//

import SwiftUI

struct VehiclesListView: View {

  private let viewModel: VehiclesListView.ViewModel

  @State private var showAddEditVehicleSheet = false

  @Environment(\.modelContext) private var context

  init(viewModel: VehiclesListView.ViewModel) {
    self.viewModel = viewModel
  }

  var body: some View {
    NavigationStack {
      List(viewModel.listVehicles) { vehicle in
        NavigationLink(value: viewModel.vehicle(with: vehicle.id)) {
          VehicleListRow(
            photo: vehicle.photo,
            nickName: vehicle.nickName,
            make: vehicle.make,
            model: vehicle.model,
            year: vehicle.year
          )
        }
      }
      .listStyle(.plain)
      .onAppear(perform: viewModel.loadVehicles)
      .sheet(isPresented: $showAddEditVehicleSheet) {
        AddEditVehicleView(
          viewModel: .init(context: context, vehicle: .init(), vehicleDidSave: {
            showAddEditVehicleSheet.toggle()
            viewModel.loadVehicles()
          })
        )
      }
      .navigationTitle("Garage")
      .navigationBarTitleDisplayMode(.inline)
      .toolbarBackground(.visible, for: .navigationBar)
      .toolbar {
        Button(action: { showAddEditVehicleSheet.toggle() }) {
          Image(systemName: "plus")
        }
      }
      .navigationDestination(for: Vehicle.self) { vehicle in
        VehicleDetailsView(viewModel: .init(vehicle: vehicle))
      }
    }
  }
}

private struct VehicleListRow: View {
  let photo: Image
  let nickName: String
  let make: String
  let model: String
  let year: String

  var body: some View {
    HStack {
      VStack(alignment: .leading) {
        Text(nickName)
            .font(.headline)
        HStack {
          Text(make)
            .font(.subheadline)
          Text(model)
            .font(.subheadline)
        }
        Text(year)
          .font(.subheadline)
      }
    }
  }
}

//#Preview {
//  VehiclesListView()
//}
