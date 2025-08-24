import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app_sun_c15/di/di.dart';
import 'package:news_app_sun_c15/di/di_injectable.dart';
import 'package:news_app_sun_c15/model/category.dart';
import 'package:news_app_sun_c15/ui/home/category_details/Sources/source_tab_widget.dart';
import 'package:news_app_sun_c15/ui/home/category_details/cubit/sources_states.dart';
import 'package:news_app_sun_c15/ui/home/category_details/cubit/sources_view_model.dart';
import 'package:news_app_sun_c15/utils/app_colors.dart';

class SourceDetails extends StatefulWidget {
  Category category;

  SourceDetails({super.key, required this.category});

  @override
  State<SourceDetails> createState() => _SourceDetailsState();
}

class _SourceDetailsState extends State<SourceDetails> {
  SourcesViewModel viewModel = getIt<SourcesViewModel>(); // field injection

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    viewModel.getSources(widget.category.id);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SourcesViewModel, SourceStates>(
      bloc: viewModel,
      builder: (context, state) {
        if (state is SourceLoadingState) {
          return const Center(
            child: CircularProgressIndicator(
              color: AppColors.greyColor,
            ),
          );
        } else if (state is SourceErrorState) {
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
                    viewModel.getSources(widget.category.id);
                  },
                  child: Text(
                    'Try Again',
                    style: Theme.of(context).textTheme.labelMedium,
                  ))
            ],
          );
        } else if (state is SourceSuccessState) {
          return SourceTabWidget(sourcesList: state.sourcesList);
        }
        return Container();

        /// unreachable
      },
    );
    //   FutureBuilder<SourceResponse?>(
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
    // );
  }
}
