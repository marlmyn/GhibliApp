//
//  GhibliService.swift
//  GhibliApp
//
//  Created by Akmaral Ergesh on 28.10.2025.
//

import Foundation


protocol GhibliService: Sendable {
    func fetchFilms() async throws -> [Film]
    func fetchPerson(from URLString: String) async throws -> Person
}
