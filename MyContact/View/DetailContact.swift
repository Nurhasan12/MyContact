//
//  DetailContact.swift
//  MyContact
//
//  Created by Mac on 11/09/25.
//


import SwiftUI

struct DetailContact: View {
    @Binding var contact : Contact
    var body: some View {
        ContactItem(contact: $contact)
            .padding(20)
    }
}