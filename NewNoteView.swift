import SwiftUI
import PhotosUI
import UIKit

struct NewNoteView: View {
    let maxChracters = 500
    let onSave: (Note) -> Void
    
    @Environment(\.dismiss) private var dismiss
    @State private var title = ""
    @State private var bodyText = ""
    @State private var selectedPhoto: PhotosPickerItem? = nil
    @State private var selectedImageData: Data? = nil
    @State private var selectedEmoji = "📝" 
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Title", text: $title)
                HStack {
//                    Text("Emoji")
//                        .foregroundStyle(.secondary)
                    
//                    Spacer()
                    
                    ForEach(["📝", "💡", "🎯", "✅", "🔥", "💭","💙"], id: \.self) { emoji in
                        Button(emoji) {
                            selectedEmoji = emoji
                        }
                        .buttonStyle(.plain)
                        .font(.title2)
                        .opacity(selectedEmoji == emoji ? 1.0 : 0.3)
                        .frame(maxWidth: .infinity)
                    }
                }
                
                TextEditor(text: $bodyText)
                    .frame(minHeight: 200)
                    .onChange(of: bodyText){
                        oldValue, newValue in
                        if newValue.count > maxChracters {
                            bodyText = String(newValue.prefix(maxChracters))
                        }
                    }
                
                if !bodyText.isEmpty {
                    
                    HStack (spacing:12){
                        
                        Text("\(bodyText.count) characters")
                            .font(.caption)
                            .foregroundStyle(bodyText.count>500 ? .red : .secondary)
                        
                        Text("•")
                            .foregroundStyle(.secondary)
                        
                        Text("\(bodyText.split(separator: " ").count) words")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        
                    }
                    
                    
                }
                
                
                
                PhotosPicker(selection: $selectedPhoto, matching: .images) {
                    Label("Add Photo", systemImage: "photo")
                }
                .onChange(of: selectedPhoto) { _, newItem in
                    Task {
                        selectedImageData = try? await newItem?.loadTransferable(type: Data.self)
                    }
                }
                
                if let data = selectedImageData, let uiImage = UIImage(data: data) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFit()
                        .frame(maxHeight: 200)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
            
            .navigationTitle("What's on your mind")
            //            .padding(.vertical,24)
            
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Save") {
                        let newNote = Note(
                            title: title,
                            body: bodyText,
                            imageData: selectedImageData,
                            emoji: selectedEmoji  // Pass it directly!
                        )
                        
                        
                        
                        onSave(newNote)
                        dismiss()
                    }
                    .disabled(title.isEmpty && bodyText.isEmpty)
                    
                }
            }
        }
    }
}


#Preview {
    NewNoteView { note in
        print("Preview saved: \(note.title)")
    }
}
//
//  NewNoteView.swift
//  Learning swift
//
//  Created by Rakshit Keswani on 19/12/25.
//

