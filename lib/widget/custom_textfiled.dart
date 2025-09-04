// ignore_for_file: deprecated_member_use, unnecessary_null_in_if_null_operators

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../config/textstyle.dart';

class CustomTextField extends StatelessWidget {
  final String? hintText;
  final TextEditingController? textEditingController;
  final bool isObsecure;
  final Widget? sufix;
  final Widget? prefix;
  final TextInputType? inputType;
  final String label;

  const CustomTextField({
    Key? key,
    this.hintText,
    this.textEditingController,
    this.isObsecure = false,
    this.sufix,
    this.inputType,
    this.prefix,
    required this.label,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: HexColor(AppTheme.grayColorString!),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 60,
          width: Get.width,
          child: TextFormField(
            keyboardType: inputType,
            obscureText: isObsecure,
            controller: textEditingController,
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.only(
                top: 15,
                left: 14,
                right: 14,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Theme.of(context).dividerColor),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Theme.of(context).dividerColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: HexColor(AppTheme.primaryColorString!),
                ),
              ),
              suffixIcon: sufix ?? null,
              prefixIcon: prefix ?? null,
              hintText: hintText,
              hintStyle: Theme.of(context).textTheme.bodyLarge!.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: Theme.of(context).dividerColor,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class CustomCircleTextField extends StatelessWidget {
  final String? hintText;
  final TextEditingController? textEditingController;
  final bool isObsecure;
  final Widget? sufix;
  final Widget? prefix;
  final TextInputType? inputType;
  final String label;

  const CustomCircleTextField({
    Key? key,
    this.hintText,
    this.textEditingController,
    this.isObsecure = false,
    this.sufix,
    this.inputType,
    this.prefix,
    required this.label,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: HexColor(AppTheme.grayColorString!),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 60,
          width: Get.width,
          child: TextFormField(
            keyboardType: inputType,
            obscureText: isObsecure,
            controller: textEditingController,
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.only(
                top: 15,
                left: 14,
                right: 14,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(50),
                borderSide: BorderSide(color: Theme.of(context).dividerColor),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(50),
                borderSide: BorderSide(color: Theme.of(context).dividerColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(50),
                borderSide: BorderSide(
                  color: HexColor(AppTheme.primaryColorString!),
                ),
              ),
              suffixIcon: sufix ?? null,
              prefixIcon: prefix ?? null,
              hintText: hintText,
              hintStyle: Theme.of(context).textTheme.bodyLarge!.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: Theme.of(context).dividerColor,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class UnderlineTextField extends StatefulWidget {
  final String text;
  final TextEditingController controller;
  final Widget? sufix;
  final EdgeInsetsGeometry? contentPadding;
  const UnderlineTextField({
    super.key,
    required this.text,
    required this.controller,
    this.sufix,
    this.contentPadding,
  });

  @override
  State<UnderlineTextField> createState() => _UnderlineTextFieldState();
}

class _UnderlineTextFieldState extends State<UnderlineTextField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      decoration: InputDecoration(
        suffixIcon: widget.sufix ?? null,
        contentPadding:
            widget.contentPadding ?? const EdgeInsets.only(left: 0, right: 0),
        border: UnderlineInputBorder(
          borderSide: BorderSide(
            color: Theme.of(context).dividerColor.withOpacity(0.5),
          ),
        ),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: Theme.of(context).dividerColor.withOpacity(0.5),
          ),
        ),
        hintText: widget.text,
        hintStyle: Theme.of(context).textTheme.bodyLarge!.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: Theme.of(context).dividerColor,
        ),
      ),
    );
  }
}
