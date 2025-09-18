//
//  ContactViewModel.swift
//  MyContact
//
//  Created by Mac on 11/09/25.
//

import Foundation

class ContactViewModel: ObservableObject {
    
    init() {
        getContact()
    }
    
    @Published var contacts: [Contact] = [] {
        didSet {
            saveContact()
        }
    }
    
    @Published var selectedContact: Contact? = nil

    // Menambah Data Contact
    func addContact(name: String) {
        var newContact = Contact(name: name)
        contacts.append(newContact)
    }
    
    func saveContact() {
        if let data = try? JSONEncoder().encode(contacts) {
            UserDefaults.standard.set(data, forKey: "contacts")
        }
    }
    
    //Mengambil Data Contact
    func getContact() {
        if let data = UserDefaults.standard.data(forKey: "contacts"),
            let storedContact = try? JSONDecoder().decode([Contact].self, from: data) {
            contacts = storedContact
        }
    }
}
