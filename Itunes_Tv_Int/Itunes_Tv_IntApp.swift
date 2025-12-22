//
//  Itunes_Tv_IntApp.swift
//  Itunes_Tv_Int
//
//  Created by Júlia Salom Colombás on 10/12/25.
//

import SwiftUI

@main
struct Itunes_Tv_IntApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView().environment(ItunesStore())
        }
    }
}
