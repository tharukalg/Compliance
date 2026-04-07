import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/app_color.dart';


Widget myText({
  required String text,
  TextStyle? style,
  TextAlign textAlign = TextAlign.start,
}) {
  return Text(
    text,
    style: style,
    textAlign: textAlign,
    overflow: TextOverflow.ellipsis,
  );
}


Widget textField({
  required String hintText,
  TextEditingController? controller,
  String? Function(String?)? validator,
  TextInputType inputType = TextInputType.text,
}) {
  return Padding(
    padding: EdgeInsets.only(bottom: Get.height * 0.02),
    child: TextFormField(
      keyboardType: inputType,
      controller: controller,
      validator: validator,
      decoration: InputDecoration(
        hintText: hintText,
        
        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
      ),
    ),
  );
}

Widget myTextField({
  required String hintText,
  String? iconPath,
  bool isObscure = false,
  TextEditingController? controller,
  String? Function(String?)? validator,
  TextInputType keyboardType = TextInputType.text,
}) {
  return Container(
    // --- Box Shadow Logic ---
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10.0),
      boxShadow: [
        BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(2, 4))
      ],
    ),
    child: TextFormField(
      validator: validator,
      obscureText: isObscure,
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(vertical: 15),
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 16),
        hintText: hintText,
        prefixIcon: iconPath != null
            ? Padding(
          padding: const EdgeInsets.all(12.0), // Padding to keep icon size neat
          child: Image.asset(iconPath, height: 20),
        )
            : null,
        filled: true,
        fillColor: Colors.white,
        // Set border to none so the Container's shadow isn't interrupted
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide.none,
        ),
      ),
      style: const TextStyle(fontSize: 16),
    ),
  );
}

Widget elevatedButton({
  required String text,
  VoidCallback? onPressed,
}) {
  return SizedBox(
    width: double.infinity, 
    height: 50,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.darkgreen,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        textStyle: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
      ),
      onPressed: onPressed,
      child: Text(text),
    ),
  );
}


Widget labelTextField({
  required String label,
  String? hintText,
  TextEditingController? controller,
}) {
  return Padding(
    padding: const EdgeInsets.only(top: 20),
    child: TextFormField(
      controller: controller,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        labelText: label,
        hintText: hintText,
      ),
    ),
  );
}