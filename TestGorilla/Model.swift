//
//  Untitled.swift
//  TestGorilla
//
//  Created by RajayGoms on 8/14/25.
//

import Foundation
@MainActor
struct ChatModel: Identifiable {
    let id = UUID()
    let message: [String]
  
    static let chatMessages = [""]
}
