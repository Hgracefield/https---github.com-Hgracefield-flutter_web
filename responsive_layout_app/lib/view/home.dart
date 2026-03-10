import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:responsive_layout_app/components/appbar_title.dart';
import 'package:responsive_layout_app/components/course_tile.dart';
import 'package:responsive_layout_app/components/menu_text_button.dart';
import 'package:responsive_layout_app/components/page_header.dart';
import 'package:responsive_layout_app/components/subscribe_block.dart';
import 'package:responsive_layout_app/model/course.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    List<Course> courses = Course.courses;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        centerTitle: true,
        title: AppbarTitle(),
        leading: ResponsiveVisibility(
          hiddenConditions: [Condition.largerThan(value: false, name: TABLET)],
          child: IconButton(
            onPressed: () {
              //
            },
            icon: Icon(Icons.menu),
          ),
        ),
        actions: [
          ResponsiveVisibility(
            hiddenConditions: [
              Condition.smallerThan(value: false, name: TABLET),
            ],
            child: MenuTextButton(text: 'Courses'),
          ),
          ResponsiveVisibility(
            hiddenConditions: [
              Condition.smallerThan(value: false, name: TABLET),
            ],
            child: MenuTextButton(text: 'About'),
          ),
          IconButton(
            onPressed: () {
              //
            },
            icon: Icon(Icons.mark_email_unread_rounded),
          ),
          IconButton(
            onPressed: () {
              //
            },
            icon: Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: ListView(
        children: [
          Center(child: PageHeader()),
          SizedBox(height: 30),
          ResponsiveRowColumn(
            rowMainAxisAlignment: MainAxisAlignment.center,
            rowPadding: EdgeInsets.all(30),
            columnPadding: EdgeInsets.all(30),
            layout: ResponsiveBreakpoints.of(context).isDesktop
                ? ResponsiveRowColumnType.ROW
                : ResponsiveRowColumnType.COLUMN,
            children: [
              ResponsiveRowColumnItem(
                rowFlex: 1,
                child: CourseTile(course: courses[0]),
              ),
              ResponsiveRowColumnItem(
                rowFlex: 1,
                child: CourseTile(course: courses[1]),
              ),
            ],
          ),
          SizedBox(height: 10),
          Center(child: SubscribeBlock()),
        ],
      ),
    );
  }
}
