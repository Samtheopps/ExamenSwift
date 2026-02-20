import SwiftUI

struct SettingsView: View {
    @Environment(\.dismiss) var dismiss
    @AppStorage("isOnboarding") var isOnboarding: Bool = true
    
    var body: some View {
        NavigationStack {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 20) {
                    GroupBox {
                        HStack(spacing: 16) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(
                                        LinearGradient(
                                            gradient: Gradient(colors: [
                                                Color("ColorBlueberryLight"),
                                                Color("ColorBlueberryDark")
                                            ]),
                                            startPoint: .top,
                                            endPoint: .bottom
                                        )
                                    )
                                    .frame(width: 60, height: 60)
                                
                                Image(systemName: "apple.logo")
                                    .font(.system(size: 30))
                                    .foregroundColor(.white)
                            }
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Fructus")
                                    .font(.title2)
                                    .fontWeight(.bold)
                                
                                Text("Most fruits are naturally low in fat, sodium, and calories. None have cholesterol. Fruits are sources of many essential nutrients, including potassium, dietary fiber, vitamins, and much more.")
                                    .font(.footnote)
                                    .foregroundColor(.secondary)
                                    .lineLimit(4)
                            }
                        }
                    } label: {
                        SettingsSectionLabel(title: "FRUCTUS", icon: "info.circle")
                    }
                    
                    GroupBox {
                        Toggle(isOn: $isOnboarding) {
                            HStack {
                                Text("Restart")
                                    .fontWeight(.semibold)
                                Spacer()
                            }
                        }
                        .tint(.blue)
                        
                        Text("If you wish, you can restart the application by toggling the switch in this box. That way it starts the onboarding process and you will see the welcome screen again.")
                            .font(.footnote)
                            .foregroundColor(.secondary)
                            .padding(.top, 8)
                    } label: {
                        SettingsSectionLabel(title: "CUSTOMIZATION", icon: "paintbrush")
                    }
                    
                    GroupBox {
                        SettingsRow(label: "Developer", value: "Ousmaal Sami")
                        Divider()
                        SettingsRow(label: "Designer", value: "Robert Petras")
                        Divider()
                        SettingsRow(label: "Compatibility", value: "iOS 14")
                        Divider()
                        SettingsRow(label: "Website", value: "SwiftUI Masterclass")
                        Divider()
                        SettingsRow(label: "Version", value: "1.0.0")
                    } label: {
                        SettingsSectionLabel(title: "APPLICATION", icon: "apps.iphone")
                    }
                }
                .padding()
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "xmark")
                            .font(.title3)
                            .foregroundColor(.primary)
                    }
                }
            }
        }
    }
}

struct SettingsSectionLabel: View {
    var title: String
    var icon: String
    
    var body: some View {
        HStack {
            Text(title)
                .font(.footnote)
                .fontWeight(.bold)
                .foregroundColor(.secondary)
            Spacer()
            Image(systemName: icon)
                .foregroundColor(.secondary)
        }
    }
}

struct SettingsRow: View {
    var label: String
    var value: String
    
    var body: some View {
        HStack {
            Text(label)
                .foregroundColor(.gray)
            Spacer()
            Text(value)
                .fontWeight(.semibold)
        }
    }
}

#Preview {
    SettingsView()
}
