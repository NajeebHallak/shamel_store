import 'package:al_attrash/features/store/presentation/widgets/app_bat_searsh.dart';
import 'package:al_attrash/features/store/presentation/widgets/search_body.dart';
import 'package:flutter/material.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBatSearsh(context: context),
      body: SearchBody(),
    );
  }
}
