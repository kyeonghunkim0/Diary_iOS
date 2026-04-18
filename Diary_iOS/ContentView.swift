//
//  ContentView.swift
//  Diary_iOS
//
//  Created by 김경훈 on 4/6/26.
//

import SwiftUI

struct ContentView: View {
    
    @State private var viewModel = DiaryViewModel()
    
    @State private var showWritingSheet: Bool = false
    
    var body: some View {
        NavigationStack {
            List(viewModel.diaries) { diary in
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text(diary.emotion)
                            .font(.title)
                        
                        Text(diary.date)
                            .font(.subheadline)
                            .foregroundStyle(.gray)
                        
                        Spacer()
                        
                        Text(diary.writer)
                            .font(.caption)
                            .fontWeight(.bold)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color.blue.opacity(0.1))
                            .cornerRadius(8)
                    }
                    
                    Text(diary.content)
                        .font(.body)
                        .multilineTextAlignment(.leading)
                }
                .padding(.vertical, 4)
            }
            .navigationTitle("나의 한 줄 회고 📖")
            .task {
                await viewModel.fetchDiaries()
            }
            .refreshable {
                await viewModel.fetchDiaries()
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showWritingSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showWritingSheet) {
                WriteDiaryView(viewModel: viewModel)
            }
        }
    }
}

#Preview {
    ContentView()
}
