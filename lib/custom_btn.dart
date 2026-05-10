import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'app_color.dart';

class CustomBtn extends StatelessWidget {
  CustomBtn({super.key, this.isEqualBtn = false, required this.title, this.textColor = Colors.black, this.onTap});

  final bool isEqualBtn;
  final String title;
  final Color textColor;
  final void Function()? onTap;

  ValueNotifier<bool> onClickNotifire = ValueNotifier(true);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: GestureDetector(
        onTap: onTap,
        onTapDown: (_) {
          onClickNotifire.value = false;
        },
        onTapUp: (_) {
          Future.delayed(Duration(milliseconds: 150)).then((Value) {
            onClickNotifire.value = true;
          });
        },
        child: ValueListenableBuilder(
          valueListenable: onClickNotifire,
          builder:
              (context, value, child) => AnimatedContainer(
                alignment: Alignment.center,
                duration: Duration(milliseconds: 250),
                width: 70,
                height: isEqualBtn ? 150 : 70,
                decoration: BoxDecoration(
                  color: isEqualBtn ? AppColor.blueColor : AppColor.greyWhiteColor,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: value ? unClick() : onClick(),
                ),
                child: Text(title, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: textColor)),
              ),
        ),
      ),
    );
  }
}

unClick() {
  return [
    BoxShadow(offset: Offset(3, 3), color: Colors.black26, spreadRadius: 1, blurRadius: 5),
    BoxShadow(offset: Offset(-3, -3), color: Colors.white, spreadRadius: 1, blurRadius: 5),
  ];
}

onClick() {
  return [
    BoxShadow(offset: Offset(0, 0), color: Colors.black26, spreadRadius: 0, blurRadius: 0),
    BoxShadow(offset: Offset(0, 0), color: Colors.white, spreadRadius: 0, blurRadius: 0),
  ];
}
