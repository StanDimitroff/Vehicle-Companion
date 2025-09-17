//
//  VehicleDetailsView.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 17.09.25.
//

import SwiftUI

struct VehicleDetailsView: View {

  private let viewModel: ViewModel

  init(viewModel: ViewModel) {
    self.viewModel = viewModel
  }

  var body: some View {
    if let details = viewModel.vehicleDetails {
      VStack {
        Text(details.nickName)
          .font(.headline)
        Text(details.make)
          .font(.subheadline)
        Text(details.model)
          .font(.subheadline)
        Text(details.year)
          .font(.subheadline)
        Text(details.fuelType)
          .font(.subheadline)
      }
    }
  }
}

//#Preview {
//    VehicleDetailsView()
//}
