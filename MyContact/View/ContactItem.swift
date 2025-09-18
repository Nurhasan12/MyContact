//
//  ContactItem.swift
//  MyContact
//
//  Created by Mac on 11/09/25.
//



import SwiftUI

struct ContactItem: View {
    @Binding var contact: Contact
    
    var body: some View {
        HStack {
            Text(contact.name)
            Spacer()
            Image(systemName: contact.fovorite ? "heart.fill" : "heart")
                .onTapGesture {
                    contact.fovorite.toggle()
                    
                }
        }
    }
}

