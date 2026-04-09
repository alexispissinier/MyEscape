// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI

public class CompanyByPKQuery: GraphQLQuery {
  public static let operationName: String = "CompanyByPK"
  public static let operationDocument: ApolloAPI.OperationDocument = .init(
    definition: .init(
      #"query CompanyByPK($companyId: UUID!) { company_by_pk(ID: $companyId) { __typename CompanyName Status Description Phone Email WebsiteURL InstagramURL FacebookURL TripadvisorURL YoutubeURL TwitterURL companyMedia(filter: { displayOrder: { eq: 1 } }) { __typename items { __typename URLmedia displayOrder } } room(filter: { Status: { eq: "OPEN" } }) { __typename items { __typename ID RoomName Status Difficulty NbOfRating AvgRating location { __typename address latitude longitude GPS } theme { __typename items { __typename Theme } } roomMedia(filter: { displayOrder: { eq: 1 } }) { __typename items { __typename URLmedia displayOrder } } } } ID } }"#
    ))

  public var companyId: UUID

  public init(companyId: UUID) {
    self.companyId = companyId
  }

  public var __variables: Variables? { ["companyId": companyId] }

  public struct Data: MyEscapeAPI.SelectionSet {
    public let __data: DataDict
    public init(_dataDict: DataDict) { __data = _dataDict }

    public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Query }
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

      public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Company }
      public static var __selections: [ApolloAPI.Selection] { [
        .field("__typename", String.self),
        .field("CompanyName", String?.self),
        .field("Status", String?.self),
        .field("Description", String?.self),
        .field("Phone", String?.self),
        .field("Email", String?.self),
        .field("WebsiteURL", String?.self),
        .field("InstagramURL", String?.self),
        .field("FacebookURL", String?.self),
        .field("TripadvisorURL", String?.self),
        .field("YoutubeURL", String?.self),
        .field("TwitterURL", String?.self),
        .field("companyMedia", CompanyMedia?.self, arguments: ["filter": ["displayOrder": ["eq": 1]]]),
        .field("room", Room?.self, arguments: ["filter": ["Status": ["eq": "OPEN"]]]),
        .field("ID", MyEscapeAPI.UUID.self),
      ] }

      public var companyName: String? { __data["CompanyName"] }
      public var status: String? { __data["Status"] }
      public var description: String? { __data["Description"] }
      public var phone: String? { __data["Phone"] }
      public var email: String? { __data["Email"] }
      public var instagramURL: String? { __data["InstagramURL"] }
      public var facebookURL: String? { __data["FacebookURL"] }
      public var tripadvisorURL: String? { __data["TripadvisorURL"] }
      public var youtubeURL: String? { __data["YoutubeURL"] }
      public var twitterURL: String? { __data["TwitterURL"] }
      public var companyMedia: CompanyMedia? { __data["companyMedia"] }
      public var room: Room? { __data["room"] }
      public var id: MyEscapeAPI.UUID { __data["ID"] }

      /// Company_by_pk.CompanyMedia
      ///
      /// Parent Type: `CompanyMediaConnection`
      public struct CompanyMedia: MyEscapeAPI.SelectionSet {
        public let __data: DataDict
        public init(_dataDict: DataDict) { __data = _dataDict }

        public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.CompanyMediaConnection }
        public static var __selections: [ApolloAPI.Selection] { [
          .field("__typename", String.self),
          .field("items", [Item].self),
        ] }

        /// The list of items that matched the filter
        public var items: [Item] { __data["items"] }

        /// Company_by_pk.CompanyMedia.Item
        ///
        /// Parent Type: `CompanyMedia`
        public struct Item: MyEscapeAPI.SelectionSet {
          public let __data: DataDict
          public init(_dataDict: DataDict) { __data = _dataDict }

          public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.CompanyMedia }
          public static var __selections: [ApolloAPI.Selection] { [
            .field("__typename", String.self),
            .field("URLmedia", String?.self),
            .field("displayOrder", Int.self),
          ] }

          public var uRLmedia: String? { __data["URLmedia"] }
          public var displayOrder: Int { __data["displayOrder"] }
        }
      }

      /// Company_by_pk.Room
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

        /// Company_by_pk.Room.Item
        ///
        /// Parent Type: `Room`
        public struct Item: MyEscapeAPI.SelectionSet {
          public let __data: DataDict
          public init(_dataDict: DataDict) { __data = _dataDict }

          public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Room }
          public static var __selections: [ApolloAPI.Selection] { [
            .field("__typename", String.self),
            .field("ID", MyEscapeAPI.UUID.self),
            .field("RoomName", String?.self),
            .field("Status", String?.self),
            .field("Difficulty", String?.self),
            .field("NbOfRating", Int?.self),
            .field("AvgRating", Int?.self),
            .field("location", Location?.self),
            .field("theme", Theme?.self),
            .field("roomMedia", RoomMedia?.self, arguments: ["filter": ["displayOrder": ["eq": 1]]]),
          ] }

          public var id: MyEscapeAPI.UUID { __data["ID"] }
          public var roomName: String? { __data["RoomName"] }
          public var status: String? { __data["Status"] }
          public var difficulty: String? { __data["Difficulty"] }
          public var nbOfRating: Int? { __data["NbOfRating"] }
          public var avgRating: Int? { __data["AvgRating"] }
          public var location: Location? { __data["location"] }
          public var theme: Theme? { __data["theme"] }
          public var roomMedia: RoomMedia? { __data["roomMedia"] }

          /// Company_by_pk.Room.Item.Location
          ///
          /// Parent Type: `Location`
          public struct Location: MyEscapeAPI.SelectionSet {
            public let __data: DataDict
            public init(_dataDict: DataDict) { __data = _dataDict }

            public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Location }
            public static var __selections: [ApolloAPI.Selection] { [
              .field("__typename", String.self),
              .field("address", String?.self),
              .field("latitude", String?.self),
              .field("longitude", String?.self),
              .field("GPS", String?.self),
            ] }

            public var address: String? { __data["address"] }
            public var latitude: String? { __data["latitude"] }
            public var longitude: String? { __data["longitude"] }
            public var gps: String? { __data["GPS"] }
          }

          /// Company_by_pk.Room.Item.Theme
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

            /// Company_by_pk.Room.Item.Theme.Item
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

          /// Company_by_pk.Room.Item.RoomMedia
          ///
          /// Parent Type: `RoomMediaConnection`
          public struct RoomMedia: MyEscapeAPI.SelectionSet {
            public let __data: DataDict
            public init(_dataDict: DataDict) { __data = _dataDict }

            public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.RoomMediaConnection }
            public static var __selections: [ApolloAPI.Selection] { [
              .field("__typename", String.self),
              .field("items", [Item].self),
            ] }

            /// The list of items that matched the filter
            public var items: [Item] { __data["items"] }

            /// Company_by_pk.Room.Item.RoomMedia.Item
            ///
            /// Parent Type: `RoomMedia`
            public struct Item: MyEscapeAPI.SelectionSet {
              public let __data: DataDict
              public init(_dataDict: DataDict) { __data = _dataDict }

              public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.RoomMedia }
              public static var __selections: [ApolloAPI.Selection] { [
                .field("__typename", String.self),
                .field("URLmedia", String?.self),
                .field("displayOrder", Int.self),
              ] }

              public var uRLmedia: String? { __data["URLmedia"] }
              public var displayOrder: Int { __data["displayOrder"] }
            }
          }
        }
      }
    }
  }
}
