import Foundation

final class NotesStore {
    private let key = "saved_notes_v1"

    func load() -> [Note] {
        guard let data = UserDefaults.standard.data(forKey: key) else { return [] }

        do {
            return try JSONDecoder().decode([Note].self, from: data)
        } catch {
            print("Failed to load notes:", error)
            return []
        }
    }

    func save(_ notes: [Note]) {
        do {
            let data = try JSONEncoder().encode(notes)
            UserDefaults.standard.set(data, forKey: key)
        } catch {
            print("Failed to save notes:", error)
        }
    }
}

//  NoteStore.swift
//  Learning swift
//
//  Created by Rakshit Keswani on 19/12/25.
//

