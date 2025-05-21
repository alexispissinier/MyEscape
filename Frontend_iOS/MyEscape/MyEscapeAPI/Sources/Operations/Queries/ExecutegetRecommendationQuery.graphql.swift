// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI

public class ExecutegetRecommendationQuery: GraphQLQuery {
  public static let operationName: String = "ExecutegetRecommendationQuery"
  public static let operationDocument: ApolloAPI.OperationDocument = .init(
    definition: .init(
      #"query ExecutegetRecommendationQuery($userId: String!) { executegetRecommendation(auth0ID: $userId) { __typename id RoomName Difficulty AvgRating NbOfRating CompanyName Themes URLmedia latitude longitude GPS } }"#
    ))

  public var userId: String

  public init(userId: String) {
    self.userId = userId
  }

  public var __variables: Variables? { ["userId": userId] }

  public struct Data: MyEscapeAPI.SelectionSet {
    public let __data: DataDict
    public init(_dataDict: DataDict) { __data = _dataDict }

    public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.Query }
    public static var __selections: [ApolloAPI.Selection] { [
      .field("executegetRecommendation", [ExecutegetRecommendation].self, arguments: ["auth0ID": .variable("userId")]),
    ] }

    /// Execute Stored-Procedure getRecommendation and get results from the database
    public var executegetRecommendation: [ExecutegetRecommendation] { __data["executegetRecommendation"] }

    /// ExecutegetRecommendation
    ///
    /// Parent Type: `GetRecommendation`
    public struct ExecutegetRecommendation: MyEscapeAPI.SelectionSet {
      public let __data: DataDict
      public init(_dataDict: DataDict) { __data = _dataDict }

      public static var __parentType: any ApolloAPI.ParentType { MyEscapeAPI.Objects.GetRecommendation }
      public static var __selections: [ApolloAPI.Selection] { [
        .field("__typename", String.self),
        .field("id", MyEscapeAPI.UUID.self),
        .field("RoomName", String?.self),
        .field("Difficulty", String?.self),
        .field("AvgRating", Int?.self),
        .field("NbOfRating", Int?.self),
        .field("CompanyName", String?.self),
        .field("Themes", String?.self),
        .field("URLmedia", String?.self),
        .field("latitude", String?.self),
        .field("longitude", String?.self),
        .field("GPS", String?.self),
      ] }

      public var id: MyEscapeAPI.UUID { __data["id"] }
      public var roomName: String? { __data["RoomName"] }
      public var difficulty: String? { __data["Difficulty"] }
      public var avgRating: Int? { __data["AvgRating"] }
      public var nbOfRating: Int? { __data["NbOfRating"] }
      public var companyName: String? { __data["CompanyName"] }
      public var themes: String? { __data["Themes"] }
      public var uRLmedia: String? { __data["URLmedia"] }
      public var latitude: String? { __data["latitude"] }
      public var longitude: String? { __data["longitude"] }
      public var gps: String? { __data["GPS"] }
    }
  }
}
