//
//  String+Extension.swift
//  LeagueDemo
//
//  Created by Johann Petzold on 02/04/2026.
//

import Foundation

extension String {
    public func localized(_ args: CVarArg...) -> String {
        let localizedText = NSLocalizedString(self, comment: "")
        
        return .init(format: localizedText, args)
    }
}
