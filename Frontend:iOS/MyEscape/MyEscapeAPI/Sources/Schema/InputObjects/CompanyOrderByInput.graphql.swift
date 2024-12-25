// @generated
// This file was automatically generated and should not be edited.

import ApolloAPI

/// Order by input for company GraphQL type
public struct CompanyOrderByInput: InputObject {
  public private(set) var __data: InputDict

  public init(_ data: InputDict) {
    __data = data
  }

  public init(
    id: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    companyName: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    rowNumber: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    versionRow: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    status: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    description: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    phone: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    websiteURL: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    instagramURL: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    facebookURL: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    tripadvisorURL: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    youtubeURL: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    twitterURL: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    theescapersUrl: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    locationID: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    email: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    location: GraphQLNullable<LocationOrderByInput> = nil,
    room: GraphQLNullable<RoomOrderByInput> = nil,
    companyMedia: GraphQLNullable<CompanyMediaOrderByInput> = nil,
    and: GraphQLNullable<[CompanyOrderByInput?]> = nil,
    or: GraphQLNullable<[CompanyOrderByInput?]> = nil
  ) {
    __data = InputDict([
      "ID": id,
      "CompanyName": companyName,
      "rowNumber": rowNumber,
      "versionRow": versionRow,
      "Status": status,
      "Description": description,
      "Phone": phone,
      "WebsiteURL": websiteURL,
      "InstagramURL": instagramURL,
      "FacebookURL": facebookURL,
      "TripadvisorURL": tripadvisorURL,
      "YoutubeURL": youtubeURL,
      "TwitterURL": twitterURL,
      "theEscapers_URL": theescapersUrl,
      "locationID": locationID,
      "Email": email,
      "location": location,
      "room": room,
      "companyMedia": companyMedia,
      "and": and,
      "or": or
    ])
  }

  /// Order by options for ID
  public var id: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["ID"] }
    set { __data["ID"] = newValue }
  }

  /// Order by options for CompanyName
  public var companyName: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["CompanyName"] }
    set { __data["CompanyName"] = newValue }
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

  /// Order by options for Status
  public var status: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["Status"] }
    set { __data["Status"] = newValue }
  }

  /// Order by options for Description
  public var description: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["Description"] }
    set { __data["Description"] = newValue }
  }

  /// Order by options for Phone
  public var phone: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["Phone"] }
    set { __data["Phone"] = newValue }
  }

  /// Order by options for WebsiteURL
  public var websiteURL: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["WebsiteURL"] }
    set { __data["WebsiteURL"] = newValue }
  }

  /// Order by options for InstagramURL
  public var instagramURL: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["InstagramURL"] }
    set { __data["InstagramURL"] = newValue }
  }

  /// Order by options for FacebookURL
  public var facebookURL: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["FacebookURL"] }
    set { __data["FacebookURL"] = newValue }
  }

  /// Order by options for TripadvisorURL
  public var tripadvisorURL: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["TripadvisorURL"] }
    set { __data["TripadvisorURL"] = newValue }
  }

  /// Order by options for YoutubeURL
  public var youtubeURL: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["YoutubeURL"] }
    set { __data["YoutubeURL"] = newValue }
  }

  /// Order by options for TwitterURL
  public var twitterURL: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["TwitterURL"] }
    set { __data["TwitterURL"] = newValue }
  }

  /// Order by options for theEscapers_URL
  public var theescapersUrl: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["theEscapers_URL"] }
    set { __data["theEscapers_URL"] = newValue }
  }

  /// Order by options for locationID
  public var locationID: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["locationID"] }
    set { __data["locationID"] = newValue }
  }

  /// Order by options for Email
  public var email: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["Email"] }
    set { __data["Email"] = newValue }
  }

  /// Order by options for location
  public var location: GraphQLNullable<LocationOrderByInput> {
    get { __data["location"] }
    set { __data["location"] = newValue }
  }

  /// Order by options for room
  public var room: GraphQLNullable<RoomOrderByInput> {
    get { __data["room"] }
    set { __data["room"] = newValue }
  }

  /// Order by options for companyMedia
  public var companyMedia: GraphQLNullable<CompanyMediaOrderByInput> {
    get { __data["companyMedia"] }
    set { __data["companyMedia"] = newValue }
  }

  /// Conditions to be treated as AND operations
  public var and: GraphQLNullable<[CompanyOrderByInput?]> {
    get { __data["and"] }
    set { __data["and"] = newValue }
  }

  /// Conditions to be treated as OR operations
  public var or: GraphQLNullable<[CompanyOrderByInput?]> {
    get { __data["or"] }
    set { __data["or"] = newValue }
  }
}
