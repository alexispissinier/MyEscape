package com.myescape.core.navigation

object Routes {
    const val Splash = "splash"
    const val Login = "login"
    const val Home = "home"
    const val TabBar = "tabbar"
    const val AddRoom = "AddRoom?roomPlayedJson={roomPlayedJson}"
    fun RoomDetailRoute(roomJson: String): String = "roomDetail/$roomJson"
    const val RoomDetailBase = "roomDetail/{roomJson}"
    fun CompanyDetailRoute(companyJson: String): String = "CompanyDetail/$companyJson"
    const val CompanyDetailBase = "CompanyDetail/{companyJson}"
    const val StatsScreen = "StatsScreen"
    const val FavoriteScreen = "FavoriteScreen"
    const val ProfileScreen = "ProfileScreen"
    const val FilterScreen = "FilterScreen"
}