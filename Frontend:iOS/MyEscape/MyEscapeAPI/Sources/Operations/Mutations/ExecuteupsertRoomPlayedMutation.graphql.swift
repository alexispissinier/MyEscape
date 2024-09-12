// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI

public class ExecuteupsertRoomPlayedMutation: GraphQLMutation {
  public static let operationName: String = "ExecuteupsertRoomPlayed"
  public static let operationDocument: ApolloAPI.OperationDocument = .init(
    definition: .init(
      #"mutation ExecuteupsertRoomPlayed($userId: String!, $roomId: String!, $gameDateStr: String!, $gameDurationInt: Int, $gameResultStr: String, $isPlayedInt: Int, $gameRatingInt: Int, $gameImageStr: String, $friendsStr: String) { executeupsertRoomPlayed( auth0ID: $userId roomID: $roomId gameDate: $gameDateStr gameDuration: $gameDurationInt gameResult: $gameResultStr isPlayed: $isPlayedInt gameRating: $gameRatingInt gameImage: $gameImageStr friends: $friendsStr ) { __typename result } }"#
    ))

  public var userId: String
  public var roomId: String
  public var gameDateStr: String
  public var gameDurationInt: GraphQLNullable<Int>
  public var gameResultStr: GraphQLNullable<String>
  public var isPlayedInt: GraphQLNullable<Int>
  public var gameRatingInt: GraphQLNullable<Int>
  public var gameImageStr: GraphQLNullable<String>
  public var friendsStr: GraphQLNullable<String>

  public init(
    userId: String,
    roomId: String,
    gameDateStr: String,
    gameDurationInt: GraphQLNullable<Int>,
    gameResultStr: GraphQLNullable<String>,
    isPlayedInt: GraphQLNullable<Int>,
    gameRatingInt: GraphQLNullable<Int>,
    gameImageStr: GraphQLNullable<String>,
    friendsStr: GraphQLNullable<String>
  ) {
    self.userId = userId
    self.roomId = roomId
    self.gameDateStr = gameDateStr
    self.gameDurationInt = gameDurationInt
    self.gameResultStr = gameResultStr
    self.isPlayedInt = isPlayedInt
    self.gameRatingInt = gameRatingInt
    self.gameImageStr = gameImageStr
    self.friendsStr = friendsStr
  }

  public var __variables: Variables? { [
    "userId": userId,
    "roomId": roomId,
    "gameDateStr": gameDateStr,
    "gameDurationInt": gameDurationInt,
    "gameResultStr": gameResultStr,
    "isPlayedInt": isPlayedInt,
    "gameRatingInt": gameRatingInt,
    "gameImageStr": gameImageStr,
    "friendsStr": friendsStr
  ] }

  public struct Data: MyEscapeAPI.SelectionSet {
    public let __data: DataDict
    public init(_dataDict: DataDict) { __data = _dataDict }

    public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Mutation }
    public static var __selections: [ApolloAPI.Selection] { [
      .field("executeupsertRoomPlayed", [ExecuteupsertRoomPlayed].self, arguments: [
        "auth0ID": .variable("userId"),
        "roomID": .variable("roomId"),
        "gameDate": .variable("gameDateStr"),
        "gameDuration": .variable("gameDurationInt"),
        "gameResult": .variable("gameResultStr"),
        "isPlayed": .variable("isPlayedInt"),
        "gameRating": .variable("gameRatingInt"),
        "gameImage": .variable("gameImageStr"),
        "friends": .variable("friendsStr")
      ]),
    ] }

    /// Execute Stored-Procedure upsertRoomPlayed and get results from the database
    public var executeupsertRoomPlayed: [ExecuteupsertRoomPlayed] { __data["executeupsertRoomPlayed"] }

    /// ExecuteupsertRoomPlayed
    ///
    /// Parent Type: `UpsertRoomPlayed`
    public struct ExecuteupsertRoomPlayed: MyEscapeAPI.SelectionSet {
      public let __data: DataDict
      public init(_dataDict: DataDict) { __data = _dataDict }

      public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.UpsertRoomPlayed }
      public static var __selections: [ApolloAPI.Selection] { [
        .field("__typename", String.self),
        .field("result", String?.self),
      ] }

      /// Contains output of stored-procedure execution
      public var result: String? { __data["result"] }
    }
  }
}
