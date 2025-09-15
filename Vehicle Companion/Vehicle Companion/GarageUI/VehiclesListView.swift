//
//  VehiclesListView.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 15.09.25.
//

import SwiftUI

struct VehiclesListView: View {

  private let viewModel: VehiclesListView.ViewModel

  init(viewModel: VehiclesListView.ViewModel) {
    self.viewModel = viewModel
  }

  var body: some View {
    List(viewModel.vehicles, id: \.id) { vehicle in
      VehicleListRow(
        photo: vehicle.photo,
        nickName: vehicle.nickName,
        make: vehicle.make,
        model: vehicle.model,
        year: vehicle.year
      )
    }
    .listStyle(.plain)
    .onAppear(perform: viewModel.loadVehicles)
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
        Text(make)
          .font(.headline)
        Text(model)
          .font(.subheadline)
        Text(year)
          .font(.subheadline)
      }
    }
  }
}

//#Preview {
//  VehiclesListView()
//}
