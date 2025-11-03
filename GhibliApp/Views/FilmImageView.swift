//
//  FilmImageView.swift
//  GhibliApp
//
//  Created by Akmaral Ergesh on 03.11.2025.
//

import SwiftUI

struct FilmImageView: View {
    
    let url: URL?
    
    init(urlPath: String) {
        self.url = URL(string: urlPath)
    }
    
    init(url: URL?) {
        self.url = url
    }
    
    var body: some View {
        AsyncImage(url: url) { phase in
            switch phase {
                case .empty:
                    Color(white: 0.8)
                        .overlay {
                            ProgressView()
                                .controlSize(.large)
                        }
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                case .failure(let error):
                    Text("Could not get image")
                    @unknown default:
                    fatalError()
            }
        }
        
    }
}

#Preview("poster image") {
    FilmImageView(url: URL.convertAssetImage(named: "posterImage"))
        .frame(height: 150)
}

#Preview("banner image") {
    let name = "bannerImage"
    let url = URL.convertAssetImage(named: name)
    FilmImageView(url: url)
        .frame(height: 300)
}

