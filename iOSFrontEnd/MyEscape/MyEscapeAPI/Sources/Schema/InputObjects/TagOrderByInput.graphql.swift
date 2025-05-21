// @generated
// This file was automatically generated and should not be edited.

import ApolloAPI

/// Order by input for tag GraphQL type
public struct TagOrderByInput: InputObject {
  public private(set) var __data: InputDict

  public init(_ data: InputDict) {
    __data = data
  }

  public init(
    id: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    tag: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    rowNumber: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    versionRow: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    and: GraphQLNullable<[TagOrderByInput?]> = nil,
    or: GraphQLNullable<[TagOrderByInput?]> = nil
  ) {
    __data = InputDict([
      "ID": id,
      "tag": tag,
      "rowNumber": rowNumber,
      "versionRow": versionRow,
      "and": and,
      "or": or
    ])
  }

  /// Order by options for ID
  public var id: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["ID"] }
    set { __data["ID"] = newValue }
  }

  /// Order by options for tag
  public var tag: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["tag"] }
    set { __data["tag"] = newValue }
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

  /// Conditions to be treated as AND operations
  public var and: GraphQLNullable<[TagOrderByInput?]> {
    get { __data["and"] }
    set { __data["and"] = newValue }
  }

  /// Conditions to be treated as OR operations
  public var or: GraphQLNullable<[TagOrderByInput?]> {
    get { __data["or"] }
    set { __data["or"] = newValue }
  }
}
