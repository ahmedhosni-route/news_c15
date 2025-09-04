import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_c15/modules/news/view_model/cubit/news_state.dart';

import '../../data/api_manager.dart';
import '../../data/models/news_response.dart';

class NewsCubit extends Cubit<NewsState> {
  NewsCubit() : super(NewsInitState());

  int selectedTap = 0;
  List<Source> sources = [];
  List<Articles> articles = [];

  Future<void> getNews(String sourceId) async {
    emit(GetNewsLoadingState());
    try {
      articles = await ApiManager.getNews(sourceId);
      emit(GetNewsSuccessState(articles));
    } catch (e, s) {
      print(s);
      emit(GetNewsErrorState());
    }
  }

  Future<void> getSources(String category) async {
    emit(GetSourcesLoadingState());
    try{
      sources = await ApiManager.getSources(category);
      getNews(sources[0].id ?? "");
      emit(GetSourcesSuccessState(sources));
    }catch(e,s){
      print(s);
      emit(GetSourcesErrorState());
    }

  }

  void onTapChange(int index) {
    selectedTap = index;
    getNews(sources[index].id ?? "");
  }
}
