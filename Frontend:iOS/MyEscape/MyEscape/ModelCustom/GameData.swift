//
//  GameData.swift
//  MyEscape
//
//  Created by Kshitij on 9/23/24.
//

import Foundation

struct GameData: Codable {
    let ID: String?
    let KPIs: KPIs?
    let GraphByDate: [GraphByDate]?
    let GraphByDifficulty: [GraphByDifficulty]?
}

struct KPIs: Codable {
    let nbGame: Int?
    let nbGameWin: Int?
    let nbGameLost: Int?
    let bestTime: Int?
    let lastGameDate: String?
    let sucessRate: Int?
    let totalTime: Int?
    let nbCompany: Int?
    let city: Int?
    let favoriteTheme: String?
    let difficulty: String?
    let winSerie: Int?
    let currentWInSerie: Int?
    let nbTeammate: Int?
    let nbDepartment: Int?
    let territoryRate: Int?
}

struct GraphByDate: Codable {
    let date: String?
    let nbPlayed: Int?
    let nbPlayedWin: Int?
    let nbPlayedLost: Int?
}

struct GraphByDifficulty: Codable {
    let Difficulty: String?
    let nbPlayed: Int?
}
