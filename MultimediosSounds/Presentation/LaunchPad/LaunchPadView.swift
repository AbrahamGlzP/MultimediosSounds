//
//  LaunchPadView.swift
//  MultimediosSounds
//
//  Created by Abraham Gonzalez Puga on 01/03/26.
//

import SwiftUI

struct LaunchPadView: View {
    
    @State private var viewModel: LaunchPadViewModel
    
    init(viewModel: LaunchPadViewModel) {
        self.viewModel = viewModel
    }
    
    let columns: [GridItem] = Array(repeating: GridItem(.flexible(), spacing: .zero), count: 4)
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: .zero) {
                    ForEach(viewModel.padItems, id: \.uuid) { padItem in
                        PadItemView(padItem: padItem) {
                            viewModel.playMedia(padItem)
                        }
                    }
                }
            }
            .onAppear {
                viewModel.getPadItems()
            }
            .navigationTitle("Multimedios Sounds")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Image("Multimedios_Television")
                        .resizable()
                            .frame(width: 30, height: 30)
                }
            }
        }
    }
}

struct PadItemView: View {
    var padItem: PadItem
    var onTap: () -> Void
    
    var body: some View {
        Color.random
            .aspectRatio(1, contentMode: .fit)
            .overlay(
                Text(padItem.title)
                    .foregroundStyle(.white)
                    .bold()
                    .lineLimit(2)
                    .padding(4)
            )
            .onTapGesture {
                onTap()
            }
    }
}

extension Color {
    static var random: Self {
        .init(red: .random(in: 0...1), green: .random(in: 0...1), blue: .random(in: 0...1))
    }
}
