// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI

public class ExecutedeleteRoomPlayedMutation: GraphQLMutation {
  public static let operationName: String = "ExecutedeleteRoomPlayed"
  public static let operationDocument: ApolloAPI.OperationDocument = .init(
    definition: .init(
      #"mutation ExecutedeleteRoomPlayed($idRoomUser: String!) { executedeleteRoomPlayed(idRoomUser: $idRoomUser) { __typename result } }"#
    ))

  public var idRoomUser: String

  public init(idRoomUser: String) {
    self.idRoomUser = idRoomUser
  }

  public var __variables: Variables? { ["idRoomUser": idRoomUser] }

  public struct Data: MyEscapeAPI.SelectionSet {
    public let __data: DataDict
    public init(_dataDict: DataDict) { __data = _dataDict }

    public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Mutation }
    public static var __selections: [ApolloAPI.Selection] { [
      .field("executedeleteRoomPlayed", [ExecutedeleteRoomPlayed].self, arguments: ["idRoomUser": .variable("idRoomUser")]),
    ] }

    /// Execute Stored-Procedure deleteRoomPlayed and get results from the database
    public var executedeleteRoomPlayed: [ExecutedeleteRoomPlayed] { __data["executedeleteRoomPlayed"] }

    /// ExecutedeleteRoomPlayed
    ///
    /// Parent Type: `DeleteRoomPlayed`
    public struct ExecutedeleteRoomPlayed: MyEscapeAPI.SelectionSet {
      public let __data: DataDict
      public init(_dataDict: DataDict) { __data = _dataDict }

      public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.DeleteRoomPlayed }
      public static var __selections: [ApolloAPI.Selection] { [
        .field("__typename", String.self),
        .field("result", String?.self),
      ] }

      /// Contains output of stored-procedure execution
      public var result: String? { __data["result"] }
    }
  }
}
