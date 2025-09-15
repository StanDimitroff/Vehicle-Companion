//
//  AddEditVehicleView.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 15.09.25.
//

import SwiftUI

struct AddEditVehicleView: View {

  @Bindable private var viewModel: AddEditVehicleView.ViewModel

  init(viewModel: AddEditVehicleView.ViewModel) {
    self.viewModel = viewModel
  }

  var body: some View {
    Form {
      TextField("Nickname", text: $viewModel.nickName)
      TextField("Make", text: $viewModel.make)
      TextField("Model", text: $viewModel.model)
      TextField("Year", text: $viewModel.year)
        .keyboardType(.numberPad)
      TextField("VIN", text: $viewModel.vin)
      TextField("Fuel Type", text: $viewModel.fuelType)
    }
    .toolbar {
      Button("Save") {
        
      }
    }
  }
}

//#Preview {
//  AddEditVehicleView()
//}
