//
//  mission.swift
//  MoonShot
//
//  Created by Himakanteswar K on 28/05/25.
//

import Foundation

struct Mission:Codable,Identifiable,Hashable{
    
    struct CrewRole : Codable,Hashable{
        let name :String
        let role :String
    }
    
    let id :Int
    let launchDate : Date?
    let crew : [CrewRole]
    let description:String
    
    var displayName :String{
        "Apollo \(id)"
    }
    var image:String{
        "airplane"
    }
    var formattedDate:String{
        launchDate?.formatted(date: .abbreviated, time: .omitted) ?? "N/A"
    }
}
