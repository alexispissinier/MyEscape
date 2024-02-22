// @generated
// This file was automatically generated and should not be edited.

import ApolloAPI

public typealias ID = String

public protocol SelectionSet: ApolloAPI.SelectionSet & ApolloAPI.RootSelectionSet
where Schema == MyEscapeAPI.SchemaMetadata {}

public protocol InlineFragment: ApolloAPI.SelectionSet & ApolloAPI.InlineFragment
where Schema == MyEscapeAPI.SchemaMetadata {}

public protocol MutableSelectionSet: ApolloAPI.MutableRootSelectionSet
where Schema == MyEscapeAPI.SchemaMetadata {}

public protocol MutableInlineFragment: ApolloAPI.MutableSelectionSet & ApolloAPI.InlineFragment
where Schema == MyEscapeAPI.SchemaMetadata {}

public enum SchemaMetadata: ApolloAPI.SchemaMetadata {
  public static let configuration: ApolloAPI.SchemaConfiguration.Type = SchemaConfiguration.self

  public static func objectType(forTypename typename: String) -> ApolloAPI.Object? {
    switch typename {
    case "Query": return MyEscapeAPI.Objects.Query
    case "company": return MyEscapeAPI.Objects.Company
    case "locationConnection": return MyEscapeAPI.Objects.LocationConnection
    case "location": return MyEscapeAPI.Objects.Location
    case "roomConnection": return MyEscapeAPI.Objects.RoomConnection
    case "room": return MyEscapeAPI.Objects.Room
    case "companyConnection": return MyEscapeAPI.Objects.CompanyConnection
    case "themeConnection": return MyEscapeAPI.Objects.ThemeConnection
    case "theme": return MyEscapeAPI.Objects.Theme
    default: return nil
    }
  }
}

public enum Objects {}
public enum Interfaces {}
public enum Unions {}
