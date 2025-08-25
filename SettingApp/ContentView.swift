//
//  ContentView.swift
//  SettingApp
//
//  Created by Mariam Joglidze on 25.08.25.
//

import SwiftUI

// MARK: - Model
struct SettingItem: Identifiable {
    let id = UUID()
    var name: String
    var isOn: Bool
}

// MARK: - View
struct SettingsListView: View {
    @State private var settings: [SettingItem] = [
        SettingItem(name: "Wi-Fi", isOn: false),
        SettingItem(name: "Storage", isOn: true),
        SettingItem(name: "Mobile data", isOn: false),
        SettingItem(name: "Bluetooth", isOn: true),
        SettingItem(name: "Notifications", isOn: false)
    ]
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(settings.indices, id: \.self) { index in
                    HStack {
                        Text(settings[index].name)
                        Spacer()
                        Toggle("", isOn: Binding(
                            get: { settings[index].isOn },
                            set: { newValue in
                                settings[index].isOn = newValue
                            }
                        ))
                        .labelsHidden()
                    }
                }
            }
            .navigationTitle("Settings")
        }
    }
}

#Preview {
    SettingsListView()
}
