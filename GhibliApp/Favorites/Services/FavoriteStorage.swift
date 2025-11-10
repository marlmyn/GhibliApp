//
//  FavoriteStorage.swift
//  GhibliApp
//
//  Created by Akmaral Ergesh on 04.11.2025.
//

import Foundation

protocol FavoriteStorage {
    func load() -> Set<String>
    func save(favoriteIDs: Set<String>)
}
