//
//  PlacesListView.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 15.09.25.
//

import SwiftUI

struct PlacesListView: View {

  private let viewModel: ViewModel

  init(viewModel: ViewModel) {
    self.viewModel = viewModel
  }

  var body: some View {
    NavigationStack {
      List(viewModel.listPlaces) { place in
        NavigationLink(value: viewModel.place(with: place.id)) {
          PlaceListRow(
            iconURL: place.iconURL,
            name: place.name,
            categoryName: place.categoryName,
            rating: place.rating
          )
        }
      }
      .navigationDestination(for: Place.self) { place in
        PlaceDetailsView(viewModel: .init(place: place))
      }
      .listStyle(.plain)
      .refreshable {
        await viewModel.loadPlaces()
      }
      .task {
        await viewModel.loadPlaces()
      }
      .navigationTitle("Places")
      .navigationBarTitleDisplayMode(.inline)
      .toolbarBackground(.visible, for: .navigationBar)
    }
  }

  @ViewBuilder
  private func contenView() -> some View {
    switch viewModel.viewState {
    case .initial:
      EmptyView()
    case let .loaded(isEmpty):
      if isEmpty {
        EmptyListView()
      } else {
        List(viewModel.listPlaces, id: \.id) { place in
          NavigationLink(value: viewModel.place(with: place.id)!) {
            PlaceListRow(
              iconURL: place.iconURL,
              name: place.name,
              categoryName: place.categoryName,
              rating: place.rating
            )
          }
        }
        .listStyle(.plain)
        .navigationDestination(for: Place.self) { place in
          PlaceDetailsView(viewModel: .init(place: place))
        }
        .refreshable {
          await viewModel.loadPlaces()
        }
      }
    case .error:
      ErrorView()
    }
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
      AsyncImage(url: iconURL) { image in
        image.resizable()
      } placeholder: {
        ProgressView()
      }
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

