// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI

public class GetThemeQuery: GraphQLQuery {
  public static let operationName: String = "GetThemeQuery"
  public static let operationDocument: ApolloAPI.OperationDocument = .init(
    definition: .init(
      #"query GetThemeQuery { themes { __typename items { __typename ID Theme } } }"#
    ))

  public init() {}

  public struct Data: MyEscapeAPI.SelectionSet {
    public let __data: DataDict
    public init(_dataDict: DataDict) { __data = _dataDict }

    public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Query }
    public static var __selections: [ApolloAPI.Selection] { [
      .field("themes", Themes.self),
    ] }

    /// Get a list of all the theme items from the database
    public var themes: Themes { __data["themes"] }

    /// Themes
    ///
    /// Parent Type: `ThemeConnection`
    public struct Themes: MyEscapeAPI.SelectionSet {
      public let __data: DataDict
      public init(_dataDict: DataDict) { __data = _dataDict }

      public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.ThemeConnection }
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

        public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Theme }
        public static var __selections: [ApolloAPI.Selection] { [
          .field("__typename", String.self),
          .field("ID", MyEscapeAPI.UUID.self),
          .field("Theme", String?.self),
        ] }

        public var id: MyEscapeAPI.UUID { __data["ID"] }
        public var theme: String? { __data["Theme"] }
      }
    }
  }
}
