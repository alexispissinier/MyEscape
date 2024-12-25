// @generated
// This file was automatically generated and should not be edited.

import ApolloAPI

/// Order by input for user GraphQL type
public struct UserOrderByInput: InputObject {
  public private(set) var __data: InputDict

  public init(_ data: InputDict) {
    __data = data
  }

  public init(
    id: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    auth0ID: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    rowNumber: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    versionRow: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    roomUser: GraphQLNullable<RoomUserOrderByInput> = nil,
    and: GraphQLNullable<[UserOrderByInput?]> = nil,
    or: GraphQLNullable<[UserOrderByInput?]> = nil
  ) {
    __data = InputDict([
      "ID": id,
      "auth0ID": auth0ID,
      "rowNumber": rowNumber,
      "versionRow": versionRow,
      "roomUser": roomUser,
      "and": and,
      "or": or
    ])
  }

  /// Order by options for ID
  public var id: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["ID"] }
    set { __data["ID"] = newValue }
  }

  /// Order by options for auth0ID
  public var auth0ID: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["auth0ID"] }
    set { __data["auth0ID"] = newValue }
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

  /// Order by options for roomUser
  public var roomUser: GraphQLNullable<RoomUserOrderByInput> {
    get { __data["roomUser"] }
    set { __data["roomUser"] = newValue }
  }

  /// Conditions to be treated as AND operations
  public var and: GraphQLNullable<[UserOrderByInput?]> {
    get { __data["and"] }
    set { __data["and"] = newValue }
  }

  /// Conditions to be treated as OR operations
  public var or: GraphQLNullable<[UserOrderByInput?]> {
    get { __data["or"] }
    set { __data["or"] = newValue }
  }
}
