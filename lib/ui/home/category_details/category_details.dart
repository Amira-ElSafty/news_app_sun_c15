import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news_app_sun_c15/api/api_manager.dart';
import 'package:news_app_sun_c15/api/app_exception.dart';
import 'package:news_app_sun_c15/api/dio_api_manager.dart';
import 'package:news_app_sun_c15/model/SourceResponse.dart';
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
    return FutureBuilder<SourceResponse?>(
      future: DioApiManager.getInstance().getSources(widget.category.id),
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
                    DioApiManager.getInstance().getSources(widget.category.id);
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
          var sourcesList = snapshot.data!.sources;
          if (sourcesList == null || sourcesList.isEmpty) {
            return Center(
                child: Text(
              'No Sources Found',
              style: Theme.of(context).textTheme.labelMedium,
            ));
          } else {
            return SourceTabWidget(sourcesList: sourcesList);
          }
        } else {
          return Center(
              child: Text(
            'Start Fetching data.',
            style: Theme.of(context).textTheme.labelMedium,
          ));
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
        //             DioApiManager.getInstance().getSources(widget.category.id);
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
        // var sourcesList = snapshot.data?.sources ?? [];
        // return SourceTabWidget(sourcesList: sourcesList);
      },
    );
  }
}
