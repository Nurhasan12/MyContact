//
//  Contact.swift
//  MyContact
//
//  Created by Mac on 11/09/25.
//


import SwiftUI

struct Contact: Identifiable, Codable {
    var id: String = UUID().uuidString
    var name: String
    var fovorite: Bool = false
}
