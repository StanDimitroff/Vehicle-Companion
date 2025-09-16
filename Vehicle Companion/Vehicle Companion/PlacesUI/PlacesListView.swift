//
//  PlacesListView.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 15.09.25.
//

import SwiftUI

struct PlacesListView: View {

  private let viewModel: PlacesListView.ViewModel

  init(viewModel: PlacesListView.ViewModel) {
    self.viewModel = viewModel
  }

  var body: some View {
    contenView()
      .task {
        await viewModel.loadPlaces()
      }
      .refreshable {
        await viewModel.loadPlaces()
      }
  }

  @ViewBuilder
  private func contenView() -> some View {
    switch viewModel.viewState {
    case .initial:
      EmptyView()
    case .loading:
      LoadingView()
    case let .loaded(isEmpty):
      if isEmpty {
        EmptyListView()
      } else {
        List(viewModel.places, id: \.id) { place in
          PlaceListRow(
            iconURL: place.iconURL,
            name: place.name,
            categoryName: place.categoryName,
            rating: place.rating
          )
        }
        .listStyle(.plain)
      }
    case .error:
      ErrorView()
    }
  }
}

private struct LoadingView: View {
  var body: some View {
    ProgressView()
      .progressViewStyle(.circular)
      .scaleEffect(2)
  }
}

private struct EmptyListView: View {
  var body: some View {
    VStack {
      Image(systemName: "mappin.and.ellipse")
        .font(.system(size: 64))
        .foregroundStyle(.gray)
        .padding(.bottom, 16)
      Text("No Places Found")
        .font(.title)
        .foregroundStyle(.gray)
    }
  }
}

private struct ErrorView: View {
  var body: some View {
    VStack {
      Image(systemName: "exclamationmark.triangle")
        .font(.system(size: 64))
        .foregroundStyle(.yellow)
        .padding(.bottom, 16)
      Text("An error occurred while loading places.")
        .font(.title)
        .foregroundStyle(.gray)
    }
  }
}

private struct PlaceListRow: View {
  let iconURL: URL
  let name: String
  let categoryName: String
  let rating: String

  var body: some View {
    HStack {
      AsyncImage(url: iconURL)
        .frame(width: 70, height: 70)
        .clipShape(Circle())

      VStack(alignment: .leading) {
        Text(name)
          .font(.headline)
        Text(categoryName)
          .font(.subheadline)
        Text(rating)
          .font(.subheadline)
      }
    }
  }
}

//#Preview {
//  PlacesListView()
//}

