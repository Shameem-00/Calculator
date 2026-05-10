import 'package:calculator2/app_color.dart';
import 'package:calculator2/theme_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CalculatorView extends StatelessWidget {
  CalculatorView({super.key, this.value});

  final String? value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Padding(
        //   padding: EdgeInsets.only(top: 34),
        //   child: SizedBox(
        //     height: 60,
        //     child: Consumer<ThemeProvider>(
        //       builder: (context, themeProvider, child) {
        //         return Switch(
        //           value: ThemeData.dark() == themeProvider.currentTheme,
        //           onChanged: (value) {
        //             themeProvider.toggleTheme();
        //           },
        //         );
        //       },
        //     ),
        //   ),
        // ),
        // Spacer(),
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: Container(
            height: 150,
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: AppColor.greyWhiteColor,
              boxShadow: [
                BoxShadow(offset: Offset(-3, -3), color: Colors.black26, spreadRadius: 1, blurRadius: 8, blurStyle: BlurStyle.inner),
                BoxShadow(offset: Offset(3, 3), color: Colors.white, spreadRadius: -1, blurRadius: 8, blurStyle: BlurStyle.inner),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.only(right: 10),
              child: Align(
                  alignment: Alignment.bottomRight,
                  child: Text(value ?? "0", style: TextStyle(fontSize: 50))),
            ),
          ),
        ),
      ],
    );
  }
}
