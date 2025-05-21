// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI

public class CompaniesQuery: GraphQLQuery {
  public static let operationName: String = "Companies"
  public static let operationDocument: ApolloAPI.OperationDocument = .init(
    definition: .init(
      #"query Companies { companies { __typename items { __typename ID CompanyName rowNumber versionRow Status Description Phone WebsiteURL InstagramURL FacebookURL TripadvisorURL YoutubeURL TwitterURL room { __typename items { __typename RoomName category { __typename items { __typename Name } } theme { __typename items { __typename Theme } } language { __typename items { __typename language } } tag { __typename items { __typename tag } } location { __typename ID address country city rowNumber versionRow GmapsGeocode latitude longitude GPS } } } } } }"#
    ))

  public init() {}

  public struct Data: MyEscapeAPI.SelectionSet {
    public let __data: DataDict
    public init(_dataDict: DataDict) { __data = _dataDict }

    public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Query }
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

      public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.CompanyConnection }
      public static var __selections: [ApolloAPI.Selection] { [
        .field("__typename", String.self),
        .field("items", [Item].self),
      ] }

      /// The list of items that matched the filter
      public var items: [Item] { __data["items"] }

      /// Companies.Item
      ///
      /// Parent Type: `Company`
      public struct Item: MyEscapeAPI.SelectionSet {
        public let __data: DataDict
        public init(_dataDict: DataDict) { __data = _dataDict }

        public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Company }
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
          .field("room", Room?.self),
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
        public var room: Room? { __data["room"] }

        /// Companies.Item.Room
        ///
        /// Parent Type: `RoomConnection`
        public struct Room: MyEscapeAPI.SelectionSet {
          public let __data: DataDict
          public init(_dataDict: DataDict) { __data = _dataDict }

          public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.RoomConnection }
          public static var __selections: [ApolloAPI.Selection] { [
            .field("__typename", String.self),
            .field("items", [Item].self),
          ] }

          /// The list of items that matched the filter
          public var items: [Item] { __data["items"] }

          /// Companies.Item.Room.Item
          ///
          /// Parent Type: `Room`
          public struct Item: MyEscapeAPI.SelectionSet {
            public let __data: DataDict
            public init(_dataDict: DataDict) { __data = _dataDict }

            public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Room }
            public static var __selections: [ApolloAPI.Selection] { [
              .field("__typename", String.self),
              .field("RoomName", String?.self),
              .field("category", Category?.self),
              .field("theme", Theme?.self),
              .field("language", Language?.self),
              .field("tag", Tag?.self),
              .field("location", Location?.self),
            ] }

            public var roomName: String? { __data["RoomName"] }
            public var category: Category? { __data["category"] }
            public var theme: Theme? { __data["theme"] }
            public var language: Language? { __data["language"] }
            public var tag: Tag? { __data["tag"] }
            public var location: Location? { __data["location"] }

            /// Companies.Item.Room.Item.Category
            ///
            /// Parent Type: `CategoryConnection`
            public struct Category: MyEscapeAPI.SelectionSet {
              public let __data: DataDict
              public init(_dataDict: DataDict) { __data = _dataDict }

              public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.CategoryConnection }
              public static var __selections: [ApolloAPI.Selection] { [
                .field("__typename", String.self),
                .field("items", [Item].self),
              ] }

              /// The list of items that matched the filter
              public var items: [Item] { __data["items"] }

              /// Companies.Item.Room.Item.Category.Item
              ///
              /// Parent Type: `Category`
              public struct Item: MyEscapeAPI.SelectionSet {
                public let __data: DataDict
                public init(_dataDict: DataDict) { __data = _dataDict }

                public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Category }
                public static var __selections: [ApolloAPI.Selection] { [
                  .field("__typename", String.self),
                  .field("Name", String?.self),
                ] }

                public var name: String? { __data["Name"] }
              }
            }

            /// Companies.Item.Room.Item.Theme
            ///
            /// Parent Type: `ThemeConnection`
            public struct Theme: MyEscapeAPI.SelectionSet {
              public let __data: DataDict
              public init(_dataDict: DataDict) { __data = _dataDict }

              public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.ThemeConnection }
              public static var __selections: [ApolloAPI.Selection] { [
                .field("__typename", String.self),
                .field("items", [Item].self),
              ] }

              /// The list of items that matched the filter
              public var items: [Item] { __data["items"] }

              /// Companies.Item.Room.Item.Theme.Item
              ///
              /// Parent Type: `Theme`
              public struct Item: MyEscapeAPI.SelectionSet {
                public let __data: DataDict
                public init(_dataDict: DataDict) { __data = _dataDict }

                public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Theme }
                public static var __selections: [ApolloAPI.Selection] { [
                  .field("__typename", String.self),
                  .field("Theme", String?.self),
                ] }

                public var theme: String? { __data["Theme"] }
              }
            }

            /// Companies.Item.Room.Item.Language
            ///
            /// Parent Type: `LanguageConnection`
            public struct Language: MyEscapeAPI.SelectionSet {
              public let __data: DataDict
              public init(_dataDict: DataDict) { __data = _dataDict }

              public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.LanguageConnection }
              public static var __selections: [ApolloAPI.Selection] { [
                .field("__typename", String.self),
                .field("items", [Item].self),
              ] }

              /// The list of items that matched the filter
              public var items: [Item] { __data["items"] }

              /// Companies.Item.Room.Item.Language.Item
              ///
              /// Parent Type: `Language`
              public struct Item: MyEscapeAPI.SelectionSet {
                public let __data: DataDict
                public init(_dataDict: DataDict) { __data = _dataDict }

                public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Language }
                public static var __selections: [ApolloAPI.Selection] { [
                  .field("__typename", String.self),
                  .field("language", String?.self),
                ] }

                public var language: String? { __data["language"] }
              }
            }

            /// Companies.Item.Room.Item.Tag
            ///
            /// Parent Type: `TagConnection`
            public struct Tag: MyEscapeAPI.SelectionSet {
              public let __data: DataDict
              public init(_dataDict: DataDict) { __data = _dataDict }

              public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.TagConnection }
              public static var __selections: [ApolloAPI.Selection] { [
                .field("__typename", String.self),
                .field("items", [Item].self),
              ] }

              /// The list of items that matched the filter
              public var items: [Item] { __data["items"] }

              /// Companies.Item.Room.Item.Tag.Item
              ///
              /// Parent Type: `Tag`
              public struct Item: MyEscapeAPI.SelectionSet {
                public let __data: DataDict
                public init(_dataDict: DataDict) { __data = _dataDict }

                public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Tag }
                public static var __selections: [ApolloAPI.Selection] { [
                  .field("__typename", String.self),
                  .field("tag", String?.self),
                ] }

                public var tag: String? { __data["tag"] }
              }
            }

            /// Companies.Item.Room.Item.Location
            ///
            /// Parent Type: `Location`
            public struct Location: MyEscapeAPI.SelectionSet {
              public let __data: DataDict
              public init(_dataDict: DataDict) { __data = _dataDict }

              public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Location }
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
}
