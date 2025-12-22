import SwiftUI

struct NoteDetailView: View {
    @Binding var note: Note
    @State private var isEditing = false

    var body: some View {
        Form {
            if isEditing {
                TextField("Title", text: $note.title)
                TextEditor(text: $note.body)
                    .frame(minHeight: 400)
                if let data = note.imageData,
                   let uiImage = UIImage(data: data) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: .infinity)
                        .cornerRadius(16)
                    .padding(.top, 12)}
            } else {
                VStack(alignment: .leading, spacing: 48) {
                    
                    VStack(alignment: .leading, spacing: 8){
                        Text(note.title)
                            .font(.largeTitle)
                            .fontWeight(.bold)
                        
                        Text("Last edited: \(note.formattedLastModified)")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }

//                    Divider()

                    Text(note.body)
                        .font(.body)
                    
                    if let data = note.imageData,
                       let uiImage = UIImage(data: data) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: .infinity)
                            .cornerRadius(16)
                        .padding(.top, 12)}
                }
                .padding()
                
//                Text(note.title)
//                    .font(.largeTitle)
//                    .fontWeight(.bold)
//
//                Text(note.body)
//                    .font(.body)
//                
//                Text ("Last modified: \(note.formattedLastModified)")
//                    .font(.body)
//                    .foregroundColor(.secondary)
            }
        }
        .navigationTitle("Note")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            Button(isEditing ? "Done" : "Edit") {
                isEditing.toggle()
            }
        }
    }
}

#Preview {
   ContentView()
}

//  NoteDetailView.swift
//  Learning swift
//
//  Created by Rakshit Keswani on 19/12/25.
//

