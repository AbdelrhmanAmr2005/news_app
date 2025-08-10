import 'package:flutter/material.dart';
import 'package:flutter_application_1/api/api_manager.dart';
import 'package:flutter_application_1/model/SourceResponse.dart';
import 'package:flutter_application_1/model/news_response.dart';
import 'package:flutter_application_1/ui/home/category_details/news/news_item.dart';
import 'package:flutter_application_1/utils/app_colors.dart';

class NewsWidget extends StatelessWidget {
  Source source;
  NewsWidget({super.key, required this.source});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return FutureBuilder<NewsResponse?>(
      future: ApiManager.getNewsBySourceId(source.id ?? ''),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(
            child: CircularProgressIndicator(color: AppColors.grayColor),
          );
        } else if (snapshot.hasError) {
          return Column(
            children: [
              Text(
                'something went wrong',
                style: Theme.of(context).textTheme.labelMedium,
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.grayColor,
                ),
                onPressed: () {
                  ApiManager.getNewsBySourceId(source.id ?? '');
                },
                child: Text(
                  'try again',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ),
            ],
          );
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
                  backgroundColor: AppColors.grayColor,
                ),
                onPressed: () {
                  ApiManager.getNewsBySourceId(source.id ?? '');
                },
                child: Text(
                  'try again',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ),
            ],
          );
        }
        var newsList = snapshot.data?.news ?? [];
        return ListView.separated(
          separatorBuilder: (context, index) {
            return SizedBox(height: height*0.02);
          },
          itemBuilder: (context, index) {
            return NewsItem(news: newsList[index]);
          },
          itemCount: newsList.length,
        );
      },
    );
  }
}
