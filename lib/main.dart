import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:loading_modal_button/loading_modal_button.dart';
import 'package:reports/dropdown/person_view.dart';
import 'package:reports/product_order/product_view.dart';
import 'package:reports/services/app_theme.dart';
import 'package:reports/simple_report/simple_report_view.dart';
import 'package:reports/sticky_column_report/sticky_column_report_view.dart';

import 'fixed_width_large_report/fixed_width_large_report_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 800),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.lightTheme,
          title: 'Flutter Reports',
          home: Scaffold(
            body: SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  LoadingModalButton(
                    onPressed: ()async{
                      await Future.delayed(const Duration(seconds: 1));
                    },
                    afterAsync: (){
                      Get.to(()=>SimpleReportView());
                    },
                    buttonChild: Text("Simple Report"),
                    customLoadingWidget: Center(child: CircularProgressIndicator(color: Colors.red,),),

                  ),
                  SizedBox(height: 10.h),
                  LoadingModalButton(
                    onPressed: ()async{
                      await Future.delayed(const Duration(seconds: 1));
                    },
                    afterAsync: (){
                      Get.to(()=>StickyColumnReportView());
                    },
                    buttonChild: Text("Sticky Column Report"),
                    customLoadingWidget: Center(child: CircularProgressIndicator(color: Colors.red,),),
                  ),
                  SizedBox(height: 10.h),
                  LoadingModalButton(
                    onPressed: ()async{
                      await Future.delayed(const Duration(seconds: 1));
                    },
                    afterAsync: (){
                      Get.to(()=>FixedWidthLargeReportView());
                    },
                    buttonChild: Text("Fixed Width Large Report"),
                    customLoadingWidget: Center(child: CircularProgressIndicator(color: Colors.red,),),
                  ),
                  SizedBox(height: 10.h),
                  LoadingModalButton(
                    onPressed: ()async{
                      await Future.delayed(const Duration(seconds: 1));
                    },
                    afterAsync: (){
                      Get.to(()=>ProductView());
                    },
                    buttonChild: Text("Product Order"),
                    customLoadingWidget: Center(child: CircularProgressIndicator(color: Colors.red,),),
                  ),
                  SizedBox(height: 10.h),
                  LoadingModalButton(
                    onPressed: ()async{
                      await Future.delayed(const Duration(seconds: 1));
                    },
                    afterAsync: (){
                      Get.to(()=>PersonView());
                    },
                    buttonChild: Text("Dropdown"),
                    customLoadingWidget: Center(child: CircularProgressIndicator(color: Colors.red,),),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
