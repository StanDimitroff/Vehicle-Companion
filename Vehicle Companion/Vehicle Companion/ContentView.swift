//
//  ContentView.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 14.09.25.
//

import SwiftUI

struct ContentView: View {

  var body: some View {
    TabView {
      GarageTabView()
        .tabItem {
          Label("Garage", systemImage: "house")
        }

      PlacesTabView()
        .tabItem {
          Label("Places", systemImage: "location")
        }
    }
  }
}
