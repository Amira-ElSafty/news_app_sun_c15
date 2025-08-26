import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news_app_sun_c15/api/api_constants.dart';
import 'package:news_app_sun_c15/api/retrofit_services.dart';
import 'package:news_app_sun_c15/model/category.dart';
import 'package:news_app_sun_c15/ui/home/category_details/Sources/source_tab_widget.dart';
import 'package:news_app_sun_c15/utils/app_colors.dart';

class CategoryDetails extends StatefulWidget {
  Category category;

  CategoryDetails({super.key, required this.category});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: RetrofitServices(Dio())
          .getSources(ApiConstants.apiKey, widget.category.id),
      builder: (context, snapshot) {
        //todo: loading
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(
              color: AppColors.greyColor,
            ),
          );
        }
        //todo: error => client
        else if (snapshot.hasError) {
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
                    RetrofitServices(Dio())
                        .getSources(ApiConstants.apiKey, widget.category.id);
                    setState(() {});
                  },
                  child: Text(
                    'Try Again',
                    style: Theme.of(context).textTheme.labelMedium,
                  ))
            ],
          );
        } else if (snapshot.hasData) {
          var sourcesList = snapshot.data?.sources;
          if (sourcesList == null || sourcesList.isEmpty) {
            return Center(
              child: Text(
                'No Sources Found',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            );
          } else {
            return SourceTabWidget(sourcesList: sourcesList);
          }
        } else {
          return Center(
            child: Text(
              'Starting fetching data',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          );
        }
        // //todo: server => response => success , error
        // //todo: server => error
        // if (snapshot.data?.status != 'ok') {
        //   return Column(
        //     children: [
        //       Text(
        //         snapshot.data!.message!,
        //         style: Theme.of(context).textTheme.labelMedium,
        //       ),
        //       ElevatedButton(
        //           style: ElevatedButton.styleFrom(
        //               backgroundColor: AppColors.greyColor),
        //           onPressed: () {
        //             RetrofitServices(Dio()).getSources(ApiConstants.apiKey,widget.category.id);
        //             setState(() {});
        //           },
        //           child: Text(
        //             'Try Again',
        //             style: Theme.of(context).textTheme.labelMedium,
        //           ))
        //     ],
        //   );
        // }
        // //todo: server => success
        // return SourceTabWidget(sourcesList: sourcesList);
      },
    );
  }
}
