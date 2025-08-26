import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news_app_sun_c15/api/api_manager.dart';
import 'package:news_app_sun_c15/api/dio_api_manager.dart';
import 'package:news_app_sun_c15/model/NewsResponse.dart';
import 'package:news_app_sun_c15/model/SourceResponse.dart';
import 'package:news_app_sun_c15/ui/home/category_details/News/news_item.dart';
import 'package:news_app_sun_c15/utils/app_colors.dart';

import '../../../../api/app_exception.dart';

class NewsWidget extends StatefulWidget {
  Source source;

  NewsWidget({super.key, required this.source});

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<NewsResponse?>(
      future:
          DioApiManager.getInstance().getNewsBySourceId(widget.source.id ?? ''),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(
              color: AppColors.greyColor,
            ),
          );
        }
        //todo: error => client , server => catch => exception
        else if (snapshot.hasError) {
          String errorMessage;
          if (snapshot.error is DioException &&
              (snapshot.error as DioException).error is AppException) {
            errorMessage =
                ((snapshot.error as DioException).error as AppException)
                    .message;
          } else {
            errorMessage = snapshot.error.toString();
          }
          return Column(
            children: [
              Text(
                errorMessage,
                style: Theme.of(context).textTheme.labelMedium,
              ),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.greyColor),
                  onPressed: () {
                    DioApiManager.getInstance()
                        .getSources(widget.source.id ?? '');
                    setState(() {});
                  },
                  child: Text(
                    'Try Again',
                    style: Theme.of(context).textTheme.labelMedium,
                  ))
            ],
          );
          //todo: has data => server
        } else if (snapshot.hasData) {
          var newsList = snapshot.data!.articles;
          if (newsList == null || newsList.isEmpty) {
            return Center(
                child: Text(
              'No News Found',
              style: Theme.of(context).textTheme.labelMedium,
            ));
          } else {
            return ListView.builder(
                itemBuilder: (context, index) {
                  return NewsItem(
                    news: newsList[index],
                  );
                },
                itemCount: newsList.length);
            ;
          }
        } else {
          return Center(
              child: Text(
            'Start Fetching data.',
            style: Theme.of(context).textTheme.labelMedium,
          ));
        }

        if (snapshot.data?.status != 'ok') {
          return Column(
            children: [
              Text(
                snapshot.data!.message!,
                style: Theme.of(context).textTheme.labelMedium,
              ),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.greyColor),
                  onPressed: () {
                    DioApiManager.getInstance()
                        .getNewsBySourceId(widget.source.id ?? '');
                    setState(() {});
                  },
                  child: Text(
                    'Try Again',
                    style: Theme.of(context).textTheme.labelMedium,
                  ))
            ],
          );
        }
        var newsList = snapshot.data?.articles ?? [];
        return ListView.builder(
            itemBuilder: (context, index) {
              return NewsItem(
                news: newsList[index],
              );
            },
            itemCount: newsList.length);
      },
    );
  }
}
