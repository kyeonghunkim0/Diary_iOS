//
//  Diary.swift
//  Diary_iOS
//
//  Created by 김경훈 on 4/6/26.
//

import Foundation


struct Diary: Identifiable, Codable {
    let id: Int
    let writer: String
    let date: String
    let emotion: String
    let content: String
}


struct DiaryResponse: Codable {
    let resultCode: Int
    let message: String
    let total_count: Int
    let diaries: [Diary]
}
