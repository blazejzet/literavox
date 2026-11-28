//
//  BookmarksStorage.swift
//  LocalAudioBooksPlayer
//
//  In-track bookmarks (§13 carry-over feature: "model exists; UI is commented out").
//  Bookmarks are stored as absolute positions in seconds from the start of the whole
//  book, keyed by the stable book id, so they survive re-scans and track re-ordering.
//

import Foundation

final class BookmarksStorage {

    private let key = "bookmarks_v1"
    private var store: [String: [Int]]

    init() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([String: [Int]].self, from: data) {
            store = decoded
        } else {
            store = [:]
        }
    }

    /// Bookmarks for a book, in ascending order (seconds from the start of the book).
    func bookmarks(for bookId: String) -> [Int] {
        (store[bookId] ?? []).sorted()
    }

    func add(_ seconds: Int, for bookId: String) {
        var list = store[bookId] ?? []
        // Ignore near-duplicates so repeated taps don't pile up.
        guard !list.contains(where: { abs($0 - seconds) < 2 }) else { return }
        list.append(seconds)
        store[bookId] = list.sorted()
        persist()
    }

    func remove(_ seconds: Int, for bookId: String) {
        guard var list = store[bookId] else { return }
        list.removeAll { abs($0 - seconds) < 2 }
        store[bookId] = list.isEmpty ? nil : list
        persist()
    }

    func removeAll(for bookId: String) {
        store[bookId] = nil
        persist()
    }

    private func persist() {
        if let data = try? JSONEncoder().encode(store) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
}
