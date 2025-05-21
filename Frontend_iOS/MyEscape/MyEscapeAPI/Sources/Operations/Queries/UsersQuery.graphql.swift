// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI

public class UsersQuery: GraphQLQuery {
  public static let operationName: String = "Users"
  public static let operationDocument: ApolloAPI.OperationDocument = .init(
    definition: .init(
      #"query Users($userId: String!, $orderBy: roomUserOrderByInput!) { users(filter: { auth0ID: { eq: $userId } }) { __typename endCursor hasNextPage items { __typename roomUser(filter: { isPlayed: { eq: true } }, orderBy: $orderBy) { __typename items { __typename roomID ID room { __typename ID RoomName company { __typename CompanyName } roomMedia { __typename items { __typename roomID URLmedia displayOrder rowNumber versionRow } } NbOfRating AvgRating Difficulty theme { __typename items { __typename ID Theme rowNumber versionRow } } location { __typename address city } } gameDate gameResult isPlayed gameDuration gameRating gameImage friends } } ID } } }"#
    ))

  public var userId: String
  public var orderBy: RoomUserOrderByInput

  public init(
    userId: String,
    orderBy: RoomUserOrderByInput
  ) {
    self.userId = userId
    self.orderBy = orderBy
  }

  public var __variables: Variables? { [
    "userId": userId,
    "orderBy": orderBy
  ] }

  public struct Data: MyEscapeAPI.SelectionSet {
    public let __data: DataDict
    public init(_dataDict: DataDict) { __data = _dataDict }

    public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Query }
    public static var __selections: [ApolloAPI.Selection] { [
      .field("users", Users.self, arguments: ["filter": ["auth0ID": ["eq": .variable("userId")]]]),
    ] }

    /// Get a list of all the user items from the database
    public var users: Users { __data["users"] }

    /// Users
    ///
    /// Parent Type: `UserConnection`
    public struct Users: MyEscapeAPI.SelectionSet {
      public let __data: DataDict
      public init(_dataDict: DataDict) { __data = _dataDict }

      public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.UserConnection }
      public static var __selections: [ApolloAPI.Selection] { [
        .field("__typename", String.self),
        .field("endCursor", String?.self),
        .field("hasNextPage", Bool.self),
        .field("items", [Item].self),
      ] }

      /// A pagination token to provide to subsequent pages of a query
      public var endCursor: String? { __data["endCursor"] }
      /// Indicates if there are more pages of items to return
      public var hasNextPage: Bool { __data["hasNextPage"] }
      /// The list of items that matched the filter
      public var items: [Item] { __data["items"] }

      /// Users.Item
      ///
      /// Parent Type: `User`
      public struct Item: MyEscapeAPI.SelectionSet {
        public let __data: DataDict
        public init(_dataDict: DataDict) { __data = _dataDict }

        public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.User }
        public static var __selections: [ApolloAPI.Selection] { [
          .field("__typename", String.self),
          .field("roomUser", RoomUser?.self, arguments: [
            "filter": ["isPlayed": ["eq": true]],
            "orderBy": .variable("orderBy")
          ]),
          .field("ID", MyEscapeAPI.UUID.self),
        ] }

        public var roomUser: RoomUser? { __data["roomUser"] }
        public var id: MyEscapeAPI.UUID { __data["ID"] }

        /// Users.Item.RoomUser
        ///
        /// Parent Type: `RoomUserConnection`
        public struct RoomUser: MyEscapeAPI.SelectionSet {
          public let __data: DataDict
          public init(_dataDict: DataDict) { __data = _dataDict }

          public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.RoomUserConnection }
          public static var __selections: [ApolloAPI.Selection] { [
            .field("__typename", String.self),
            .field("items", [Item].self),
          ] }

          /// The list of items that matched the filter
          public var items: [Item] { __data["items"] }

          /// Users.Item.RoomUser.Item
          ///
          /// Parent Type: `RoomUser`
          public struct Item: MyEscapeAPI.SelectionSet {
            public let __data: DataDict
            public init(_dataDict: DataDict) { __data = _dataDict }

            public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.RoomUser }
            public static var __selections: [ApolloAPI.Selection] { [
              .field("__typename", String.self),
              .field("roomID", MyEscapeAPI.UUID.self),
              .field("ID", MyEscapeAPI.UUID.self),
              .field("room", Room.self),
              .field("gameDate", MyEscapeAPI.DateTime?.self),
              .field("gameResult", String?.self),
              .field("isPlayed", Bool?.self),
              .field("gameDuration", Int?.self),
              .field("gameRating", Int?.self),
              .field("gameImage", String?.self),
              .field("friends", String?.self),
            ] }

            public var roomID: MyEscapeAPI.UUID { __data["roomID"] }
            public var id: MyEscapeAPI.UUID { __data["ID"] }
            public var room: Room { __data["room"] }
            public var gameDate: MyEscapeAPI.DateTime? { __data["gameDate"] }
            public var gameResult: String? { __data["gameResult"] }
            public var isPlayed: Bool? { __data["isPlayed"] }
            public var gameDuration: Int? { __data["gameDuration"] }
            public var gameRating: Int? { __data["gameRating"] }
            public var gameImage: String? { __data["gameImage"] }
            public var friends: String? { __data["friends"] }

            /// Users.Item.RoomUser.Item.Room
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
                .field("roomMedia", RoomMedia?.self),
                .field("NbOfRating", Int?.self),
                .field("AvgRating", Int?.self),
                .field("Difficulty", String?.self),
                .field("theme", Theme?.self),
                .field("location", Location?.self),
              ] }

              public var id: MyEscapeAPI.UUID { __data["ID"] }
              public var roomName: String? { __data["RoomName"] }
              public var company: Company? { __data["company"] }
              public var roomMedia: RoomMedia? { __data["roomMedia"] }
              public var nbOfRating: Int? { __data["NbOfRating"] }
              public var avgRating: Int? { __data["AvgRating"] }
              public var difficulty: String? { __data["Difficulty"] }
              public var theme: Theme? { __data["theme"] }
              public var location: Location? { __data["location"] }

              /// Users.Item.RoomUser.Item.Room.Company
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

              /// Users.Item.RoomUser.Item.Room.RoomMedia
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

                /// Users.Item.RoomUser.Item.Room.RoomMedia.Item
                ///
                /// Parent Type: `RoomMedia`
                public struct Item: MyEscapeAPI.SelectionSet {
                  public let __data: DataDict
                  public init(_dataDict: DataDict) { __data = _dataDict }

                  public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.RoomMedia }
                  public static var __selections: [ApolloAPI.Selection] { [
                    .field("__typename", String.self),
                    .field("roomID", MyEscapeAPI.UUID.self),
                    .field("URLmedia", String?.self),
                    .field("displayOrder", Int.self),
                    .field("rowNumber", MyEscapeAPI.Long.self),
                    .field("versionRow", MyEscapeAPI.ByteArray?.self),
                  ] }

                  public var roomID: MyEscapeAPI.UUID { __data["roomID"] }
                  public var uRLmedia: String? { __data["URLmedia"] }
                  public var displayOrder: Int { __data["displayOrder"] }
                  public var rowNumber: MyEscapeAPI.Long { __data["rowNumber"] }
                  public var versionRow: MyEscapeAPI.ByteArray? { __data["versionRow"] }
                }
              }

              /// Users.Item.RoomUser.Item.Room.Theme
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

                /// Users.Item.RoomUser.Item.Room.Theme.Item
                ///
                /// Parent Type: `Theme`
                public struct Item: MyEscapeAPI.SelectionSet {
                  public let __data: DataDict
                  public init(_dataDict: DataDict) { __data = _dataDict }

                  public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Theme }
                  public static var __selections: [ApolloAPI.Selection] { [
                    .field("__typename", String.self),
                    .field("ID", MyEscapeAPI.UUID.self),
                    .field("Theme", String?.self),
                    .field("rowNumber", MyEscapeAPI.Long.self),
                    .field("versionRow", MyEscapeAPI.ByteArray?.self),
                  ] }

                  public var id: MyEscapeAPI.UUID { __data["ID"] }
                  public var theme: String? { __data["Theme"] }
                  public var rowNumber: MyEscapeAPI.Long { __data["rowNumber"] }
                  public var versionRow: MyEscapeAPI.ByteArray? { __data["versionRow"] }
                }
              }

              /// Users.Item.RoomUser.Item.Room.Location
              ///
              /// Parent Type: `Location`
              public struct Location: MyEscapeAPI.SelectionSet {
                public let __data: DataDict
                public init(_dataDict: DataDict) { __data = _dataDict }

                public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Location }
                public static var __selections: [ApolloAPI.Selection] { [
                  .field("__typename", String.self),
                  .field("address", String?.self),
                  .field("city", String?.self),
                ] }

                public var address: String? { __data["address"] }
                public var city: String? { __data["city"] }
              }
            }
          }
        }
      }
    }
  }
}
