import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/SourceResponse.dart';

// ignore: must_be_immutable
class SourceName extends StatelessWidget {
  bool isSelected;
  Source source;
  SourceName({required this.source , required this.isSelected});
  @override
  Widget build(BuildContext context) {
    return Text(
      source.name ?? '',
      style: isSelected ? 
      Theme.of(context).textTheme.labelLarge : 
      Theme.of(context).textTheme.labelMedium
    );
  }
}
