// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI

public class CompanyByPKQuery: GraphQLQuery {
  public static let operationName: String = "CompanyByPK"
  public static let operationDocument: ApolloAPI.OperationDocument = .init(
    definition: .init(
      #"query CompanyByPK($companyId: UUID!) { company_by_pk(ID: $companyId) { __typename ID CompanyName rowNumber versionRow Status Description Phone WebsiteURL InstagramURL FacebookURL TripadvisorURL YoutubeURL TwitterURL theEscapers_URL location { __typename items { __typename address } } room { __typename items { __typename ID CompanyID RoomName Price MinPlayers MaxPlayers Satisfaction Description rowNumber versionRow Status Difficulty isAdaptableDifficulty Duration MinAge SuccessRate Fouille Manipulation Reflexion isPregrantFriendly isImpairedFriendly isHandicapFriendly } } } }"#
    ))

  public var companyId: UUID

  public init(companyId: UUID) {
    self.companyId = companyId
  }

  public var __variables: Variables? { ["companyId": companyId] }

  public struct Data: MyEscapeAPI.SelectionSet {
    public let __data: DataDict
    public init(_dataDict: DataDict) { __data = _dataDict }

    public static var __parentType: ApolloAPI.ParentType { MyEscapeAPI.Objects.Query }
    public static var __selections: [ApolloAPI.Selection] { [
      .field("company_by_pk", Company_by_pk?.self, arguments: ["ID": .variable("companyId")]),
    ] }

    /// Get a company from the database by its ID/primary key
    public var company_by_pk: Company_by_pk? { __data["company_by_pk"] }

    /// Company_by_pk
    ///
    /// Parent Type: `Company`
    public struct Company_by_pk: MyEscapeAPI.SelectionSet {
      public let __data: DataDict
      public init(_dataDict: DataDict) { __data = _dataDict }

      public static var __parentType: ApolloAPI.ParentType { MyEscapeAPI.Objects.Company }
      public static var __selections: [ApolloAPI.Selection] { [
        .field("__typename", String.self),
        .field("ID", MyEscapeAPI.UUID.self),
        .field("CompanyName", String?.self),
        .field("rowNumber", MyEscapeAPI.Long.self),
        .field("versionRow", MyEscapeAPI.ByteArray?.self),
        .field("Status", String?.self),
        .field("Description", String?.self),
        .field("Phone", String?.self),
        .field("WebsiteURL", String?.self),
        .field("InstagramURL", String?.self),
        .field("FacebookURL", String?.self),
        .field("TripadvisorURL", String?.self),
        .field("YoutubeURL", String?.self),
        .field("TwitterURL", String?.self),
        .field("theEscapers_URL", String?.self),
        .field("location", Location.self),
        .field("room", Room.self),
      ] }

      public var id: MyEscapeAPI.UUID { __data["ID"] }
      public var companyName: String? { __data["CompanyName"] }
      public var rowNumber: MyEscapeAPI.Long { __data["rowNumber"] }
      public var versionRow: MyEscapeAPI.ByteArray? { __data["versionRow"] }
      public var status: String? { __data["Status"] }
      public var description: String? { __data["Description"] }
      public var phone: String? { __data["Phone"] }
      public var websiteURL: String? { __data["WebsiteURL"] }
      public var instagramURL: String? { __data["InstagramURL"] }
      public var facebookURL: String? { __data["FacebookURL"] }
      public var tripadvisorURL: String? { __data["TripadvisorURL"] }
      public var youtubeURL: String? { __data["YoutubeURL"] }
      public var twitterURL: String? { __data["TwitterURL"] }
      public var theEscapers_URL: String? { __data["theEscapers_URL"] }
      public var location: Location { __data["location"] }
      public var room: Room { __data["room"] }

      /// Company_by_pk.Location
      ///
      /// Parent Type: `LocationConnection`
      public struct Location: MyEscapeAPI.SelectionSet {
        public let __data: DataDict
        public init(_dataDict: DataDict) { __data = _dataDict }

        public static var __parentType: ApolloAPI.ParentType { MyEscapeAPI.Objects.LocationConnection }
        public static var __selections: [ApolloAPI.Selection] { [
          .field("__typename", String.self),
          .field("items", [Item].self),
        ] }

        /// The list of items that matched the filter
        public var items: [Item] { __data["items"] }

        /// Company_by_pk.Location.Item
        ///
        /// Parent Type: `Location`
        public struct Item: MyEscapeAPI.SelectionSet {
          public let __data: DataDict
          public init(_dataDict: DataDict) { __data = _dataDict }

          public static var __parentType: ApolloAPI.ParentType { MyEscapeAPI.Objects.Location }
          public static var __selections: [ApolloAPI.Selection] { [
            .field("__typename", String.self),
            .field("address", String?.self),
          ] }

          public var address: String? { __data["address"] }
        }
      }

      /// Company_by_pk.Room
      ///
      /// Parent Type: `RoomConnection`
      public struct Room: MyEscapeAPI.SelectionSet {
        public let __data: DataDict
        public init(_dataDict: DataDict) { __data = _dataDict }

        public static var __parentType: ApolloAPI.ParentType { MyEscapeAPI.Objects.RoomConnection }
        public static var __selections: [ApolloAPI.Selection] { [
          .field("__typename", String.self),
          .field("items", [Item].self),
        ] }

        /// The list of items that matched the filter
        public var items: [Item] { __data["items"] }

        /// Company_by_pk.Room.Item
        ///
        /// Parent Type: `Room`
        public struct Item: MyEscapeAPI.SelectionSet {
          public let __data: DataDict
          public init(_dataDict: DataDict) { __data = _dataDict }

          public static var __parentType: ApolloAPI.ParentType { MyEscapeAPI.Objects.Room }
          public static var __selections: [ApolloAPI.Selection] { [
            .field("__typename", String.self),
            .field("ID", MyEscapeAPI.UUID.self),
            .field("CompanyID", MyEscapeAPI.UUID?.self),
            .field("RoomName", String?.self),
            .field("Price", String?.self),
            .field("MinPlayers", Int?.self),
            .field("MaxPlayers", Int?.self),
            .field("Satisfaction", MyEscapeAPI.Decimal?.self),
            .field("Description", String?.self),
            .field("rowNumber", MyEscapeAPI.Long.self),
            .field("versionRow", MyEscapeAPI.ByteArray?.self),
            .field("Status", String?.self),
            .field("Difficulty", String?.self),
            .field("isAdaptableDifficulty", Bool?.self),
            .field("Duration", Int?.self),
            .field("MinAge", Int?.self),
            .field("SuccessRate", MyEscapeAPI.Decimal?.self),
            .field("Fouille", MyEscapeAPI.Decimal?.self),
            .field("Manipulation", MyEscapeAPI.Decimal?.self),
            .field("Reflexion", MyEscapeAPI.Decimal?.self),
            .field("isPregrantFriendly", Bool?.self),
            .field("isImpairedFriendly", Bool?.self),
            .field("isHandicapFriendly", Bool?.self),
          ] }

          public var id: MyEscapeAPI.UUID { __data["ID"] }
          public var companyID: MyEscapeAPI.UUID? { __data["CompanyID"] }
          public var roomName: String? { __data["RoomName"] }
          public var price: String? { __data["Price"] }
          public var minPlayers: Int? { __data["MinPlayers"] }
          public var maxPlayers: Int? { __data["MaxPlayers"] }
          public var satisfaction: MyEscapeAPI.Decimal? { __data["Satisfaction"] }
          public var description: String? { __data["Description"] }
          public var rowNumber: MyEscapeAPI.Long { __data["rowNumber"] }
          public var versionRow: MyEscapeAPI.ByteArray? { __data["versionRow"] }
          public var status: String? { __data["Status"] }
          public var difficulty: String? { __data["Difficulty"] }
          public var isAdaptableDifficulty: Bool? { __data["isAdaptableDifficulty"] }
          public var duration: Int? { __data["Duration"] }
          public var minAge: Int? { __data["MinAge"] }
          public var successRate: MyEscapeAPI.Decimal? { __data["SuccessRate"] }
          public var fouille: MyEscapeAPI.Decimal? { __data["Fouille"] }
          public var manipulation: MyEscapeAPI.Decimal? { __data["Manipulation"] }
          public var reflexion: MyEscapeAPI.Decimal? { __data["Reflexion"] }
          public var isPregrantFriendly: Bool? { __data["isPregrantFriendly"] }
          public var isImpairedFriendly: Bool? { __data["isImpairedFriendly"] }
          public var isHandicapFriendly: Bool? { __data["isHandicapFriendly"] }
        }
      }
    }
  }
}
