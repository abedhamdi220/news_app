import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/enums/request_status_enum.dart';
import '../../../core/models/bookmark_model.dart';
import '../../home/models/news_article_model.dart';
import '../data/bookmark_repository.dart';

part 'bookmark_state.dart';

class BookmarkCubit extends Cubit<BookmarkState> {
  BookmarkCubit() : super(BookmarkState()) {
    loadBookmarks();
  }

  final BookmarkRepository _repository = BookmarkRepository();

  void loadBookmarks() {
    try {
      emit(state.copyWith(bookmarksStatus: RequestStatusEnum.loading));

      if (state.searchQuery.isEmpty) {
        emit(
          state.copyWith(
            bookmarks: _repository.getBookmarks() as List<BookmarkModel>,
          ),
        );
      } else {
        emit(
          state.copyWith(
            bookmarks:
                _repository.searchBookmarks(state.searchQuery)
                    as List<BookmarkModel>,
          ),
        );
      }
      emit(
        state.copyWith(
          bookmarksStatus: RequestStatusEnum.loaded,
          errorMessage: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          bookmarksStatus: RequestStatusEnum.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<bool> toggleBookmark(NewsArticleModel article) async {
    try {

      final wasAdded = await _repository.toggleBookmark(article);

      loadBookmarks();

      return wasAdded;
    } catch (e) {
      emit(
        state.copyWith(
          bookmarksStatus: RequestStatusEnum.error,
          errorMessage: e.toString(),
        ),
      );
      return false;
    }
  }

  Future<void> addBookmark(NewsArticleModel article) async {
    try {
      await _repository.addBookmark(article);
      loadBookmarks();
    } catch (e) {
      emit(
        state.copyWith(
          bookmarksStatus: RequestStatusEnum.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> removeBookmark(String articleUrl) async {
    try {
      await _repository.removeBookmark(articleUrl);
      loadBookmarks();
    } catch (e) {
      emit(
        state.copyWith(
          bookmarksStatus: RequestStatusEnum.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  bool isArticleBookmarked(String? articleUrl) {
    return _repository.isBookmarked(articleUrl);
  }

  int get bookmarkCount => _repository.getBookmarkCount();

  Future<void> clearAllBookmarks() async {
    try {
      await _repository.clearAllBookmarks();
      loadBookmarks();
    } catch (e) {
      emit(
        state.copyWith(
          bookmarksStatus: RequestStatusEnum.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void searchBookmarks(String query) {
    emit(state.copyWith(
      searchQuery: query
    ));
    loadBookmarks();
  }

  NewsArticleModel getArticleFromBookmark(BookmarkModel bookmark) {
    return _repository.bookmarkToArticle(bookmark);
  }

  Future<void> refresh() async {
    loadBookmarks();
  }

  List<NewsArticleModel> get bookmarksAsArticles {
    return state.bookmarks
        .map((bookmark) => _repository.bookmarkToArticle(bookmark))
        .toList() ;
  }
}
