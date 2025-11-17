//
//  FilmsViewModel.swift
//  GhibliApp
//
//  Created by Akmaral Ergesh on 23.10.2025.
//

import Foundation
import Observation
import SwiftUI

@Observable
class FilmsViewModel {
    
    enum State: Equatable {
        case idle
        case loading
        case loaded([Film])
        case error(String)
    }
    
    var state: State = .idle
//    var films: [Film] = []
    
    private let service: GhibliService
    
    init(service: GhibliService = DefaultGhibliService()) {
        self.service = service
    }
    
    func fetch() async {
        
        guard state == .idle else { return }
        
        state = .loading
        
        do {
            let films = try await service.fetchFilms()
            self.state = .loaded(films)
        } catch let error as APIError {
            self.state = .error(error.errorDescription ?? "unknown Error")
        } catch {
            self.state = .error("Unknown Error")
        }
    }
    
    
    //MARK: - Preview
    
    static var example: FilmsViewModel {
        let vm = FilmsViewModel(service: MockGhibliService())
        vm.state = .loaded([Film.example, Film.exampleFavorite])
        return vm
    }
}


