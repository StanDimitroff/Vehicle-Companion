# Vehicle-Companion

### Running on Xcode 16.2.0
### App Target: `VehicleCompanion`
### Test Target: `VehicleCompanionTests`

### Architecture design pattern: `MVVM`
### Networking: `HTTPClient` abstraction with `Alamofire` implementation, `RemotePlace` DTO, representing remote version of a `Place`
### Domain: `Vehicle`, `Place`
### Local storage: `SwiftData`, `LocalPlace` data model representing stored version of `Place`, `Vehicle` data model

### Things to improve:
- Create separate model for representing stored version of `Vehicle`
- Extract navigation logic into separate component utilizing `NavigationPath`
- Extract `RemotePlacesService` and `RemotePlacesServiceTests` into a platform agnostic module
- Extract access to `SwiftData` APIs into a separate components, for ex: `LocalPlacesService`, `LocalVehiclesService` and create tests for storing and retrieving vehicles, places
- Add previews for views
- Add map in `PlaceDetailsView`