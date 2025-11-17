//
//  ImageResizing.swift
//  MoonShot
//
//  Created by Himakanteswar K on 27/05/25.
//

import SwiftUI

struct ImageResizing: View {
    
    let layout = [
        GridItem(.fixed(80)),
        GridItem(.fixed(80))
    ]
    var body: some View {
        ScrollView{
            LazyVGrid(columns: layout){
                ForEach(0..<100){
                    Text("Item \($0)")
                }
            }
        }
    }
}

#Preview {
    ImageResizing()
}
