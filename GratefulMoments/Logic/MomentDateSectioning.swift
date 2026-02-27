//
//  MomentDateSectioning.swift
//  GratefulMoments
//
//  Created by Doppler on 27.02.2026.
//

import Foundation

enum DateSection : Hashable {
    case last7days
    case last30days
    case month(Date)
    case year(Int)
}

extension DateSection {
    var title: String {
        switch self {
        case .last7days:
            return "Previous 7 days"
        case .last30days:
            return "Previous 30 days"
        case .month(let date):
            let formatter = DateFormatter()
            formatter.dateFormat = "MMMM"
            return formatter.string(from: date)
        case .year(let year):
            return "\(year)"
        }
    }
}

func sortedSections(from dict: [DateSection : [Moment]]) -> [DateSection] {
    dict.keys.sorted { a, b in
        sectionOrder(a) > sectionOrder(b)
    }
}

func sectionOrder(_ dateSection: DateSection) -> Int {
    switch dateSection {
    case .last7days: return Int.max
    case .last30days: return Int.max - 1
    case .month(let date): return Int(date.timeIntervalSince1970)
    case .year(let year): return year
    }
}

func getDateSection(for date: Date, calendar: Calendar = .current) -> DateSection {
    let now = Date()
    
    let daysDiff = calendar.dateComponents([.day], from: date, to: now).day ?? 0
    
    if daysDiff < 7 {
        return .last7days
    } else if daysDiff < 30 {
        return .last30days
    } else {
        let momentYear = calendar.component(.year, from: date)
        let momentMonth = calendar.component(.month, from: date)
        let nowYear = calendar.component(.year, from: now)
        let nowMonth = calendar.component(.month, from: now)
        
        if momentYear == nowYear && momentMonth < nowMonth {
            let monthStart = calendar.date(from: DateComponents(year: momentYear, month: momentMonth))!
            return .month(monthStart)
        } else {
            return .year(momentYear)
        }
    }
}
