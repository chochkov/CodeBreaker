//
//  ContentView.swift
//  CodeBreaker
//
//  Created by nikola on 08.05.26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            pegs(colors: [.red, .green, .blue, .yellow])
            pegs(colors: [.red, .blue, .red, .yellow])
            pegs(colors: [.green, .red, .red, .yellow])
        }
        .padding()
    }

    func pegs(colors: [Color]) -> some View {
        HStack {
            ForEach(colors.indices, id: \.self) { index in
                RoundedRectangle(cornerRadius: 10)
                    .aspectRatio(1, contentMode: .fit)
                    .foregroundStyle(colors[index])
            }

            MatchMarkers(matches: [.exact, .nomatch, .inexact, .nomatch])
        }
    }
}

#Preview {
    ContentView()
}
