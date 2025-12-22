import Foundation

struct Note: Identifiable, Codable, Equatable {
    let id: UUID
    var title: String
    var body: String
    var createdAt: Date
    var lastModified: Date
    var imageData: Data? = nil
    var emoji: String = "📝"
    
    

    init(title: String, body: String, imageData: Data? = nil, emoji: String = "📝") {
        self.id = UUID()
        self.title = title
        self.body = body
        let now = Date()
        self.createdAt = now
        self.lastModified = now
        self.imageData = imageData
        self.emoji = emoji  // Add this!
    }
    
    var formattedLastModified: String {
        let calendar = Calendar.current

        if calendar.isDateInToday(lastModified) {
            return "Today"
        }

        let formatter = DateFormatter()
        formatter.dateFormat = "d MMM yyyy"
        return formatter.string(from: lastModified)
    }

}

//  Note.swift
//  Learning swift
//
//  Created by Rakshit Keswani on 19/12/25.
//

