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
    
    let serverURL: String = "http://127.0.0.1:8000/diaries"
    
    /// Get Diarys
    func fetchDiaries() async {
        guard let url = URL(string: serverURL) else { return }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            
            let decodedResponse = try JSONDecoder().decode(DiaryResponse.self, from: data)
            print("Response: \(decodedResponse)")
            
            self.diaries = decodedResponse.diaries
        } catch  {
            print("Failed to fetch diaries: \(error.localizedDescription)")
        }
    }
    
    func addDiary(writer: String, emotion: String, content: String) async -> Bool {
        guard let url = URL(string: serverURL) else { return false }
        
        let newDiaryData: [String : String] = [
            "writer": writer,
            "date": Date().formatted(), // Convert current date to string
            "emotion": emotion,
            "content": content
        ]
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        do {
            request.httpBody = try JSONSerialization.data(withJSONObject: newDiaryData)
            
            let (_, response) = try await URLSession.shared.data(for: request)
            
            if let httpResponse = response as? HTTPURLResponse,
                (200...299) ~= httpResponse.statusCode {
                print("Diary add success!")
                await fetchDiaries()
                return true
            } else {
                print("Failed to add diary")
                return false
            }
        } catch {
            print("Failed to add diary: \(error.localizedDescription)")
        }
        
        return false
    }
}
