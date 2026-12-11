import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app2/core/mixins/safe_notify_mixin.dart';

import '../../../core/enums/request_status_enum.dart';
import '../../../core/repos/news_repository.dart';
import '../models/news_article_model.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this.newsRepository) : super(HomeState()) {
    getTopHeadLine();
    getEverything();
  }

  final BaseNewsRepository newsRepository;

  getTopHeadLine({String? category}) async {
    try {
      state.copyWith(newsTopHeadLineStatus: RequestStatusEnum.loading);

      final article = await newsRepository.getTopHeadLine(
        selectedCategory: state.selectedCategory,
      );
      emit(
        state.copyWith(
          newsTopHeadLineList: article,
          newsTopHeadLineStatus: RequestStatusEnum.loaded,
          errorMessage: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          newsTopHeadLineStatus: RequestStatusEnum.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  getEverything() async {
    try {
      final article = await newsRepository.getEverything();
      emit(
        state.copyWith(
          newsEverythingList: article,
          everythingStatus: RequestStatusEnum.loaded,
          errorMessage: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          everythingStatus: RequestStatusEnum.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void updateSelectedCategory(String category) {
    emit(state.copyWith(selectedCategory: category));

    getTopHeadLine(category: state.selectedCategory);
  }
}
