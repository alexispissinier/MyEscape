// @generated
// This file was automatically generated and should not be edited.

import ApolloAPI

public protocol SelectionSet: ApolloAPI.SelectionSet & ApolloAPI.RootSelectionSet
where Schema == MyEscapeAPI.SchemaMetadata {}

public protocol InlineFragment: ApolloAPI.SelectionSet & ApolloAPI.InlineFragment
where Schema == MyEscapeAPI.SchemaMetadata {}

public protocol MutableSelectionSet: ApolloAPI.MutableRootSelectionSet
where Schema == MyEscapeAPI.SchemaMetadata {}

public protocol MutableInlineFragment: ApolloAPI.MutableSelectionSet & ApolloAPI.InlineFragment
where Schema == MyEscapeAPI.SchemaMetadata {}

public enum SchemaMetadata: ApolloAPI.SchemaMetadata {
  public static let configuration: any ApolloAPI.SchemaConfiguration.Type = SchemaConfiguration.self

  public static func objectType(forTypename typename: String) -> ApolloAPI.Object? {
    switch typename {
    case "Query": return MyEscapeAPI.Objects.Query
    case "themeConnection": return MyEscapeAPI.Objects.ThemeConnection
    case "theme": return MyEscapeAPI.Objects.Theme
    case "getRecommendation": return MyEscapeAPI.Objects.GetRecommendation
    case "company": return MyEscapeAPI.Objects.Company
    case "companyMediaConnection": return MyEscapeAPI.Objects.CompanyMediaConnection
    case "companyMedia": return MyEscapeAPI.Objects.CompanyMedia
    case "roomConnection": return MyEscapeAPI.Objects.RoomConnection
    case "room": return MyEscapeAPI.Objects.Room
    case "location": return MyEscapeAPI.Objects.Location
    case "roomMediaConnection": return MyEscapeAPI.Objects.RoomMediaConnection
    case "roomMedia": return MyEscapeAPI.Objects.RoomMedia
    case "companyConnection": return MyEscapeAPI.Objects.CompanyConnection
    case "categoryConnection": return MyEscapeAPI.Objects.CategoryConnection
    case "category": return MyEscapeAPI.Objects.Category
    case "languageConnection": return MyEscapeAPI.Objects.LanguageConnection
    case "language": return MyEscapeAPI.Objects.Language
    case "tagConnection": return MyEscapeAPI.Objects.TagConnection
    case "tag": return MyEscapeAPI.Objects.Tag
    case "Mutation": return MyEscapeAPI.Objects.Mutation
    case "upsertFavouriteRoom": return MyEscapeAPI.Objects.UpsertFavouriteRoom
    case "deleteRoomPlayed": return MyEscapeAPI.Objects.DeleteRoomPlayed
    case "insertRoomPlayed": return MyEscapeAPI.Objects.InsertRoomPlayed
    case "userConnection": return MyEscapeAPI.Objects.UserConnection
    case "user": return MyEscapeAPI.Objects.User
    case "roomUserConnection": return MyEscapeAPI.Objects.RoomUserConnection
    case "roomUser": return MyEscapeAPI.Objects.RoomUser
    case "updateRoomPlayed": return MyEscapeAPI.Objects.UpdateRoomPlayed
    case "stats": return MyEscapeAPI.Objects.Stats
    default: return nil
    }
  }
}

public enum Objects {}
public enum Interfaces {}
public enum Unions {}
