import '../../data/models/news_response.dart';

sealed class NewsState {}

class NewsInitState extends NewsState{}

class GetNewsLoadingState extends NewsState{}
class GetNewsSuccessState extends NewsState{
  List<Articles> articles;
  GetNewsSuccessState(this.articles);
}
class GetNewsErrorState extends NewsState{}

class GetSourcesLoadingState extends NewsState{}
class GetSourcesSuccessState extends NewsState{
  List<Source> sources;
  GetSourcesSuccessState(this.sources);
}
class GetSourcesErrorState extends NewsState{}