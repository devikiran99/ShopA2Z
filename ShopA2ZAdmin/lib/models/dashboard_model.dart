import 'package:flutter/material.dart';

import '../pages/add_telescope_page.dart';
import '../pages/brand_page.dart';
import '../pages/order_page.dart';
import '../pages/report_page.dart';
import '../pages/user_list_page.dart';
import '../pages/view_telescope_page.dart';

class DashboardModel {
  final String title;
  final IconData iconData;
  final String routeName;

  const DashboardModel({
    required this.title,
    required this.iconData,
    required this.routeName,
  });
}

const List<DashboardModel> dashboardModelList = [
  DashboardModel(title: 'Add Telescope', iconData: Icons.add, routeName: AddTelescopePage.routeName,),
  DashboardModel(title: 'View Telescope', iconData: Icons.inventory, routeName: ViewTelescopePage.routeName,),
  DashboardModel(title: 'Brands', iconData: Icons.category, routeName: BrandPage.routeName,),
  DashboardModel(title: 'Orders', iconData: Icons.monetization_on, routeName: OrderPage.routeName,),
  DashboardModel(title: 'Users', iconData: Icons.supervised_user_circle_sharp, routeName: UserListPage.routeName,),
  DashboardModel(title: 'Report', iconData: Icons.bar_chart, routeName: ReportPage.routeName,),
];