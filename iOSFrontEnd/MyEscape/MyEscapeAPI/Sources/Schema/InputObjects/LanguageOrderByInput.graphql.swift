// @generated
// This file was automatically generated and should not be edited.

import ApolloAPI

/// Order by input for language GraphQL type
public struct LanguageOrderByInput: InputObject {
  public private(set) var __data: InputDict

  public init(_ data: InputDict) {
    __data = data
  }

  public init(
    id: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    language: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    rowNumber: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    versionRow: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    uRLFLag: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    and: GraphQLNullable<[LanguageOrderByInput?]> = nil,
    or: GraphQLNullable<[LanguageOrderByInput?]> = nil
  ) {
    __data = InputDict([
      "ID": id,
      "language": language,
      "rowNumber": rowNumber,
      "versionRow": versionRow,
      "URLFLag": uRLFLag,
      "and": and,
      "or": or
    ])
  }

  /// Order by options for ID
  public var id: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["ID"] }
    set { __data["ID"] = newValue }
  }

  /// Order by options for language
  public var language: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["language"] }
    set { __data["language"] = newValue }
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

  /// Order by options for URLFLag
  public var uRLFLag: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["URLFLag"] }
    set { __data["URLFLag"] = newValue }
  }

  /// Conditions to be treated as AND operations
  public var and: GraphQLNullable<[LanguageOrderByInput?]> {
    get { __data["and"] }
    set { __data["and"] = newValue }
  }

  /// Conditions to be treated as OR operations
  public var or: GraphQLNullable<[LanguageOrderByInput?]> {
    get { __data["or"] }
    set { __data["or"] = newValue }
  }
}
