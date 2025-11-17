//
//  ContentView.swift
//  MoonShot
//
//  Created by Himakanteswar K on 27/05/25.
//

import SwiftUI

struct ContentView: View {
    let astronuts:[String : Astronaut] = Bundle.main.decode("astronauts.json")
    let mission :[Mission] = Bundle.main.decode("mission.json")
    let columns = [
        GridItem(.adaptive(minimum: 150))
    ]
    var body: some View {
        NavigationStack{
            ScrollView{
                LazyVGrid(columns: columns){
                    ForEach(mission){mission in
                        NavigationLink {
                            MissionView(mission: mission)
                        }label:{
                            VStack{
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
            .navigationTitle("Mission Shot")
            .background(.darkBackground)
        }
        .preferredColorScheme(.dark)
    }
}

/*
 struct ContentView: View {
     let astronuts:[String : Astronaut] = Bundle.main.decode("astronauts.json")
     let mission :[Mission] = Bundle.main.decode("mission.json")
     let columns = [
         GridItem(.adaptive(minimum: 150))
     ]
     var body: some View {
         NavigationStack{
             ScrollView{
                 LazyVGrid(columns: columns){
                     ForEach(mission){mission in
                         NavigationLink(value: mission) {
                             VStack {
                                 Image(systemName: mission.image)
                                     .resizable()
                                     .scaledToFit()
                                     .frame(width: 100, height: 100)
                                     .padding()
                                 VStack {
                                     Text(mission.displayName)
                                         .font(.headline)
                                         .foregroundStyle(.white)
                                     Text(mission.formattedDate)
                                         .font(.caption)
                                         .foregroundStyle(.white.opacity(0.5))
                                 }
                                 .padding(.vertical)
                                 .frame(maxWidth: .infinity)
                                 .background(.lightBackground)
                             }
                             .clipShape(RoundedRectangle(cornerRadius: 10))
                             .overlay(
                                 RoundedRectangle(cornerRadius: 10)
                                     .stroke(.lightBackground)
                             )
                         }
                         
                     }
                 }
                 .padding([.horizontal, .bottom])
             }
             .navigationTitle("Mission Shot")
             .background(.darkBackground)
         }
         .navigationDestination(for: Mission.self, destination: { mission in
             MissionView(mission: mission)
         })
         .preferredColorScheme(.dark)
     }
 }

 #Preview {
     ContentView()
 }

 */

#Preview {
    ContentView()
}
