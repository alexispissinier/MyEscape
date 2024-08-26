// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI

public class RoomUsersQuery: GraphQLQuery {
  public static let operationName: String = "RoomUsers"
  public static let operationDocument: ApolloAPI.OperationDocument = .init(
    definition: .init(
      #"query RoomUsers($userId: String!) { roomUsers( filter: { isFavourite: { eq: true }, user: { auth0ID: { eq: $userId } } } ) { __typename items { __typename ID roomID isFavourite isPlayed room { __typename ID RoomName company { __typename CompanyName } location { __typename address latitude longitude GPS } roomMedia(filter: { displayOrder: { eq: 1 } }) { __typename items { __typename URLmedia displayOrder } } NbOfRating AvgRating Difficulty theme { __typename items { __typename Theme } } } } } }"#
    ))

  public var userId: String

  public init(userId: String) {
    self.userId = userId
  }

  public var __variables: Variables? { ["userId": userId] }

  public struct Data: MyEscapeAPI.SelectionSet {
    public let __data: DataDict
    public init(_dataDict: DataDict) { __data = _dataDict }

    public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Query }
    public static var __selections: [ApolloAPI.Selection] { [
      .field("roomUsers", RoomUsers.self, arguments: ["filter": [
        "isFavourite": ["eq": true],
        "user": ["auth0ID": ["eq": .variable("userId")]]
      ]]),
    ] }

    /// Get a list of all the roomUser items from the database
    public var roomUsers: RoomUsers { __data["roomUsers"] }

    /// RoomUsers
    ///
    /// Parent Type: `RoomUserConnection`
    public struct RoomUsers: MyEscapeAPI.SelectionSet {
      public let __data: DataDict
      public init(_dataDict: DataDict) { __data = _dataDict }

      public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.RoomUserConnection }
      public static var __selections: [ApolloAPI.Selection] { [
        .field("__typename", String.self),
        .field("items", [Item].self),
      ] }

      /// The list of items that matched the filter
      public var items: [Item] { __data["items"] }

      /// RoomUsers.Item
      ///
      /// Parent Type: `RoomUser`
      public struct Item: MyEscapeAPI.SelectionSet {
        public let __data: DataDict
        public init(_dataDict: DataDict) { __data = _dataDict }

        public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.RoomUser }
        public static var __selections: [ApolloAPI.Selection] { [
          .field("__typename", String.self),
          .field("ID", MyEscapeAPI.UUID.self),
          .field("roomID", MyEscapeAPI.UUID.self),
          .field("isFavourite", Bool?.self),
          .field("isPlayed", Bool?.self),
          .field("room", Room.self),
        ] }

        public var id: MyEscapeAPI.UUID { __data["ID"] }
        public var roomID: MyEscapeAPI.UUID { __data["roomID"] }
        public var isFavourite: Bool? { __data["isFavourite"] }
        public var isPlayed: Bool? { __data["isPlayed"] }
        public var room: Room { __data["room"] }

        /// RoomUsers.Item.Room
        ///
        /// Parent Type: `Room`
        public struct Room: MyEscapeAPI.SelectionSet {
          public let __data: DataDict
          public init(_dataDict: DataDict) { __data = _dataDict }

          public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Room }
          public static var __selections: [ApolloAPI.Selection] { [
            .field("__typename", String.self),
            .field("ID", MyEscapeAPI.UUID.self),
            .field("RoomName", String?.self),
            .field("company", Company?.self),
            .field("location", Location?.self),
            .field("roomMedia", RoomMedia?.self, arguments: ["filter": ["displayOrder": ["eq": 1]]]),
            .field("NbOfRating", Int?.self),
            .field("AvgRating", Int?.self),
            .field("Difficulty", String?.self),
            .field("theme", Theme?.self),
          ] }

          public var id: MyEscapeAPI.UUID { __data["ID"] }
          public var roomName: String? { __data["RoomName"] }
          public var company: Company? { __data["company"] }
          public var location: Location? { __data["location"] }
          public var roomMedia: RoomMedia? { __data["roomMedia"] }
          public var nbOfRating: Int? { __data["NbOfRating"] }
          public var avgRating: Int? { __data["AvgRating"] }
          public var difficulty: String? { __data["Difficulty"] }
          public var theme: Theme? { __data["theme"] }

          /// RoomUsers.Item.Room.Company
          ///
          /// Parent Type: `Company`
          public struct Company: MyEscapeAPI.SelectionSet {
            public let __data: DataDict
            public init(_dataDict: DataDict) { __data = _dataDict }

            public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Company }
            public static var __selections: [ApolloAPI.Selection] { [
              .field("__typename", String.self),
              .field("CompanyName", String?.self),
            ] }

            public var companyName: String? { __data["CompanyName"] }
          }

          /// RoomUsers.Item.Room.Location
          ///
          /// Parent Type: `Location`
          public struct Location: MyEscapeAPI.SelectionSet {
            public let __data: DataDict
            public init(_dataDict: DataDict) { __data = _dataDict }

            public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Location }
            public static var __selections: [ApolloAPI.Selection] { [
              .field("__typename", String.self),
              .field("address", String?.self),
              .field("latitude", String?.self),
              .field("longitude", String?.self),
              .field("GPS", String?.self),
            ] }

            public var address: String? { __data["address"] }
            public var latitude: String? { __data["latitude"] }
            public var longitude: String? { __data["longitude"] }
            public var gps: String? { __data["GPS"] }
          }

          /// RoomUsers.Item.Room.RoomMedia
          ///
          /// Parent Type: `RoomMediaConnection`
          public struct RoomMedia: MyEscapeAPI.SelectionSet {
            public let __data: DataDict
            public init(_dataDict: DataDict) { __data = _dataDict }

            public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.RoomMediaConnection }
            public static var __selections: [ApolloAPI.Selection] { [
              .field("__typename", String.self),
              .field("items", [Item].self),
            ] }

            /// The list of items that matched the filter
            public var items: [Item] { __data["items"] }

            /// RoomUsers.Item.Room.RoomMedia.Item
            ///
            /// Parent Type: `RoomMedia`
            public struct Item: MyEscapeAPI.SelectionSet {
              public let __data: DataDict
              public init(_dataDict: DataDict) { __data = _dataDict }

              public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.RoomMedia }
              public static var __selections: [ApolloAPI.Selection] { [
                .field("__typename", String.self),
                .field("URLmedia", String?.self),
                .field("displayOrder", Int.self),
              ] }

              public var uRLmedia: String? { __data["URLmedia"] }
              public var displayOrder: Int { __data["displayOrder"] }
            }
          }

          /// RoomUsers.Item.Room.Theme
          ///
          /// Parent Type: `ThemeConnection`
          public struct Theme: MyEscapeAPI.SelectionSet {
            public let __data: DataDict
            public init(_dataDict: DataDict) { __data = _dataDict }

            public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.ThemeConnection }
            public static var __selections: [ApolloAPI.Selection] { [
              .field("__typename", String.self),
              .field("items", [Item].self),
            ] }

            /// The list of items that matched the filter
            public var items: [Item] { __data["items"] }

            /// RoomUsers.Item.Room.Theme.Item
            ///
            /// Parent Type: `Theme`
            public struct Item: MyEscapeAPI.SelectionSet {
              public let __data: DataDict
              public init(_dataDict: DataDict) { __data = _dataDict }

              public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Theme }
              public static var __selections: [ApolloAPI.Selection] { [
                .field("__typename", String.self),
                .field("Theme", String?.self),
              ] }

              public var theme: String? { __data["Theme"] }
            }
          }
        }
      }
    }
  }
}
