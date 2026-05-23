import 'package:fancy_containers/src/utils/fancy_containers_typedef.dart';
import 'package:flutter/material.dart';

class FancyContainer extends StatelessWidget {
  const FancyContainer({
    Key? key,
    this.height = 120.0,
    this.width,
    this.color1,
    this.color2,
    required this.title,
    this.textColor,
    this.subtitle,
    this.subtitleColor,
    this.onTap,
    this.padding,
    this.titleStyle,
    this.subtitleStyle,
  }) : super(key: key);

  final double? width;
  final double height;
  final Color? color1;
  final Color? color2;
  final String title;
  final Color? textColor;
  final String? subtitle;
  final Color? subtitleColor;
  final FancyContainersCallback? onTap;
  final EdgeInsetsGeometry? padding;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;

  static const Color defaultColor1 = Color(0xFFCB1841);
  static const Color defaultColor2 = Color(0xFF2604DE);
  static const List<BoxShadow> _defaultBoxShadow = [
    BoxShadow(
      color: Colors.grey,
      blurRadius: 12,
      offset: Offset(0, 6),
    ),
  ];
  static const EdgeInsetsGeometry edgeInsets = EdgeInsets.all(5.0);
  static const BorderRadiusGeometry? borderRadius =
      BorderRadius.all(Radius.circular(20.0));

  static const TextStyle _defaultTitleStyle = TextStyle(
    fontSize: 20.0,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle _subtitleStyle = TextStyle(
    fontSize: 15.0,
  );

  @override
  Widget build(BuildContext context) {
    final double containerWidth =
        width ?? MediaQuery.sizeOf(context).width * 0.90;

    return GestureDetector(
      onTap: onTap ?? () {},
      child: Container(
        width: containerWidth,
        height: height,
        decoration: BoxDecoration(
            borderRadius: borderRadius,
            gradient: LinearGradient(
                colors: [color1 ?? defaultColor1, color2 ?? defaultColor2],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight),
            boxShadow: _defaultBoxShadow),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: edgeInsets,
              child: Text(
                title,
                style:
                    titleStyle ?? _defaultTitleStyle.copyWith(color: textColor),
              ),
            ),
            if (subtitle != null)
              Padding(
                padding: edgeInsets,
                child: Text(
                  subtitle ?? "",
                  style: subtitleStyle ??
                      _subtitleStyle.copyWith(color: subtitleColor),
                ),
              )
          ],
        ),
      ),
    );
  }
}
