// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI

public class ExecuteupsertFavouriteRoomMutation: GraphQLMutation {
  public static let operationName: String = "ExecuteupsertFavouriteRoom"
  public static let operationDocument: ApolloAPI.OperationDocument = .init(
    definition: .init(
      #"mutation ExecuteupsertFavouriteRoom($userId: String!, $roomId: String!, $isFav: Int!) { executeupsertFavouriteRoom( auth0ID: $userId roomID: $roomId isFavourite: $isFav ) { __typename result } }"#
    ))

  public var userId: String
  public var roomId: String
  public var isFav: Int

  public init(
    userId: String,
    roomId: String,
    isFav: Int
  ) {
    self.userId = userId
    self.roomId = roomId
    self.isFav = isFav
  }

  public var __variables: Variables? { [
    "userId": userId,
    "roomId": roomId,
    "isFav": isFav
  ] }

  public struct Data: MyEscapeAPI.SelectionSet {
    public let __data: DataDict
    public init(_dataDict: DataDict) { __data = _dataDict }

    public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Mutation }
    public static var __selections: [ApolloAPI.Selection] { [
      .field("executeupsertFavouriteRoom", [ExecuteupsertFavouriteRoom].self, arguments: [
        "auth0ID": .variable("userId"),
        "roomID": .variable("roomId"),
        "isFavourite": .variable("isFav")
      ]),
    ] }

    /// Execute Stored-Procedure upsertFavouriteRoom and get results from the database
    public var executeupsertFavouriteRoom: [ExecuteupsertFavouriteRoom] { __data["executeupsertFavouriteRoom"] }

    /// ExecuteupsertFavouriteRoom
    ///
    /// Parent Type: `UpsertFavouriteRoom`
    public struct ExecuteupsertFavouriteRoom: MyEscapeAPI.SelectionSet {
      public let __data: DataDict
      public init(_dataDict: DataDict) { __data = _dataDict }

      public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.UpsertFavouriteRoom }
      public static var __selections: [ApolloAPI.Selection] { [
        .field("__typename", String.self),
        .field("result", String?.self),
      ] }

      /// Contains output of stored-procedure execution
      public var result: String? { __data["result"] }
    }
  }
}
