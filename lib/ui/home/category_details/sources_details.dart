import 'package:flutter/material.dart';
import 'package:news_app_sun_c15/model/category.dart';
import 'package:news_app_sun_c15/ui/home/category_details/Sources/source_tab_widget.dart';
import 'package:news_app_sun_c15/ui/home/category_details/sources_view_model.dart';
import 'package:news_app_sun_c15/utils/app_colors.dart';
import 'package:provider/provider.dart';

class CategoryDetails extends StatefulWidget {
  Category category;

  CategoryDetails({super.key, required this.category});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  SourcesViewModel viewModel = SourcesViewModel();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    viewModel.getSources(widget.category.id);
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
        create: (context) => viewModel,
        child: Consumer<SourcesViewModel>(
          builder: (context, viewModel, child) {
            if (viewModel.errorMessage != null) {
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
                        viewModel.getSources(widget.category.id);
                      },
                      child: Text(
                        'Try Again',
                        style: Theme.of(context).textTheme.labelMedium,
                      ))
                ],
              );
            } else if (viewModel.sourcesList == null) {
              //todo: loading
              return const Center(
                child: CircularProgressIndicator(
                  color: AppColors.greyColor,
                ),
              );
            } else {
              //todo: success
              return SourceTabWidget(sourcesList: viewModel.sourcesList!);
            }
          },
        )
        // FutureBuilder<SourceResponse?>(
        //   future: ApiManager.getSources(widget.category.id),
        //   builder: (context, snapshot) {
        //     //todo: loading
        //     if (snapshot.connectionState == ConnectionState.waiting) {
        //       return const Center(
        //         child: CircularProgressIndicator(
        //           color: AppColors.greyColor,
        //         ),
        //       );
        //     }
        //     //todo: error => client
        //     else if (snapshot.hasError) {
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
        //                 ApiManager.getSources(widget.category.id);
        //                 setState(() {});
        //               },
        //               child: Text(
        //                 'Try Again',
        //                 style: Theme.of(context).textTheme.labelMedium,
        //               ))
        //         ],
        //       );
        //     }
        //     //todo: server => response => success , error
        //     //todo: server => error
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
        //                 ApiManager.getSources(widget.category.id);
        //                 setState(() {});
        //               },
        //               child: Text(
        //                 'Try Again',
        //                 style: Theme.of(context).textTheme.labelMedium,
        //               ))
        //         ],
        //       );
        //     }
        //     //todo: server => success
        //     var sourcesList = snapshot.data?.sources ?? [];
        //     return SourceTabWidget(sourcesList: sourcesList);
        //   },
        // ),
        );
  }
}
