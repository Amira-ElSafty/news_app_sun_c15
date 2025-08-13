import 'package:flutter/material.dart';
import 'package:news_app_sun_c15/api/api_manager.dart';
import 'package:news_app_sun_c15/model/SourceResponse.dart';
import 'package:news_app_sun_c15/ui/home/category_details/News/news_item.dart';
import 'package:news_app_sun_c15/ui/home/category_details/News/news_view_model.dart';
import 'package:news_app_sun_c15/utils/app_colors.dart';
import 'package:provider/provider.dart';

class NewsWidget extends StatefulWidget {
  Source source;

  NewsWidget({super.key, required this.source});

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  NewsViewModel viewModel = NewsViewModel();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    viewModel.getNewsBySourceId(widget.source.id ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
        create: (context) => viewModel,
        child: Consumer<NewsViewModel>(
          child: Text(
            'Hello',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          builder: (context, viewModel, child) {
            if (viewModel.errorMessage != null) {
              //todo:error
              return Column(
                children: [
                  Text(
                    viewModel.errorMessage!,
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                  ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.greyColor),
                      onPressed: () {
                        ApiManager.getNewsBySourceId(widget.source.id ?? '');
                        setState(() {});
                      },
                      child: Text(
                        'Try Again',
                        style: Theme.of(context).textTheme.labelMedium,
                      ))
                ],
              );
            } else if (viewModel.newsList == null) {
              //todo: loading
              return const Center(
                child: CircularProgressIndicator(
                  color: AppColors.greyColor,
                ),
              );
            } else {
              //todo: success
              return ListView.builder(
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        child!,
                        NewsItem(
                          news: viewModel.newsList![index],
                        ),
                      ],
                    );
                  },
                  itemCount: viewModel.newsList!.length);
            }
          },
        )
        // FutureBuilder<NewsResponse?>(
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
        // ),
        );
  }
}
