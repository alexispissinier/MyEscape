// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI

public class CompaniesQuery: GraphQLQuery {
  public static let operationName: String = "Companies"
  public static let operationDocument: ApolloAPI.OperationDocument = .init(
    definition: .init(
      #"query Companies { companies { __typename endCursor hasNextPage items { __typename ID CompanyName rowNumber versionRow Status Description Phone WebsiteURL InstagramURL FacebookURL TripadvisorURL YoutubeURL TwitterURL theEscapers_URL location(filter: null) { __typename items { __typename ID address country city rowNumber versionRow GmapsGeocode latitude longitude GPS } } } } }"#
    ))

  public init() {}

  public struct Data: MyEscapeAPI.SelectionSet {
    public let __data: DataDict
    public init(_dataDict: DataDict) { __data = _dataDict }

    public static var __parentType: ApolloAPI.ParentType { MyEscapeAPI.Objects.Query }
    public static var __selections: [ApolloAPI.Selection] { [
      .field("companies", Companies.self),
    ] }

    /// Get a list of all the company items from the database
    public var companies: Companies { __data["companies"] }

    /// Companies
    ///
    /// Parent Type: `CompanyConnection`
    public struct Companies: MyEscapeAPI.SelectionSet {
      public let __data: DataDict
      public init(_dataDict: DataDict) { __data = _dataDict }

      public static var __parentType: ApolloAPI.ParentType { MyEscapeAPI.Objects.CompanyConnection }
      public static var __selections: [ApolloAPI.Selection] { [
        .field("__typename", String.self),
        .field("endCursor", String?.self),
        .field("hasNextPage", Bool.self),
        .field("items", [Item].self),
      ] }

      /// A pagination token to provide to subsequent pages of a query
      public var endCursor: String? { __data["endCursor"] }
      /// Indicates if there are more pages of items to return
      public var hasNextPage: Bool { __data["hasNextPage"] }
      /// The list of items that matched the filter
      public var items: [Item] { __data["items"] }

      /// Companies.Item
      ///
      /// Parent Type: `Company`
      public struct Item: MyEscapeAPI.SelectionSet {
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
          .field("location", Location.self, arguments: ["filter": .null]),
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

        /// Companies.Item.Location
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

          /// Companies.Item.Location.Item
          ///
          /// Parent Type: `Location`
          public struct Item: MyEscapeAPI.SelectionSet {
            public let __data: DataDict
            public init(_dataDict: DataDict) { __data = _dataDict }

            public static var __parentType: ApolloAPI.ParentType { MyEscapeAPI.Objects.Location }
            public static var __selections: [ApolloAPI.Selection] { [
              .field("__typename", String.self),
              .field("ID", MyEscapeAPI.UUID.self),
              .field("address", String?.self),
              .field("country", String?.self),
              .field("city", String?.self),
              .field("rowNumber", MyEscapeAPI.Long.self),
              .field("versionRow", MyEscapeAPI.ByteArray?.self),
              .field("GmapsGeocode", String?.self),
              .field("latitude", String?.self),
              .field("longitude", String?.self),
              .field("GPS", String?.self),
            ] }

            public var id: MyEscapeAPI.UUID { __data["ID"] }
            public var address: String? { __data["address"] }
            public var country: String? { __data["country"] }
            public var city: String? { __data["city"] }
            public var rowNumber: MyEscapeAPI.Long { __data["rowNumber"] }
            public var versionRow: MyEscapeAPI.ByteArray? { __data["versionRow"] }
            public var gmapsGeocode: String? { __data["GmapsGeocode"] }
            public var latitude: String? { __data["latitude"] }
            public var longitude: String? { __data["longitude"] }
            public var gps: String? { __data["GPS"] }
          }
        }
      }
    }
  }
}
