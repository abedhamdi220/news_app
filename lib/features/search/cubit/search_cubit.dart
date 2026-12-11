import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/enums/request_status_enum.dart';
import '../../../core/repos/news_repository.dart';
import '../../home/models/news_article_model.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit(this.newsRepository) : super(SearchState());

  TextEditingController searchController = TextEditingController();

  final BaseNewsRepository newsRepository;

  getEverything() async {
    try {
      emit(
        state.copyWith(
          newsEverythingList: await newsRepository.getEverything(
            query: searchController.text,
          ),
        ),
      );
      emit(
        state.copyWith(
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
}
