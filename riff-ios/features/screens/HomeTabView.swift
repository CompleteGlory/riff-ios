//
//  ContentView.swift
//  riff-ios
//
//  Created by Magd on 07/02/2026.
//
  
import SwiftUI

struct HomeTabView: View {
    var body: some View {
        
        TabView{
            FeedView().tabItem{
                Image(systemName: "house")
                Text("Home")
            }
            SearchView().tabItem{
                Image(systemName: "magnifyingglass")
                Text("Search")
            }
            NotificationsView().tabItem{
                Image(systemName: "bell")
                Text("Notifications")
            }
            ProfileView().tabItem{
                Image(systemName: "person")
                Text("Profile")
            }
        }.accentColor(Color("riffPrimary"))
    }
}

#Preview {
    HomeTabView()
}
