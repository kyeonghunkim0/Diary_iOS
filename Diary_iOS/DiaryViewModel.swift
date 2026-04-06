//
//  DiaryViewModel.swift
//  Diary_iOS
//
//  Created by 김경훈 on 4/6/26.
//

import Foundation
import Observation


@Observable
class DiaryViewModel {
    var diaries: [Diary] = []
    
    func fetchDiaries() async {
        guard let url = URL(string: "http://127.0.0.1:8000/diaries") else { return }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            
            let decodedResponse = try JSONDecoder().decode(DiaryResponse.self, from: data)
            print("Response: \(decodedResponse)")
            
            self.diaries = decodedResponse.diaries
        } catch  {
            print("Failed to fetch diaries: \(error.localizedDescription)")
        }
    }
}
