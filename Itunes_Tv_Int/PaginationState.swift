import Foundation

struct PaginationState {
    var searchText: String = ""
    var offset: Int = 0
    let limit: Int = 20
    var isLoading: Bool = false
    var canLoadMore: Bool = true

    mutating func reset(searchText: String) {
        self.searchText = searchText
        offset = 0
        canLoadMore = true
    }

    mutating func advance(by count: Int) {
        offset += count
        if count < limit {
            canLoadMore = false
        }
    }
}

