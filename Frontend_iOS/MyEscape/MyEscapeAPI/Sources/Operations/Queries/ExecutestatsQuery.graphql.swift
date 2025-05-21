// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI

public class ExecutestatsQuery: GraphQLQuery {
  public static let operationName: String = "Executestats"
  public static let operationDocument: ApolloAPI.OperationDocument = .init(
    definition: .init(
      #"query Executestats($userId: String!) { executestats(auth0ID: $userId) { __typename json_column } }"#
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
      .field("executestats", [Executestat].self, arguments: ["auth0ID": .variable("userId")]),
    ] }

    /// Execute Stored-Procedure stats and get results from the database
    public var executestats: [Executestat] { __data["executestats"] }

    /// Executestat
    ///
    /// Parent Type: `Stats`
    public struct Executestat: MyEscapeAPI.SelectionSet {
      public let __data: DataDict
      public init(_dataDict: DataDict) { __data = _dataDict }

      public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Stats }
      public static var __selections: [ApolloAPI.Selection] { [
        .field("__typename", String.self),
        .field("json_column", String?.self),
      ] }

      public var json_column: String? { __data["json_column"] }
    }
  }
}
