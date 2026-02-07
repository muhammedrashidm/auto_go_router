import 'package:auto_go_router/auto_go_router.dart';
import 'package:flutter/material.dart' hide PageRoute;
import 'package:go_router/go_router.dart';


class TestPageProps {
  final String title;

  TestPageProps({required this.title});
}
@PageRoute<TestPageProps>()
class TestPage extends StatelessWidget {
  const TestPage({super.key, required this.props});

  final TestPageProps props;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(props.title),
      ),
    );
  }
}