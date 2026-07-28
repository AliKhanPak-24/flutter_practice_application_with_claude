import 'package:flutter/material.dart';

class NoRecordWidget extends StatelessWidget {
  const NoRecordWidget({super.key, this.message = 'No records found'});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(child: Text(message, style: Theme.of(context).textTheme.headlineSmall));
  }
}

class SomethingWentWrongWidget extends StatelessWidget {
  const SomethingWentWrongWidget({super.key, this.message = 'Something went wrong!'});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(child: Text(message, style: Theme.of(context).textTheme.headlineSmall));
  }
}
