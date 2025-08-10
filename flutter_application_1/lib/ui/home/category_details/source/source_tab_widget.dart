import 'package:flutter/material.dart';
import 'package:flutter_application_1/ui/home/category_details/news/news_widget.dart';
import 'package:flutter_application_1/ui/home/category_details/source/source_name.dart';
import 'package:flutter_application_1/utils/app_colors.dart';
import 'package:flutter_application_1/model/SourceResponse.dart';

// ignore: must_be_immutable
class SourceTabWidget extends StatefulWidget {
  List<Source> sourcesList;

  SourceTabWidget({required this.sourcesList});

  @override
  State<SourceTabWidget> createState() => _SourceTabWidgetState();
}

class _SourceTabWidgetState extends State<SourceTabWidget> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: widget.sourcesList.length,
      child: Column(
        children: [
          TabBar(
            onTap: (index) {
              selectedIndex = index;
              setState(() {
                
              });
            },
            isScrollable: true,
            indicatorColor: Theme.of(context).indicatorColor,
            dividerColor: AppColors.transparentColor,
            tabAlignment: TabAlignment.start,
            tabs:
                widget.sourcesList.map((source) {
                  return Tab(
                    child: SourceName(source: source, 
                    isSelected: selectedIndex== widget.sourcesList.indexOf(source)),
                  );
                }).toList(),
          ),
        Expanded(child: NewsWidget(source: widget.sourcesList[selectedIndex]))
        ],
      ),
    );
  }
}
