// @generated
// This file was automatically generated and should not be edited.

import ApolloAPI

/// Order by input for companyMedia GraphQL type
public struct CompanyMediaOrderByInput: InputObject {
  public private(set) var __data: InputDict

  public init(_ data: InputDict) {
    __data = data
  }

  public init(
    companyID: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    uRLmedia: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    displayOrder: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    rowNumber: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    versionRow: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    and: GraphQLNullable<[CompanyMediaOrderByInput?]> = nil,
    or: GraphQLNullable<[CompanyMediaOrderByInput?]> = nil
  ) {
    __data = InputDict([
      "companyID": companyID,
      "URLmedia": uRLmedia,
      "displayOrder": displayOrder,
      "rowNumber": rowNumber,
      "versionRow": versionRow,
      "and": and,
      "or": or
    ])
  }

  /// Order by options for companyID
  public var companyID: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["companyID"] }
    set { __data["companyID"] = newValue }
  }

  /// Order by options for URLmedia
  public var uRLmedia: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["URLmedia"] }
    set { __data["URLmedia"] = newValue }
  }

  /// Order by options for displayOrder
  public var displayOrder: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["displayOrder"] }
    set { __data["displayOrder"] = newValue }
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
  public var and: GraphQLNullable<[CompanyMediaOrderByInput?]> {
    get { __data["and"] }
    set { __data["and"] = newValue }
  }

  /// Conditions to be treated as OR operations
  public var or: GraphQLNullable<[CompanyMediaOrderByInput?]> {
    get { __data["or"] }
    set { __data["or"] = newValue }
  }
}
