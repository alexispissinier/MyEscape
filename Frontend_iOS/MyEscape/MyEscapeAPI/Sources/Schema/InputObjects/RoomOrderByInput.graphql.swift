// @generated
// This file was automatically generated and should not be edited.

import ApolloAPI

/// Order by input for room GraphQL type
public struct RoomOrderByInput: InputObject {
  public private(set) var __data: InputDict

  public init(_ data: InputDict) {
    __data = data
  }

  public init(
    id: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    companyID: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    roomName: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    price: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    minPlayers: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    maxPlayers: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    description: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    rowNumber: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    versionRow: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    status: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    difficulty: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    isAdaptableDifficulty: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    duration: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    minAge: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    successRate: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    fouille: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    manipulation: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    reflexion: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    isPregnantFriendly: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    isImpairedFriendly: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    isHandicapFriendly: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    locationID: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    theescapersUrl: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    nbOfRating: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    avgRating: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    priceMin: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    priceMax: GraphQLNullable<GraphQLEnum<OrderBy>> = nil,
    location: GraphQLNullable<LocationOrderByInput> = nil,
    category: GraphQLNullable<CategoryOrderByInput> = nil,
    theme: GraphQLNullable<ThemeOrderByInput> = nil,
    language: GraphQLNullable<LanguageOrderByInput> = nil,
    tag: GraphQLNullable<TagOrderByInput> = nil,
    company: GraphQLNullable<CompanyOrderByInput> = nil,
    roomUser: GraphQLNullable<RoomUserOrderByInput> = nil,
    roomMedia: GraphQLNullable<RoomMediaOrderByInput> = nil,
    and: GraphQLNullable<[RoomOrderByInput?]> = nil,
    or: GraphQLNullable<[RoomOrderByInput?]> = nil
  ) {
    __data = InputDict([
      "ID": id,
      "CompanyID": companyID,
      "RoomName": roomName,
      "Price": price,
      "MinPlayers": minPlayers,
      "MaxPlayers": maxPlayers,
      "Description": description,
      "rowNumber": rowNumber,
      "versionRow": versionRow,
      "Status": status,
      "Difficulty": difficulty,
      "isAdaptableDifficulty": isAdaptableDifficulty,
      "Duration": duration,
      "MinAge": minAge,
      "SuccessRate": successRate,
      "Fouille": fouille,
      "Manipulation": manipulation,
      "Reflexion": reflexion,
      "isPregnantFriendly": isPregnantFriendly,
      "isImpairedFriendly": isImpairedFriendly,
      "isHandicapFriendly": isHandicapFriendly,
      "locationID": locationID,
      "theEscapers_URL": theescapersUrl,
      "NbOfRating": nbOfRating,
      "AvgRating": avgRating,
      "PriceMin": priceMin,
      "PriceMax": priceMax,
      "location": location,
      "category": category,
      "theme": theme,
      "language": language,
      "tag": tag,
      "company": company,
      "roomUser": roomUser,
      "roomMedia": roomMedia,
      "and": and,
      "or": or
    ])
  }

  /// Order by options for ID
  public var id: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["ID"] }
    set { __data["ID"] = newValue }
  }

  /// Order by options for CompanyID
  public var companyID: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["CompanyID"] }
    set { __data["CompanyID"] = newValue }
  }

  /// Order by options for RoomName
  public var roomName: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["RoomName"] }
    set { __data["RoomName"] = newValue }
  }

  /// Order by options for Price
  public var price: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["Price"] }
    set { __data["Price"] = newValue }
  }

  /// Order by options for MinPlayers
  public var minPlayers: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["MinPlayers"] }
    set { __data["MinPlayers"] = newValue }
  }

  /// Order by options for MaxPlayers
  public var maxPlayers: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["MaxPlayers"] }
    set { __data["MaxPlayers"] = newValue }
  }

  /// Order by options for Description
  public var description: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["Description"] }
    set { __data["Description"] = newValue }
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

  /// Order by options for Difficulty
  public var difficulty: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["Difficulty"] }
    set { __data["Difficulty"] = newValue }
  }

  /// Order by options for isAdaptableDifficulty
  public var isAdaptableDifficulty: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["isAdaptableDifficulty"] }
    set { __data["isAdaptableDifficulty"] = newValue }
  }

  /// Order by options for Duration
  public var duration: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["Duration"] }
    set { __data["Duration"] = newValue }
  }

  /// Order by options for MinAge
  public var minAge: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["MinAge"] }
    set { __data["MinAge"] = newValue }
  }

  /// Order by options for SuccessRate
  public var successRate: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["SuccessRate"] }
    set { __data["SuccessRate"] = newValue }
  }

  /// Order by options for Fouille
  public var fouille: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["Fouille"] }
    set { __data["Fouille"] = newValue }
  }

  /// Order by options for Manipulation
  public var manipulation: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["Manipulation"] }
    set { __data["Manipulation"] = newValue }
  }

  /// Order by options for Reflexion
  public var reflexion: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["Reflexion"] }
    set { __data["Reflexion"] = newValue }
  }

  /// Order by options for isPregnantFriendly
  public var isPregnantFriendly: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["isPregnantFriendly"] }
    set { __data["isPregnantFriendly"] = newValue }
  }

  /// Order by options for isImpairedFriendly
  public var isImpairedFriendly: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["isImpairedFriendly"] }
    set { __data["isImpairedFriendly"] = newValue }
  }

  /// Order by options for isHandicapFriendly
  public var isHandicapFriendly: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["isHandicapFriendly"] }
    set { __data["isHandicapFriendly"] = newValue }
  }

  /// Order by options for locationID
  public var locationID: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["locationID"] }
    set { __data["locationID"] = newValue }
  }

  /// Order by options for theEscapers_URL
  public var theescapersUrl: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["theEscapers_URL"] }
    set { __data["theEscapers_URL"] = newValue }
  }

  /// Order by options for NbOfRating
  public var nbOfRating: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["NbOfRating"] }
    set { __data["NbOfRating"] = newValue }
  }

  /// Order by options for AvgRating
  public var avgRating: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["AvgRating"] }
    set { __data["AvgRating"] = newValue }
  }

  /// Order by options for PriceMin
  public var priceMin: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["PriceMin"] }
    set { __data["PriceMin"] = newValue }
  }

  /// Order by options for PriceMax
  public var priceMax: GraphQLNullable<GraphQLEnum<OrderBy>> {
    get { __data["PriceMax"] }
    set { __data["PriceMax"] = newValue }
  }

  /// Order by options for location
  public var location: GraphQLNullable<LocationOrderByInput> {
    get { __data["location"] }
    set { __data["location"] = newValue }
  }

  /// Order by options for category
  public var category: GraphQLNullable<CategoryOrderByInput> {
    get { __data["category"] }
    set { __data["category"] = newValue }
  }

  /// Order by options for theme
  public var theme: GraphQLNullable<ThemeOrderByInput> {
    get { __data["theme"] }
    set { __data["theme"] = newValue }
  }

  /// Order by options for language
  public var language: GraphQLNullable<LanguageOrderByInput> {
    get { __data["language"] }
    set { __data["language"] = newValue }
  }

  /// Order by options for tag
  public var tag: GraphQLNullable<TagOrderByInput> {
    get { __data["tag"] }
    set { __data["tag"] = newValue }
  }

  /// Order by options for company
  public var company: GraphQLNullable<CompanyOrderByInput> {
    get { __data["company"] }
    set { __data["company"] = newValue }
  }

  /// Order by options for roomUser
  public var roomUser: GraphQLNullable<RoomUserOrderByInput> {
    get { __data["roomUser"] }
    set { __data["roomUser"] = newValue }
  }

  /// Order by options for roomMedia
  public var roomMedia: GraphQLNullable<RoomMediaOrderByInput> {
    get { __data["roomMedia"] }
    set { __data["roomMedia"] = newValue }
  }

  /// Conditions to be treated as AND operations
  public var and: GraphQLNullable<[RoomOrderByInput?]> {
    get { __data["and"] }
    set { __data["and"] = newValue }
  }

  /// Conditions to be treated as OR operations
  public var or: GraphQLNullable<[RoomOrderByInput?]> {
    get { __data["or"] }
    set { __data["or"] = newValue }
  }
}
