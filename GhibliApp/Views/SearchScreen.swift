//
//  SearchScreen.swift
//  GhibliApp
//
//  Created by Akmaral Ergesh on 03.11.2025.
//

import SwiftUI

struct SearchScreen: View {
    
    @State private var text: String = ""
    
    var body: some View {
        NavigationStack {
            Text("Show search hear")
                .searchable(text: $text)
        }
    }
}

#Preview {
    SearchScreen()
}
