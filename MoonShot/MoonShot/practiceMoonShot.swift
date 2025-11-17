//
//  practiceMoonShot.swift
//  MoonShot
//
//  Created by Himakanteswar K on 05/08/25.
//

import SwiftUI

struct practiceMoonShot: View {
    @State private var path = NavigationPath()
    let astronauts: [String: Astronaut] = Bundle.main.decode("astronauts.json")
    let mission: [Mission] = Bundle.main.decode("mission.json")
    var column = [GridItem(.adaptive(minimum: 150))]

    var body: some View {
        NavigationStack(path: $path) {
            ScrollView {
                LazyVGrid(columns: column) {
                    ForEach(mission) { mission in
                        NavigationLink(value: mission) {
                            VStack {
                                Image(systemName: mission.image)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 100, height: 100)
                                    .padding()
                                VStack{
                                    Text(mission.displayName)
                                        .font(.headline)
                                        .foregroundStyle(.white)
                                    Text(mission.formattedDate)
                                        .font(.caption)
                                        .foregroundStyle(.white.opacity(0.5))
                                }
                                .padding(.vertical)
                                .frame(maxWidth:.infinity)
                                .background(.lightBackground)
                            }
                            .clipShape(.rect(cornerRadius: 10))
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(.lightBackground)
                            )
                        }
                    }
                }
                .padding([.horizontal, .bottom])
            }
            .navigationDestination(for: Mission.self) { mission in
                MissionView(mission: mission)
            }
        }
    }
}
#Preview {
    practiceMoonShot()
}
