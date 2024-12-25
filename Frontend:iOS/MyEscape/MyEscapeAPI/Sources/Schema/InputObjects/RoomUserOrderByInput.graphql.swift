// @generated
// This file was automatically generated and should not be edited.

import ApolloAPI

/// Order by input for roomUser GraphQL type
public struct RoomUserOrderByInput: InputObject {
  public private(set) var __data: InputDict

  public init(_ data: InputDict) {
    __data = data
  }

  public init(
    id: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    roomID: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    userID: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    isFavourite: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    isPlayed: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    rowNumber: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    versionRow: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    gameResult: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    gameDate: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    gameDuration: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    gameRating: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    gameImage: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    friends: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    user: GraphQLNullable<UserOrderByInput> = nil,
    room: GraphQLNullable<RoomOrderByInput> = nil,
    and: GraphQLNullable<[RoomUserOrderByInput?]> = nil,
    or: GraphQLNullable<[RoomUserOrderByInput?]> = nil
  ) {
    __data = InputDict([
      "ID": id,
      "roomID": roomID,
      "userID": userID,
      "isFavourite": isFavourite,
      "isPlayed": isPlayed,
      "rowNumber": rowNumber,
      "versionRow": versionRow,
      "gameResult": gameResult,
      "gameDate": gameDate,
      "gameDuration": gameDuration,
      "gameRating": gameRating,
      "gameImage": gameImage,
      "friends": friends,
      "user": user,
      "room": room,
      "and": and,
      "or": or
    ])
  }

  /// Order by options for ID
  public var id: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["ID"] }
    set { __data["ID"] = newValue }
  }

  /// Order by options for roomID
  public var roomID: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["roomID"] }
    set { __data["roomID"] = newValue }
  }

  /// Order by options for userID
  public var userID: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["userID"] }
    set { __data["userID"] = newValue }
  }

  /// Order by options for isFavourite
  public var isFavourite: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["isFavourite"] }
    set { __data["isFavourite"] = newValue }
  }

  /// Order by options for isPlayed
  public var isPlayed: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["isPlayed"] }
    set { __data["isPlayed"] = newValue }
  }

  /// Order by options for rowNumber
  public var rowNumber: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["rowNumber"] }
    set { __data["rowNumber"] = newValue }
  }

  /// Order by options for versionRow
  public var versionRow: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["versionRow"] }
    set { __data["versionRow"] = newValue }
  }

  /// Order by options for gameResult
  public var gameResult: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["gameResult"] }
    set { __data["gameResult"] = newValue }
  }

  /// Order by options for gameDate
  public var gameDate: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["gameDate"] }
    set { __data["gameDate"] = newValue }
  }

  /// Order by options for gameDuration
  public var gameDuration: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["gameDuration"] }
    set { __data["gameDuration"] = newValue }
  }

  /// Order by options for gameRating
  public var gameRating: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["gameRating"] }
    set { __data["gameRating"] = newValue }
  }

  /// Order by options for gameImage
  public var gameImage: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["gameImage"] }
    set { __data["gameImage"] = newValue }
  }

  /// Order by options for friends
  public var friends: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["friends"] }
    set { __data["friends"] = newValue }
  }

  /// Order by options for user
  public var user: GraphQLNullable<UserOrderByInput> {
    get { __data["user"] }
    set { __data["user"] = newValue }
  }

  /// Order by options for room
  public var room: GraphQLNullable<RoomOrderByInput> {
    get { __data["room"] }
    set { __data["room"] = newValue }
  }

  /// Conditions to be treated as AND operations
  public var and: GraphQLNullable<[RoomUserOrderByInput?]> {
    get { __data["and"] }
    set { __data["and"] = newValue }
  }

  /// Conditions to be treated as OR operations
  public var or: GraphQLNullable<[RoomUserOrderByInput?]> {
    get { __data["or"] }
    set { __data["or"] = newValue }
  }
}
