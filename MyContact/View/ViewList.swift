//
//  ViewList.swift
//  MyContact
//
//  Created by Mac on 11/09/25.
//


import SwiftUI

// TODO: 1. Add .sheet modifier
// TODO: 2. Declaring new @State variable
// TODO: 3. Add onTapGesture modifier
// TODO: 4. Add logic to get the Binding variable of Contact

struct ViewList: View {
    @StateObject var viewModel: ContactViewModel = ContactViewModel()
    @State var showPopup: Bool = false
    @State var name: String = ""
    var body: some View {
        NavigationView {
            List {
                ForEach($viewModel.contacts) { $contact in
                    
                    ContactItem(contact: $contact)
                        .contentShape(Rectangle())
                        .onTapGesture {
                            viewModel.selectedContact = contact
                        }
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Add") {
                        showPopup = true
                    }
                }
            }
            .sheet(item: $viewModel.selectedContact) { selectedContact in
                // OPTIONAL CHAINING -> Untuk mengecek apakah variable bernilai nil. e.g: if let & guard let
                
                if let contactIndex = viewModel.contacts.firstIndex(where: { $0.id == selectedContact.id }) {
                    DetailContact(contact: $viewModel.contacts[contactIndex])
                        .presentationDetents([.medium, .large, .fraction(0.2)])
                        .presentationDragIndicator(.visible)
                }
            }
            .alert("Add Contact", isPresented: $showPopup, actions: {
                TextField(text: $name) {}
                Button("Submit") {
                    viewModel.addContact(name: name)
                }
                Button("Cancel") {}
            })
            .navigationTitle("Contacts")
        }
    }
}

#Preview {
    ViewList()
}
