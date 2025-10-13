//
//  HomeScreen.swift
//  Crest
//
//  Created by Martin Gabillet on 04/10/2025.
//

import SwiftUI

struct HomeScreen: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 20) {
                    Text("home_screen_intro")
                        .font(.clashDisplayLight(size: 16))
                        .multilineTextAlignment(.center)
                }
            }
            .foregroundStyle(.white)
            .background(Color(.background))
            .toolbar {
                if #available(iOS 26.0, *) {
                    ToolbarItem(placement: .topBarLeading) {
                        Text("home_screen_title")
                            .font(.clashDisplayBold(size: 40))
                            .fixedSize(horizontal: true, vertical: false)
                    }
                    .sharedBackgroundVisibility(.hidden)
                    
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            
                        } label: {
                            Image(systemName: "plus")
                        }
                    }
                } else {
                    ToolbarItem(placement: .topBarLeading) {
                        Text("home_screen_title")
                    }
                    
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            
                        } label: {
                            Circle()
                        }
                    }
                }
            }
        }
    }
}

enum HomeSection: String, Identifiable, CaseIterable {
    case mainGoals, sideQuests
    
    var id: String { self.rawValue }
    
    var title: LocalizedStringResource {
        switch self {
        case .mainGoals: return "home_section_main_goals_title"
        case .sideQuests: return "home_section_side_quests_title"
        }
    }
}

#Preview {
    HomeScreen()
}
