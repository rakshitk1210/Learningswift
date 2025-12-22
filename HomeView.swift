import SwiftUI
private let store = NotesStore()


struct HomeView: View {
    @AppStorage("hasOnboarded") private var hasOnboarded = true
    
    // Temporary sample data (we’ll replace this with real storage later)
    @State private var notes: [Note] = []
    @State private var showNewNoteSheet = false
    @State private var noteToDelete: IndexSet? = nil
    
    var body: some View {
        VStack {
            if notes.isEmpty {
                ContentUnavailableView(
                    "No Notes Yet",
                    systemImage: "note.text",
                    description: Text("Tap + to create your first note.")
                )
            } else {
                List {
                    ForEach($notes) { $note in
                        NavigationLink {
                            NoteDetailView(note: $note)
                        } label: {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("\(note.emoji) \(note.title)")
                                    .font(.headline)
                                
                                
                                Text(note.body)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                    .lineLimit(1)
                                
                                Text(note.formattedLastModified)
                                    .font(.subheadline)
                                    .foregroundStyle(.tertiary)
                                
                            }
                            .padding(.vertical, 0)
                        }
                    }
                    .onDelete { indexSet in
                        noteToDelete = indexSet
                    }
                }
                .listStyle(.plain)
            }
        }
        .sheet(isPresented: $showNewNoteSheet) {
            NewNoteView { newNote in
                notes.insert(newNote, at: 0)
            }
        }
        
        .navigationTitle("Rakshit's Notes")
        .padding(.top,24)
        
        .onAppear {
            notes = store.load()
        }
        .onChange(of: notes) { _, newValue in
            store.save(newValue)
        }
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button("Reset") {
                    hasOnboarded = false
                }
            }
            
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    showNewNoteSheet = true
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
               .alert("Delete Note?", isPresented: .constant(noteToDelete != nil)) {
                   Button("Cancel", role: .cancel) {
                       noteToDelete = nil  // Clear it, don't delete
                   }
                   Button("Delete", role: .destructive) {
                       if let indexSet = noteToDelete {
                           notes.remove(atOffsets: indexSet)
                           noteToDelete = nil  // Clear after deleting
                       }
                   }
               }
                   message: {
                   Text("This note will be permanently deleted.")
                   }
    }}


#Preview {
    ContentView()
}

//  HomeView.swift
//  Learning swift
//
//  Created by Rakshit Keswani on 19/12/25.
//


