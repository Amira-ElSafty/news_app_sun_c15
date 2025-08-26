import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news_app_sun_c15/api/api_constants.dart';
import 'package:news_app_sun_c15/api/retrofit_services.dart';
import 'package:news_app_sun_c15/ui/home/category_details/News/news_item.dart';
import 'package:news_app_sun_c15/utils/app_colors.dart';

import '../../../../model/response/source.dart';

class NewsWidget extends StatefulWidget {
  Source source;

  NewsWidget({super.key, required this.source});

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: RetrofitServices(Dio())
            .getNewsBySourceId(ApiConstants.apiKey, widget.source.id ?? ''),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppColors.greyColor,
              ),
            );
          } else if (snapshot.hasError) {
            return Column(
              children: [
                Text(
                  'Something went wrong',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.greyColor),
                    onPressed: () {
                      RetrofitServices(Dio()).getNewsBySourceId(
                          ApiConstants.apiKey, widget.source.id ?? '');
                      setState(() {});
                    },
                    child: Text(
                      'Try Again',
                      style: Theme.of(context).textTheme.labelMedium,
                    ))
              ],
            );
          } else if (snapshot.hasData) {
            var newsList = snapshot.data?.articles;
            if (newsList == null || newsList.isEmpty) {
              return Center(
                child: Text(
                  'No Sources Found',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              );
            } else {
              return ListView.builder(
                  itemBuilder: (context, index) {
                    return NewsItem(
                      news: newsList[index],
                    );
                  },
                  itemCount: newsList.length);
            }
          } else {
            return Center(
              child: Text(
                'Starting fetching data',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            );
          }
        });
  }
}
