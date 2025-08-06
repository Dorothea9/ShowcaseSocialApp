//
//  Date+.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 03/08/2025.
//

import Foundation

extension Date {
    var timeAgo: String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .full
        return formatter.localizedString(for: self, relativeTo: Date())
    }
}
