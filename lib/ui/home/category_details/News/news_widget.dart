import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app_sun_c15/di/di.dart';
import 'package:news_app_sun_c15/model/SourceResponse.dart';
import 'package:news_app_sun_c15/ui/home/category_details/News/cubit/news_states.dart';
import 'package:news_app_sun_c15/ui/home/category_details/News/cubit/news_view_model.dart';
import 'package:news_app_sun_c15/ui/home/category_details/News/news_item.dart';
import 'package:news_app_sun_c15/utils/app_colors.dart';

class NewsWidget extends StatefulWidget {
  Source source;

  NewsWidget({super.key, required this.source});

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  NewsViewModel viewModel =
      NewsViewModel(newsRepository: injectNewsRepository());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    viewModel.getNewsBySourceId(widget.source.id ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewsViewModel, NewsStates>(
      bloc: viewModel,
      builder: (context, state) {
        if (state is NewsErrorState) {
          return Column(
            children: [
              Text(
                state.errorMessage,
                style: Theme.of(context).textTheme.labelMedium,
              ),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.greyColor),
                  onPressed: () {
                    viewModel.getNewsBySourceId(widget.source.id ?? '');
                  },
                  child: Text(
                    'Try Again',
                    style: Theme.of(context).textTheme.labelMedium,
                  ))
            ],
          );
        } else if (state is NewsSuccessState) {
          return ListView.builder(
              itemBuilder: (context, index) {
                return NewsItem(
                  news: state.newsList[index],
                );
              },
              itemCount: state.newsList.length);
        } else {
          return const Center(
            child: CircularProgressIndicator(
              color: AppColors.greyColor,
            ),
          );
        }
      },
    );
    //   FutureBuilder<NewsResponse?>(
    //   future: ApiManager.getNewsBySourceId(widget.source.id ?? ''),
    //   builder: (context, snapshot) {
    //     if (snapshot.connectionState == ConnectionState.waiting) {
    //       return const Center(
    //         child: CircularProgressIndicator(
    //           color: AppColors.greyColor,
    //         ),
    //       );
    //     } else if (snapshot.hasError) {
    //       return Column(
    //         children: [
    //           Text(
    //             'Something went wrong',
    //             style: Theme.of(context).textTheme.labelMedium,
    //           ),
    //           ElevatedButton(
    //               style: ElevatedButton.styleFrom(
    //                   backgroundColor: AppColors.greyColor),
    //               onPressed: () {
    //                 ApiManager.getNewsBySourceId(widget.source.id ?? '');
    //                 setState(() {});
    //               },
    //               child: Text(
    //                 'Try Again',
    //                 style: Theme.of(context).textTheme.labelMedium,
    //               ))
    //         ],
    //       );
    //     }
    //     if (snapshot.data?.status != 'ok') {
    //       return Column(
    //         children: [
    //           Text(
    //             snapshot.data!.message!,
    //             style: Theme.of(context).textTheme.labelMedium,
    //           ),
    //           ElevatedButton(
    //               style: ElevatedButton.styleFrom(
    //                   backgroundColor: AppColors.greyColor),
    //               onPressed: () {
    //                 ApiManager.getNewsBySourceId(widget.source.id ?? '');
    //                 setState(() {});
    //               },
    //               child: Text(
    //                 'Try Again',
    //                 style: Theme.of(context).textTheme.labelMedium,
    //               ))
    //         ],
    //       );
    //     }
    //     var newsList = snapshot.data?.articles ?? [];
    //     return ListView.builder(
    //         itemBuilder: (context, index) {
    //           return NewsItem(
    //             news: newsList[index],
    //           );
    //         },
    //         itemCount: newsList.length);
    //   },
    // );
  }
}
