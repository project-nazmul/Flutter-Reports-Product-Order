import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:reports/dropdown/person_controller.dart';
import 'package:reports/dropdown/person_model.dart';

class PersonView extends StatelessWidget {
  PersonView({super.key});

  // Injecting the controller
  final PersonController controller = Get.put(PersonController());

  @override
  Widget build(BuildContext context) {
    // 1. Detect keyboard presence and its dynamic height
    final double keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    final bool isKeyboardOpen = keyboardHeight > 0;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'GetX Dropdown Search',
          style: TextStyle(fontSize: 20.sp),
        ),
      ),
      body: SingleChildScrollView(
        // Keeps scrolling physics clean when adjusting spacing dynamically
        physics: const ClampingScrollPhysics(),
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LayoutBuilder(
                  builder: (context, constraints) {
                    return Autocomplete<PersonModel>(
                      displayStringForOption: (PersonModel option) => option.name+option.id.toString(),
                      optionsBuilder: (TextEditingValue textEditingValue) {
                        if (textEditingValue.text.isEmpty) {
                          return controller.allPersons;
                        }
                        return controller.allPersons.where((PersonModel person) {
                          return person.name
                              .toLowerCase()
                              .contains(textEditingValue.text.toLowerCase());
                        });
                      },
                      onSelected: (PersonModel selection) {
                        controller.selectPerson(selection);
                      },
                      fieldViewBuilder: (context, textEditingController, focusNode, onFieldSubmitted) {
                        return TextField(
                          controller: textEditingController,
                          focusNode: focusNode,
                          style: TextStyle(fontSize: 16.sp),
                          decoration: InputDecoration(
                            labelText: 'Search Person',
                            labelStyle: TextStyle(fontSize: 14.sp),
                            hintText: 'Type a name...',
                            hintStyle: TextStyle(fontSize: 14.sp),
                            suffixIcon: IconButton(
                              icon: Icon(
                                Icons.cancel,
                                color: Colors.grey,
                                size: 24.sp,
                              ),
                              onPressed: () {
                                textEditingController.clear();
                                controller.clearSelection();
                                focusNode.unfocus();
                                Future.delayed(
                                  const Duration(milliseconds: 50),
                                      () => focusNode.requestFocus(),
                                );
                              },
                            ),
                          ),
                        );
                      },
                      optionsViewBuilder: (context, onSelected, options) {
                        return Align(
                          alignment: Alignment.topLeft,
                          child: Material(
                            elevation: 4.0,
                            borderRadius: BorderRadius.circular(8.r),
                            child: SizedBox(
                              width: constraints.maxWidth,
                              // 2. FIX: Constrain the height of the dropdown list container
                              // when the keyboard consumes screen real estate.
                              height: 250.h,
                              child: ListView.separated(
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                itemCount: options.length,
                                separatorBuilder: (context, index) => Divider(height: 1.h),
                                itemBuilder: (BuildContext context, int index) {
                                  final PersonModel option = options.elementAt(index);
                                  return InkWell(
                                    onTap: () => onSelected(option),
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 16.w,
                                        vertical: 10.h, // Compact padding for a cleaner UI footprint
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            option.name,
                                            style: TextStyle(
                                              color: Colors.blue,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 15.sp,
                                            ),
                                          ),
                                          SizedBox(height: 2.h),
                                          Text(
                                            option.address,
                                            style: TextStyle(
                                              color: Colors.grey,
                                              fontSize: 13.sp,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  }
              ),
              SizedBox(height: 30.h),

              // Print Button
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                ),
                onPressed: () {
                  controller.printSelectedData();
                },
                child: Text(
                  'Print Selected Data',
                  style: TextStyle(fontSize: 16.sp),
                ),
              ),

              // 3. FIX: Injects dynamic scrollable canvas space equal to the keyboard's height.
              // This expands the ScrollView boundaries so the textfield, button, and data list
              // can easily be scrolled up well past the viewable area.
              if (isKeyboardOpen) SizedBox(height: keyboardHeight),
            ],
          ),
        ),
      ),
    );
  }
}