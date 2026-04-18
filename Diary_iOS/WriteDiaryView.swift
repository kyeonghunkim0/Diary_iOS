//
//  WriteDiaryView.swift
//  Diary_iOS
//
//  Created by 김경훈 on 4/18/26.
//

import SwiftUI

struct WriteDiaryView: View {
    @Environment(\.dismiss) var dismiss
    var viewModel: DiaryViewModel
    
    @State private var writer = ""
    @State private var content = ""
    @State private var selectedEmotion = "😊"
    
    let emotions = ["😊", "😢", "🔥", "🤣", "😴"]
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Information") {
                    TextField("Writer", text: $writer)
                }
                
                Section("Today's emotion") {
                    Picker("Emotion", selection: $selectedEmotion) {
                        ForEach(emotions, id: \.self) { emotion in
                            Text(emotion).tag(emotion)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                
                Section("Content") {
                    TextEditor(text: $content)
                        .frame(height: 150)
                }
            }
            .navigationTitle("Write new diary")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") { dismiss() }
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Add") {
                        Task {
                            let success = await viewModel.addDiary(
                                writer: writer,
                                emotion: selectedEmotion,
                                content: content
                            )
                            
                            if success { dismiss() }
                        }
                    }
                    .disabled(writer.isEmpty || content.isEmpty)
                }
            }
        }
    }
}
