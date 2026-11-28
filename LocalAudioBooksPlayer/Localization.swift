//
//  Localization.swift
//  LocalAudioBooksPlayer
//
//  Centralized EN/PL strings (NFR §12: "remove hardcoded mixed-language strings").
//
//  The original sprinkled stray Polish ("Ukończona", "Ulubiona", "Koniec audiobooka")
//  through the views. This table keeps every user-facing string in one place and
//  resolves it for the current device language. When the project is next opened in
//  Xcode this can be migrated to a String Catalog (.xcstrings) verbatim — the keys
//  are already stable.
//

import Foundation
import SwiftUI

enum AppLanguage {
    case en, pl

    static var current: AppLanguage {
        let code = (Locale.preferredLanguages.first ?? "en").prefix(2).lowercased()
        return code == "pl" ? .pl : .en
    }
}

/// Lightweight localization lookup. Usage: `L.t(.finished)` or `Text(L.t(.finished))`.
enum L {

    enum Key: String {
        case search
        case allLibraries
        case addingBooks
        case continueListening
        case allInThisLibrary
        case addLibraryPrompt
        case addBooksPrompt
        case finished
        case favourite
        case onlyFavourites
        case onlyFinished
        case loadingTracks
        case missingTracks
        case noBooksTitle
        case noBooksSubtitle
        case close
        case bookmarkAdded
        case addBookmark
        case bookmarks
        case deleteAllBookmarks
        case markFinished
        case markFavourite
    }

    private static let table: [AppLanguage: [Key: String]] = [
        .en: [
            .search: "Search...",
            .allLibraries: "All book libraries",
            .addingBooks: "Adding books",
            .continueListening: "Continue listening...",
            .allInThisLibrary: "All in this library",
            .addLibraryPrompt: "Add some library to the app!",
            .addBooksPrompt: "Add some books to the selected library!",
            .finished: "Finished",
            .favourite: "Favourite",
            .onlyFavourites: "Favourites only",
            .onlyFinished: "Finished only",
            .loadingTracks: "Loading tracks",
            .missingTracks: "Missing tracks",
            .noBooksTitle: "There are no books in this library.",
            .noBooksSubtitle: "Please mind the folder structure in the selected library folder.",
            .close: "Close",
            .bookmarkAdded: "Bookmark added",
            .addBookmark: "Add bookmark",
            .bookmarks: "Bookmarks",
            .deleteAllBookmarks: "Delete all bookmarks",
            .markFinished: "Mark as finished",
            .markFavourite: "Mark as favourite",
        ],
        .pl: [
            .search: "Szukaj...",
            .allLibraries: "Wszystkie biblioteki",
            .addingBooks: "Dodaj książki",
            .continueListening: "Słuchaj dalej...",
            .allInThisLibrary: "Wszystko w tej bibliotece",
            .addLibraryPrompt: "Dodaj jakąś bibliotekę do aplikacji!",
            .addBooksPrompt: "Dodaj książki do wybranej biblioteki!",
            .finished: "Ukończona",
            .favourite: "Ulubiona",
            .onlyFavourites: "Tylko ulubione",
            .onlyFinished: "Tylko ukończone",
            .loadingTracks: "Wczytywanie ścieżek",
            .missingTracks: "Brak ścieżek",
            .noBooksTitle: "W tej bibliotece nie ma żadnych książek.",
            .noBooksSubtitle: "Zwróć uwagę na strukturę folderów w wybranej bibliotece.",
            .close: "Zamknij",
            .bookmarkAdded: "Dodano zakładkę",
            .addBookmark: "Dodaj zakładkę",
            .bookmarks: "Zakładki",
            .deleteAllBookmarks: "Usuń wszystkie zakładki",
            .markFinished: "Oznacz jako ukończoną",
            .markFavourite: "Oznacz jako ulubioną",
        ],
    ]

    static func t(_ key: Key) -> String {
        table[AppLanguage.current]?[key] ?? table[.en]?[key] ?? key.rawValue
    }
}
