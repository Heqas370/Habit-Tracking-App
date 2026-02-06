//
//  Activities.swift
//  Habit-Tracking-App
//
//  Created by Adam Herman on 29/01/2026.
//

import Foundation
import SwiftUI
import Observation


struct ActivitiesView: View {
    
    let activities: ActivitiesData
    @State private var createActivty = false
    
    var body: some View{
        VStack(alignment: .center, spacing: 20){
                Text("Choose your activity")
                .font(.title)
            List{
                ForEach(activities.activities) { activity in
                    Button(action: {
                        activities.selectedActivity.append(activity)
                    }) {
                        ActivitiesRow(activity: activity)
                    }
                    .buttonStyle(.plain)
                }
                .onDelete{ indexSet in
                    removeItems(from: activities.activities, at: indexSet)
                }
            }
            Spacer()
            Button("Add new activity"){
                createActivty.toggle()
            }
        }.sheet(isPresented: $createActivty){
            AddActivityView(activities: activities)
        }
        
    }
    
    func removeItems(from source: [activity], at offsets: IndexSet){
        for index in offsets {
            let item = source[index]
            activities.activities.removeAll(where: { $0.id == item.id })
        }
    }
}


struct ActivitiesRow: View {
    
    let activity: activity
    
    var body: some View {
        HStack() {
            VStack(alignment: .leading) {
                Text(activity.name)
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundStyle(.black)
            }
            Spacer()
            
            VStack(alignment: .trailing){
                Text(activity.type)
                    .font(.headline)
                    .foregroundStyle(.orange)
            }
            .padding()
        }
        .padding(.horizontal, 25)
        .clipShape(.rect)
        .padding(.horizontal, 20)
    }
}


#Preview {
    
    var activities = ActivitiesData()

    ActivitiesView(activities: activities)
}

