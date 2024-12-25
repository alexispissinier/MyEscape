// @generated
// This file was automatically generated and should not be edited.

import ApolloAPI

/// Order by input for location GraphQL type
public struct LocationOrderByInput: InputObject {
  public private(set) var __data: InputDict

  public init(_ data: InputDict) {
    __data = data
  }

  public init(
    id: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    address: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    country: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    city: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    rowNumber: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    versionRow: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    gmapsGeocode: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    latitude: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    longitude: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    gps: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    and: GraphQLNullable<[LocationOrderByInput?]> = nil,
    or: GraphQLNullable<[LocationOrderByInput?]> = nil
  ) {
    __data = InputDict([
      "ID": id,
      "address": address,
      "country": country,
      "city": city,
      "rowNumber": rowNumber,
      "versionRow": versionRow,
      "GmapsGeocode": gmapsGeocode,
      "latitude": latitude,
      "longitude": longitude,
      "GPS": gps,
      "and": and,
      "or": or
    ])
  }

  /// Order by options for ID
  public var id: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["ID"] }
    set { __data["ID"] = newValue }
  }

  /// Order by options for address
  public var address: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["address"] }
    set { __data["address"] = newValue }
  }

  /// Order by options for country
  public var country: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["country"] }
    set { __data["country"] = newValue }
  }

  /// Order by options for city
  public var city: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["city"] }
    set { __data["city"] = newValue }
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

  /// Order by options for GmapsGeocode
  public var gmapsGeocode: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["GmapsGeocode"] }
    set { __data["GmapsGeocode"] = newValue }
  }

  /// Order by options for latitude
  public var latitude: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["latitude"] }
    set { __data["latitude"] = newValue }
  }

  /// Order by options for longitude
  public var longitude: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["longitude"] }
    set { __data["longitude"] = newValue }
  }

  /// Order by options for GPS
  public var gps: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["GPS"] }
    set { __data["GPS"] = newValue }
  }

  /// Conditions to be treated as AND operations
  public var and: GraphQLNullable<[LocationOrderByInput?]> {
    get { __data["and"] }
    set { __data["and"] = newValue }
  }

  /// Conditions to be treated as OR operations
  public var or: GraphQLNullable<[LocationOrderByInput?]> {
    get { __data["or"] }
    set { __data["or"] = newValue }
  }
}
