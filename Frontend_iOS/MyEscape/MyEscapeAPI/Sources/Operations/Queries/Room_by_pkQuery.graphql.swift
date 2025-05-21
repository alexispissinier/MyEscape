// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI

public class Room_by_pkQuery: GraphQLQuery {
  public static let operationName: String = "Room_by_pk"
  public static let operationDocument: ApolloAPI.OperationDocument = .init(
    definition: .init(
      #"query Room_by_pk($roomId: UUID!) { room_by_pk(ID: $roomId) { __typename CompanyID RoomName Price MinPlayers MaxPlayers Description Status Difficulty isAdaptableDifficulty Duration MinAge Fouille Manipulation Reflexion NbOfRating AvgRating theme { __typename items { __typename Theme } } company { __typename ID CompanyName WebsiteURL InstagramURL FacebookURL TripadvisorURL YoutubeURL TwitterURL } location { __typename address latitude longitude } language { __typename items { __typename language URLFLag } } roomMedia(filter: { displayOrder: { eq: 1 } }) { __typename items { __typename URLmedia displayOrder } } } }"#
    ))

  public var roomId: UUID

  public init(roomId: UUID) {
    self.roomId = roomId
  }

  public var __variables: Variables? { ["roomId": roomId] }

  public struct Data: MyEscapeAPI.SelectionSet {
    public let __data: DataDict
    public init(_dataDict: DataDict) { __data = _dataDict }

    public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Query }
    public static var __selections: [ApolloAPI.Selection] { [
      .field("room_by_pk", Room_by_pk?.self, arguments: ["ID": .variable("roomId")]),
    ] }

    /// Get a room from the database by its ID/primary key
    public var room_by_pk: Room_by_pk? { __data["room_by_pk"] }

    /// Room_by_pk
    ///
    /// Parent Type: `Room`
    public struct Room_by_pk: MyEscapeAPI.SelectionSet {
      public let __data: DataDict
      public init(_dataDict: DataDict) { __data = _dataDict }

      public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Room }
      public static var __selections: [ApolloAPI.Selection] { [
        .field("__typename", String.self),
        .field("CompanyID", MyEscapeAPI.UUID?.self),
        .field("RoomName", String?.self),
        .field("Price", String?.self),
        .field("MinPlayers", Int?.self),
        .field("MaxPlayers", Int?.self),
        .field("Description", String?.self),
        .field("Status", String?.self),
        .field("Difficulty", String?.self),
        .field("isAdaptableDifficulty", Bool?.self),
        .field("Duration", Int?.self),
        .field("MinAge", Int?.self),
        .field("Fouille", Int?.self),
        .field("Manipulation", Int?.self),
        .field("Reflexion", Int?.self),
        .field("NbOfRating", Int?.self),
        .field("AvgRating", Int?.self),
        .field("theme", Theme?.self),
        .field("company", Company?.self),
        .field("location", Location?.self),
        .field("language", Language?.self),
        .field("roomMedia", RoomMedia?.self, arguments: ["filter": ["displayOrder": ["eq": 1]]]),
      ] }

      public var companyID: MyEscapeAPI.UUID? { __data["CompanyID"] }
      public var roomName: String? { __data["RoomName"] }
      public var price: String? { __data["Price"] }
      public var minPlayers: Int? { __data["MinPlayers"] }
      public var maxPlayers: Int? { __data["MaxPlayers"] }
      public var description: String? { __data["Description"] }
      public var status: String? { __data["Status"] }
      public var difficulty: String? { __data["Difficulty"] }
      public var isAdaptableDifficulty: Bool? { __data["isAdaptableDifficulty"] }
      public var duration: Int? { __data["Duration"] }
      public var minAge: Int? { __data["MinAge"] }
      public var fouille: Int? { __data["Fouille"] }
      public var manipulation: Int? { __data["Manipulation"] }
      public var reflexion: Int? { __data["Reflexion"] }
      public var nbOfRating: Int? { __data["NbOfRating"] }
      public var avgRating: Int? { __data["AvgRating"] }
      public var theme: Theme? { __data["theme"] }
      public var company: Company? { __data["company"] }
      public var location: Location? { __data["location"] }
      public var language: Language? { __data["language"] }
      public var roomMedia: RoomMedia? { __data["roomMedia"] }

      /// Room_by_pk.Theme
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

        /// Room_by_pk.Theme.Item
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

      /// Room_by_pk.Company
      ///
      /// Parent Type: `Company`
      public struct Company: MyEscapeAPI.SelectionSet {
        public let __data: DataDict
        public init(_dataDict: DataDict) { __data = _dataDict }

        public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Company }
        public static var __selections: [ApolloAPI.Selection] { [
          .field("__typename", String.self),
          .field("ID", MyEscapeAPI.UUID.self),
          .field("CompanyName", String?.self),
          .field("WebsiteURL", String?.self),
          .field("InstagramURL", String?.self),
          .field("FacebookURL", String?.self),
          .field("TripadvisorURL", String?.self),
          .field("YoutubeURL", String?.self),
          .field("TwitterURL", String?.self),
        ] }

        public var id: MyEscapeAPI.UUID { __data["ID"] }
        public var companyName: String? { __data["CompanyName"] }
        public var websiteURL: String? { __data["WebsiteURL"] }
        public var instagramURL: String? { __data["InstagramURL"] }
        public var facebookURL: String? { __data["FacebookURL"] }
        public var tripadvisorURL: String? { __data["TripadvisorURL"] }
        public var youtubeURL: String? { __data["YoutubeURL"] }
        public var twitterURL: String? { __data["TwitterURL"] }
      }

      /// Room_by_pk.Location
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
        ] }

        public var address: String? { __data["address"] }
        public var latitude: String? { __data["latitude"] }
        public var longitude: String? { __data["longitude"] }
      }

      /// Room_by_pk.Language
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

        /// Room_by_pk.Language.Item
        ///
        /// Parent Type: `Language`
        public struct Item: MyEscapeAPI.SelectionSet {
          public let __data: DataDict
          public init(_dataDict: DataDict) { __data = _dataDict }

          public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Language }
          public static var __selections: [ApolloAPI.Selection] { [
            .field("__typename", String.self),
            .field("language", String?.self),
            .field("URLFLag", String?.self),
          ] }

          public var language: String? { __data["language"] }
          public var uRLFLag: String? { __data["URLFLag"] }
        }
      }

      /// Room_by_pk.RoomMedia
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

        /// Room_by_pk.RoomMedia.Item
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
