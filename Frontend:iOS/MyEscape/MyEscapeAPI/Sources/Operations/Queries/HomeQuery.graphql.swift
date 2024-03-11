// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI

public class HomeQuery: GraphQLQuery {
  public static let operationName: String = "HomeQuery"
  public static let operationDocument: ApolloAPI.OperationDocument = .init(
    definition: .init(
      #"query HomeQuery { rooms(first: 10) { __typename items { __typename ID CompanyID RoomName } } themes(first: 5) { __typename items { __typename ID Theme rowNumber versionRow } } }"#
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
        ] }

        public var id: MyEscapeAPI.UUID { __data["ID"] }
        public var companyID: MyEscapeAPI.UUID? { __data["CompanyID"] }
        public var roomName: String? { __data["RoomName"] }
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
