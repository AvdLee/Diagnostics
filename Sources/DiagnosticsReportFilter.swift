//
//  DiagnosticsReportFilter.swift
//  Diagnostics
//
//  Created by Antoine van der Lee on 10/12/2019.
//  Copyright © 2019 Antoine van der Lee. All rights reserved.
//

import Foundation

public protocol DiagnosticsReportFilter {
    /// Filters the input `Diagnostics` value. Can be used to remove sensitive data.
    /// - Parameter diagnostics: The `Diagnostics` value to use for input in the filter.
    /// Returns: Any type of `Diagnostics` but possibly filtered.
    static func filter(_ diagnostics: Diagnostics) -> Diagnostics

    /// Filters a piece of text anywhere in the report: text chapters, dictionary values and the Session Logs
    /// (log messages, prefixes, session titles and metadata). Use it for values that can show up in any chapter,
    /// like file paths. Runs after `filter(_:)` and returns the text unchanged by default.
    /// - Parameter text: The text to filter.
    /// Returns: The text, possibly filtered.
    static func filter(text: String) -> String
}

public extension DiagnosticsReportFilter {
    static func filter(_ diagnostics: Diagnostics) -> Diagnostics {
        diagnostics
    }

    static func filter(text: String) -> String {
        text
    }
}
