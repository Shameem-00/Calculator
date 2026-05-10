import 'package:calculator2/app_color.dart';
import 'package:calculator2/calculator_provider.dart';
import 'package:calculator2/custom_btn.dart';
import 'package:calculator2/calculator_view.dart';
import 'package:calculator2/theme_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        // backgroundColor: AppColor.blackColor,
        // surfaceTintColor: Colors.transparent,
        // elevation: 0,
        title: Text("Calculator"),
        actions: [
          IconButton(onPressed: (){
            context.read<ThemeProvider>().toggleTheme();
          }, icon: Icon(Icons.dark_mode))
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Consumer<CalculatorProvider>(
              builder: (context, value, child) {
                return CalculatorView(value: value.result);
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    CustomBtn(title: 'AC', textColor: colorScheme.primary, onTap: () {
                      setInput(context,"AC");
                    }),
                    CustomBtn(title: '7', onTap: () {
                      setInput(context,"7");
                    }),
                    CustomBtn(title: '4', onTap: () {
                      setInput(context,"4");
                    }),
                    CustomBtn(title: '1', onTap: () {
                      setInput(context,"1");
                    }),
                    CustomBtn(title: '%', onTap: () {
                      setInput(context,"%");
                    }),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    CustomBtn(title: '/', textColor: colorScheme.primary, onTap: () {
                      setInput(context,"/");
                    }),
                    CustomBtn(title: '8', onTap: () {
                      setInput(context,"8");
                    }),
                    CustomBtn(title: '5', onTap: () {
                      setInput(context,"5");
                    }),
                    CustomBtn(title: '2', onTap: () {
                      setInput(context,"2");
                    }),
                    CustomBtn(title: '0', onTap: () {
                      setInput(context,"0");
                    }),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    CustomBtn(title: 'C', textColor: colorScheme.primary, onTap: () {
                      context.read<CalculatorProvider>().clearLastValue();
                    }),
                    CustomBtn(title: '9', onTap: () {
                      setInput(context,"9");
                    }),
                    CustomBtn(title: '6', onTap: () {
                      setInput(context,"6");
                    }),
                    CustomBtn(title: '3', onTap: () {
                      setInput(context,"3");
                    }),
                    CustomBtn(title: '.', onTap: () {
                      setInput(context,".");
                    }),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    CustomBtn(title: '+', textColor: colorScheme.primary, onTap: () {
                      setInput(context,"+");
                    }),
                    CustomBtn(title: '*', textColor: colorScheme.primary, onTap: () {
                      setInput(context,"*");
                    }),
                    CustomBtn(title: '-', textColor: colorScheme.primary, onTap: () {
                      setInput(context,"-");
                    }),
                    CustomBtn(isEqualBtn: true, title: '=', textColor: AppColor.whiteColor, onTap: () {
                      setInput(context,"=");
                    }),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  setInput(BuildContext context, String input) {
    context.read<CalculatorProvider>().setInput(input);
  }
}
