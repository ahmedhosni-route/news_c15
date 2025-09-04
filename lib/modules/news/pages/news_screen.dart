import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_c15/modules/news/view_model/cubit/news_cubit.dart';
import 'package:news_c15/modules/news/view_model/cubit/news_state.dart';
import 'package:news_c15/modules/news/view_model/news_view_model.dart';
import 'package:provider/provider.dart';

import '../../../core/models/category_model.dart';
import '../../../core/theme/app_colors.dart';
import '../data/api_manager.dart';
import '../data/models/news_response.dart';

class NewsScreen extends StatelessWidget {
  final CategoryModel category;
  NewsScreen({super.key, required this.category});

  NewsCubit viewModel = NewsCubit();

  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => viewModel..getSources(category.id),
      child: Column(
        children: [
          BlocBuilder<NewsCubit, NewsState>(
            builder: (context, state) {
              if (state is GetSourcesLoadingState) {
                return LinearProgressIndicator(
                  color: AppColors.white,
                  backgroundColor: Colors.black,
                );
              }
              if (state is GetNewsErrorState) {
                return Text("Error");
              } else if (state is GetSourcesSuccessState) {
                return DefaultTabController(
                  length: state.sources.length,
                  child: TabBar(
                      onTap: viewModel.onTapChange,
                      overlayColor:
                          WidgetStatePropertyAll(Colors.white.withOpacity(0.2)),
                      isScrollable: true,
                      tabAlignment: TabAlignment.start,
                      dividerColor: Colors.transparent,
                      indicatorColor: AppColors.white,
                      labelColor: AppColors.white,
                      unselectedLabelColor: Colors.white,
                      tabs: state.sources.map(
                        (e) {
                          return Tab(
                            text: e.name ?? "",
                          );
                        },
                      ).toList()),
                );
              } else {
                return SizedBox();
              }
            },
            buildWhen: (previous, current) {
              return current is GetSourcesLoadingState ||
                  current is GetSourcesSuccessState ||
                  current is GetSourcesErrorState;
            },
          ),
          Expanded(
            child: BlocConsumer<NewsCubit, NewsState>(
              builder: (context, state) {
                if (state is GetNewsLoadingState) {
                  return Center(
                      child: CircularProgressIndicator(
                    color: AppColors.white,
                  ));
                } else if (state is GetNewsErrorState) {
                  return Center(child: Text("Error"));
                } else if (state is GetNewsSuccessState) {
                  return ListView.builder(
                    itemCount: state.articles.length,
                    itemBuilder: (context, index) {
                      var article = state.articles[index];
                      return Container(
                        padding: EdgeInsets.all(8),
                        margin: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.white)),
                        child: Column(
                          children: [
                            ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  article.urlToImage ?? "",
                                  height: 220,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return SizedBox(
                                      height: 220,
                                      child: Center(
                                        child: Icon(
                                          Icons.image_not_supported_outlined,
                                          color: AppColors.white,
                                        ),
                                      ),
                                    );
                                  },
                                )),
                            SizedBox(
                              height: 4,
                            ),
                            Text(
                              article.title ?? "",
                              style: TextStyle(
                                  fontSize: 18,
                                  color: AppColors.white,
                                  fontWeight: FontWeight.bold),
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    "By : ${article.author ?? ""}",
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                                SizedBox(
                                  width: 12,
                                ),
                                Text(
                                  timeAgoSinceDate(article.publishedAt ?? ""),
                                  style: TextStyle(color: Colors.white),
                                ),
                              ],
                            )
                          ],
                        ),
                      );
                    },
                  );
                } else {
                  return SizedBox();
                }
              },
              listener: (context, state) {
                if (state is GetNewsLoadingState) {
                  showModalBottomSheet(
                    backgroundColor: AppColors.black,
                    showDragHandle: true,
                    constraints: BoxConstraints(maxHeight: 400),
                    context: context,
                    builder: (context) {
                      return SizedBox(
                        height: 400,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Center(
                              child: CircularProgressIndicator(
                                color: AppColors.white,
                              ),
                            )
                          ],
                        ),
                      );
                    },
                  );
                } else if (state is GetNewsErrorState) {
                  Navigator.pop(context);
                } else if (state is GetNewsSuccessState) {
                  Navigator.pop(context);
                }
              },
              buildWhen: (previous, current) {
                return current is GetNewsLoadingState ||
                    current is GetNewsSuccessState ||
                    current is GetNewsErrorState;
              },
              listenWhen: (previous, current) {
                return current is GetNewsLoadingState ||
                    current is GetNewsSuccessState ||
                    current is GetNewsErrorState;
              },
            ),
          )
        ],
      ),
    );
  }

  String timeAgoSinceDate(String time, {bool numericDates = true}) {
    DateTime date = DateTime.parse(time).toLocal();
    final date2 = DateTime.now().toLocal();
    final difference = date2.difference(date);

    if (difference.inSeconds < 5) {
      return 'Just now';
    } else if (difference.inSeconds <= 60) {
      return '${difference.inSeconds} seconds ago';
    } else if (difference.inMinutes <= 1) {
      return (numericDates) ? '1 minute ago' : 'A minute ago';
    } else if (difference.inMinutes <= 60) {
      return '${difference.inMinutes} minutes ago';
    } else if (difference.inHours <= 1) {
      return (numericDates) ? '1 hour ago' : 'An hour ago';
    } else if (difference.inHours <= 60) {
      return '${difference.inHours} hours ago';
    } else if (difference.inDays <= 1) {
      return (numericDates) ? '1 day ago' : 'Yesterday';
    } else if (difference.inDays <= 6) {
      return '${difference.inDays} days ago';
    } else if ((difference.inDays / 7).ceil() <= 1) {
      return (numericDates) ? '1 week ago' : 'Last week';
    } else if ((difference.inDays / 7).ceil() <= 4) {
      return '${(difference.inDays / 7).ceil()} weeks ago';
    } else if ((difference.inDays / 30).ceil() <= 1) {
      return (numericDates) ? '1 month ago' : 'Last month';
    } else if ((difference.inDays / 30).ceil() <= 30) {
      return '${(difference.inDays / 30).ceil()} months ago';
    } else if ((difference.inDays / 365).ceil() <= 1) {
      return (numericDates) ? '1 year ago' : 'Last year';
    }
    return '${(difference.inDays / 365).floor()} years ago';
  }
}
