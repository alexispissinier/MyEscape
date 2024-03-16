// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI

public class RoomUsersQuery: GraphQLQuery {
  public static let operationName: String = "RoomUsers"
  public static let operationDocument: ApolloAPI.OperationDocument = .init(
    definition: .init(
      #"query RoomUsers($userId: String!) { roomUsers( filter: { isFavourite: { eq: true }, user: { auth0ID: { eq: $userId } } } ) { __typename items { __typename ID roomID isFavourite isPlayed room { __typename RoomName company { __typename CompanyName } Difficulty theme { __typename items { __typename Theme } } } } } }"#
    ))

  public var userId: String

  public init(userId: String) {
    self.userId = userId
  }

  public var __variables: Variables? { ["userId": userId] }

  public struct Data: MyEscapeAPI.SelectionSet {
    public let __data: DataDict
    public init(_dataDict: DataDict) { __data = _dataDict }

    public static var __parentType: ApolloAPI.ParentType { MyEscapeAPI.Objects.Query }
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

      public static var __parentType: ApolloAPI.ParentType { MyEscapeAPI.Objects.RoomUserConnection }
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

        public static var __parentType: ApolloAPI.ParentType { MyEscapeAPI.Objects.RoomUser }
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

          public static var __parentType: ApolloAPI.ParentType { MyEscapeAPI.Objects.Room }
          public static var __selections: [ApolloAPI.Selection] { [
            .field("__typename", String.self),
            .field("RoomName", String?.self),
            .field("company", Company?.self),
            .field("Difficulty", String?.self),
            .field("theme", Theme.self),
          ] }

          public var roomName: String? { __data["RoomName"] }
          public var company: Company? { __data["company"] }
          public var difficulty: String? { __data["Difficulty"] }
          public var theme: Theme { __data["theme"] }

          /// RoomUsers.Item.Room.Company
          ///
          /// Parent Type: `Company`
          public struct Company: MyEscapeAPI.SelectionSet {
            public let __data: DataDict
            public init(_dataDict: DataDict) { __data = _dataDict }

            public static var __parentType: ApolloAPI.ParentType { MyEscapeAPI.Objects.Company }
            public static var __selections: [ApolloAPI.Selection] { [
              .field("__typename", String.self),
              .field("CompanyName", String?.self),
            ] }

            public var companyName: String? { __data["CompanyName"] }
          }

          /// RoomUsers.Item.Room.Theme
          ///
          /// Parent Type: `ThemeConnection`
          public struct Theme: MyEscapeAPI.SelectionSet {
            public let __data: DataDict
            public init(_dataDict: DataDict) { __data = _dataDict }

            public static var __parentType: ApolloAPI.ParentType { MyEscapeAPI.Objects.ThemeConnection }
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

              public static var __parentType: ApolloAPI.ParentType { MyEscapeAPI.Objects.Theme }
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
