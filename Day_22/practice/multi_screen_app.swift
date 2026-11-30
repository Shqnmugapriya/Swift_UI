import SwiftUI
import Foundation

struct MultiScreenAppView: View {
    @State private var name = "Student"
    @State private var notifications = true

    var body: some View {
        TabView {
            NavigationStack {
                List {
                    NavigationLink("SwiftUI Course") {
                        Text("Learn SwiftUI step by step")
                            .navigationTitle("Course Details")
                    }

                    Text("Welcome, \(name)!")
                }
                .navigationTitle("Home")
            }
            .tabItem {
                Label("Home", systemImage: "house")
            }

            NavigationStack {
                Day22ProfileView(name: $name)
            }
            .tabItem {
                Label("Profile", systemImage: "person")
            }

            NavigationStack {
                Form {
                    Toggle("Notifications",
                           isOn: $notifications)
                }
                .navigationTitle("Settings")
            }
            .tabItem {
                Label("Settings", systemImage: "gearshape")
            }
        }
    }
}

struct Day22ProfileView: View {
    @Binding var name: String
    @State private var showEdit = false
    @State private var showSaved = false
    @State private var didSave = false

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "person.circle.fill")
                .font(.system(size: 80))
                .foregroundStyle(.blue)

            Text(name)
                .font(.title)

            Button("Edit Profile") {
                showEdit = true
            }
            .buttonStyle(.borderedProminent)
        }
        .navigationTitle("Profile")
        .sheet(isPresented: $showEdit, onDismiss: {
            if didSave {
                didSave = false
                showSaved = true
            }
        }) {
            Day22EditProfileView(name: $name, onSave: {
                didSave = true
            })
        }
        .alert("Profile updated", isPresented: $showSaved) {
            Button("OK", role: .cancel) { }
        }
    }
}

struct Day22EditProfileView: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var name: String

    let onSave: () -> Void

    @State private var draft = ""

    var body: some View {
        NavigationStack {
            Form {
                TextField("Name", text: $draft)

                Button("Save") {
                    name = draft.trimmingCharacters(
                        in: .whitespacesAndNewlines
                    )
                    dismiss()
                    onSave()
                }
                .disabled(
                    draft.trimmingCharacters(
                        in: .whitespacesAndNewlines
                    ).isEmpty
                )
            }
            .navigationTitle("Edit Profile")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
            .onAppear {
                draft = name
            }
        }
    }
}

#Preview {
    MultiScreenAppView()
}