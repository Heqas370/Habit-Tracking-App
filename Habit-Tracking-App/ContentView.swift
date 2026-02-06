//
//  ContentView.swift
//  Habit-Tracking-App
//
//  Created by Adam Herman on 29/01/2026.
//

import SwiftUI

struct activity: Identifiable, Codable {
    var id = UUID()
    let name: String
    let type: String
    var isCompleted: Bool
}

@Observable
class ActivitiesData {
    var activities = [activity]() {
        didSet {
            if let encoded = try? JSONEncoder().encode(activities) {
                UserDefaults.standard.set(encoded, forKey: "activities")
            }
        }
    }

    var selectedActivity = [activity]() {
        didSet {
            if let encoded = try? JSONEncoder().encode(selectedActivity) {
                UserDefaults.standard.set(encoded, forKey: "selectedActivity")
            }
        }
    }

    init() {
        if let savedItems = UserDefaults.standard.data(forKey: "activities"),
           let decodedItems = try? JSONDecoder().decode([activity].self, from: savedItems) {
            activities = decodedItems
        } else {
            activities = []
        }

        if let savedSelected = UserDefaults.standard.data(forKey: "selectedActivity"),
           let decodedSelected = try? JSONDecoder().decode([activity].self, from: savedSelected) {
            selectedActivity = decodedSelected
        } else {
            selectedActivity = []
        }
    }
}

struct ContentView: View {
    
    @State private var activitiesData = ActivitiesData()
    
    var body: some View {
        NavigationStack{
            VStack() {
                Text("Track your habits performance")
                    .font(.headline)
                List {
                    ForEach(activitiesData.selectedActivity.indices, id: \.self) { index in
                        let activity = activitiesData.selectedActivity[index]
                        HStack{
                            Text(activity.name)
                                .foregroundStyle(.white)
                            Spacer()
                            Text(activity.type)
                                .foregroundStyle(.white)
                            Spacer()
                            Button(action: {
                                activitiesData.selectedActivity[index].isCompleted.toggle()
                            }) {
                                Image(systemName: activity.isCompleted ? "checkmark.square.fill" : "square")
                                    .foregroundColor(activity.isCompleted ? .green : .primary)
                                    .padding(5)
                                    .background(.white)
                                    .clipShape(RoundedRectangle(cornerRadius: 4))
                            }
                            .buttonStyle(.plain)
                        }
                        .padding(10)
                        .clipShape(Capsule())
                        .background(.gray)
                    }
                    .onDelete { indexSet in
                        for offset in indexSet.sorted(by: >) {
                            // Because we're iterating over indices, offset corresponds directly
                            activitiesData.selectedActivity.remove(at: offset)
                        }
                    }
                }
                Spacer()
                NavigationLink(destination: ActivitiesView(activities: activitiesData)) {
                    Text("Add new habit")
                        .foregroundStyle(.red)
                        .padding(10)
                        .overlay{
                            RoundedRectangle(cornerRadius: 25)
                                .stroke(Color.black, lineWidth: 2)
                        }
                }
            }
            .padding()
            .navigationTitle("Track habits")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                EditButton()
            }
        }
    }
}

#Preview {
    ContentView()
}
