// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI

public class HomeQuery: GraphQLQuery {
  public static let operationName: String = "HomeQuery"
  public static let operationDocument: ApolloAPI.OperationDocument = .init(
    definition: .init(
      #"query HomeQuery { rooms(first: 10) { __typename items { __typename ID CompanyID RoomName Price MinPlayers MaxPlayers Satisfaction Description rowNumber versionRow Status Difficulty isAdaptableDifficulty Duration MinAge SuccessRate Fouille Manipulation isPregrantFriendly isImpairedFriendly isHandicapFriendly } } themes(first: 5) { __typename items { __typename ID Theme rowNumber versionRow } } }"#
    ))

  public init() {}

  public struct Data: MyEscapeAPI.SelectionSet {
    public let __data: DataDict
    public init(_dataDict: DataDict) { __data = _dataDict }

    public static var __parentType: ApolloAPI.ParentType { MyEscapeAPI.Objects.Query }
    public static var __selections: [ApolloAPI.Selection] { [
      .field("rooms", Rooms.self, arguments: ["first": 10]),
      .field("themes", Themes.self, arguments: ["first": 5]),
    ] }

    /// Get a list of all the room items from the database
    public var rooms: Rooms { __data["rooms"] }
    /// Get a list of all the theme items from the database
    public var themes: Themes { __data["themes"] }

    /// Rooms
    ///
    /// Parent Type: `RoomConnection`
    public struct Rooms: MyEscapeAPI.SelectionSet {
      public let __data: DataDict
      public init(_dataDict: DataDict) { __data = _dataDict }

      public static var __parentType: ApolloAPI.ParentType { MyEscapeAPI.Objects.RoomConnection }
      public static var __selections: [ApolloAPI.Selection] { [
        .field("__typename", String.self),
        .field("items", [Item].self),
      ] }

      /// The list of items that matched the filter
      public var items: [Item] { __data["items"] }

      /// Rooms.Item
      ///
      /// Parent Type: `Room`
      public struct Item: MyEscapeAPI.SelectionSet {
        public let __data: DataDict
        public init(_dataDict: DataDict) { __data = _dataDict }

        public static var __parentType: ApolloAPI.ParentType { MyEscapeAPI.Objects.Room }
        public static var __selections: [ApolloAPI.Selection] { [
          .field("__typename", String.self),
          .field("ID", MyEscapeAPI.UUID.self),
          .field("CompanyID", MyEscapeAPI.UUID?.self),
          .field("RoomName", String?.self),
          .field("Price", String?.self),
          .field("MinPlayers", Int?.self),
          .field("MaxPlayers", Int?.self),
          .field("Satisfaction", MyEscapeAPI.Decimal?.self),
          .field("Description", String?.self),
          .field("rowNumber", MyEscapeAPI.Long.self),
          .field("versionRow", MyEscapeAPI.ByteArray?.self),
          .field("Status", String?.self),
          .field("Difficulty", String?.self),
          .field("isAdaptableDifficulty", Bool?.self),
          .field("Duration", Int?.self),
          .field("MinAge", Int?.self),
          .field("SuccessRate", MyEscapeAPI.Decimal?.self),
          .field("Fouille", MyEscapeAPI.Decimal?.self),
          .field("Manipulation", MyEscapeAPI.Decimal?.self),
          .field("isPregrantFriendly", Bool?.self),
          .field("isImpairedFriendly", Bool?.self),
          .field("isHandicapFriendly", Bool?.self),
        ] }

        public var id: MyEscapeAPI.UUID { __data["ID"] }
        public var companyID: MyEscapeAPI.UUID? { __data["CompanyID"] }
        public var roomName: String? { __data["RoomName"] }
        public var price: String? { __data["Price"] }
        public var minPlayers: Int? { __data["MinPlayers"] }
        public var maxPlayers: Int? { __data["MaxPlayers"] }
        public var satisfaction: MyEscapeAPI.Decimal? { __data["Satisfaction"] }
        public var description: String? { __data["Description"] }
        public var rowNumber: MyEscapeAPI.Long { __data["rowNumber"] }
        public var versionRow: MyEscapeAPI.ByteArray? { __data["versionRow"] }
        public var status: String? { __data["Status"] }
        public var difficulty: String? { __data["Difficulty"] }
        public var isAdaptableDifficulty: Bool? { __data["isAdaptableDifficulty"] }
        public var duration: Int? { __data["Duration"] }
        public var minAge: Int? { __data["MinAge"] }
        public var successRate: MyEscapeAPI.Decimal? { __data["SuccessRate"] }
        public var fouille: MyEscapeAPI.Decimal? { __data["Fouille"] }
        public var manipulation: MyEscapeAPI.Decimal? { __data["Manipulation"] }
        public var isPregrantFriendly: Bool? { __data["isPregrantFriendly"] }
        public var isImpairedFriendly: Bool? { __data["isImpairedFriendly"] }
        public var isHandicapFriendly: Bool? { __data["isHandicapFriendly"] }
      }
    }

    /// Themes
    ///
    /// Parent Type: `ThemeConnection`
    public struct Themes: MyEscapeAPI.SelectionSet {
      public let __data: DataDict
      public init(_dataDict: DataDict) { __data = _dataDict }

      public static var __parentType: ApolloAPI.ParentType { MyEscapeAPI.Objects.ThemeConnection }
      public static var __selections: [ApolloAPI.Selection] { [
        .field("__typename", String.self),
        .field("items", [Item].self),
      ] }

      /// The list of items that matched the filter
      public var items: [Item] { __data["items"] }

      /// Themes.Item
      ///
      /// Parent Type: `Theme`
      public struct Item: MyEscapeAPI.SelectionSet {
        public let __data: DataDict
        public init(_dataDict: DataDict) { __data = _dataDict }

        public static var __parentType: ApolloAPI.ParentType { MyEscapeAPI.Objects.Theme }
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
  }
}
