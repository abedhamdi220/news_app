part of 'bookmark_cubit.dart';

class BookmarkState extends Equatable {
  const BookmarkState({
    this.bookmarksStatus = RequestStatusEnum.loading,
    this.bookmarks = const [],
    this.searchQuery = "",
    this.errorMessage,
  });

  BookmarkState copyWith({
    RequestStatusEnum? bookmarksStatus,
    List<BookmarkModel>? bookmarks,
    String? errorMessage,
    String? searchQuery,
  }) {
    return BookmarkState(
      bookmarksStatus: bookmarksStatus ?? this.bookmarksStatus,
      bookmarks: bookmarks ?? this.bookmarks,
      searchQuery: searchQuery ?? this.searchQuery,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  final RequestStatusEnum bookmarksStatus;
  final List<BookmarkModel> bookmarks;
  final String? errorMessage;
  final String searchQuery;

  @override
  // TODO: implement props
  List<Object?> get props => [
    bookmarksStatus,
    bookmarks,
    errorMessage,
    searchQuery,
  ];
}
