//
//  AddActivityView.swift
//  Habit-Tracking-App
//
//  Created by Adam Herman on 29/01/2026.
//

import Foundation
import SwiftUI



struct AddActivityView: View {
    @Environment(\.dismiss) var dismiss
    @State private var name: String = ""
    @State private var type: String = "Sport"
    let activities: ActivitiesData
    
    var types: [String] = ["Musik", "Sport", "Work", "Study"]
    
    var body: some View {
        NavigationStack{
            List{
                TextField("Insert activity name", text: $name)
                Picker("Choose type of activity", selection: $type){
                    ForEach(types, id: \.self){
                        Text($0)
                    }
                }
            }
            .navigationTitle("Add new activity")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                Button("Save"){
                    let item = activity(name: name, type: type, isCompleted: false)
                    activities.activities.append(item)
                    dismiss()
                }
            }
        }
    }
}


#Preview {
    AddActivityView(activities: ActivitiesData())
}
