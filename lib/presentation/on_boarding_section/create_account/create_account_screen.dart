import 'package:dio/dio.dart';
import 'package:ecommerce_seller/presentation/on_boarding_section/otp/otp_screen2.dart';
import 'package:ecommerce_seller/presentation/widgets/button_widgets.dart';
import 'package:ecommerce_seller/utilz/colors.dart';
import 'package:ecommerce_seller/utilz/sized_box.dart';
import 'package:ecommerce_seller/utilz/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../model/account_model.dart';
import '../../../service/api-service.dart';

class CreateAccountScreen extends StatelessWidget {
  CreateAccountScreen({super.key});
  final TextEditingController _nameController=TextEditingController();
  final TextEditingController _emailController=TextEditingController();
  final TextEditingController _mobileController=TextEditingController();
  final TextEditingController _passwordController=TextEditingController();
  final ApiService _apiService = ApiService();
  void _register(BuildContext context) {
    final account = Account(
      name: _nameController.text,
      email: _emailController.text,
      mobile: _mobileController.text,
      password: _passwordController.text,
    );
    _apiService.createAccount(account,context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Column(
            children: [
              SizedBox(
                height: Adaptive.h(5),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back)),
                  Text(
                    'Back',
                    style: GoogleFonts.poppins(
                        fontSize: 14.px, color: buttonColor),
                  ),
                  // SizedBox(width: Adaptive.w(5),),
                  Text(
                    'Login',
                    style: GoogleFonts.poppins(
                        fontSize: 14.px, color: buttonColor),
                  ),
                ],
              ),
              sizedBoxHeight40,
              Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Create an account',
                    style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600, fontSize: 30.px),
                  )),
              sizedBoxHeight50,
              CreateAccountWidget(controller: _nameController,label: 'Name', hintText: 'Name'),
              sizedBoxHeight30,
              CreateAccountWidget(controller: _mobileController,
                  label: 'Mobile Number', hintText: 'Mobile Number *'),
              sizedBoxHeight30,
              CreateAccountWidget(controller: _emailController,label: 'Email', hintText: 'Email *'),
              sizedBoxHeight30,
              CreateAccountWidget(controller: _passwordController,label: 'Password', hintText: 'Password *'),
              sizedBoxHeight30,
              Text(
                'We will send you an SMS to verify your email & mobile number',
                style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w300, fontSize: 10.3.px),
              ),
              sizedBoxHeight40,
              GestureDetector(
                onTap: () {
                  if(_mobileController.text.trim().isNotEmpty){
                    _register(context);
                  }
                  else{
                    showSnackBar(context, "Please Enter Mobile Number");
                  }
          print("eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee");

                  
                },
                child: ButtonWidget(
                  backgroundColor: buttonColor,
                  title: 'CREATE ACCOUNT',
                  textColor: whiteColor,
                  heights: Adaptive.h(6),
                ),
              ),
              sizedBoxHeight20,
              InkWell(
                onTap: () {
                  // Get.to(()=> CreateAccountScreeen());
                },
                child: RichText(
                    text: TextSpan(children: [
                  TextSpan(
                    text: 'By continuing, I agree of the',
                    style: GoogleFonts.roboto(
                      color: Color(0XFF505050),
                    ),
                  ),
                  TextSpan(
                      text: ' Terms of Use',
                      style: GoogleFonts.roboto(
                          color: buttonColor,
                          fontWeight: FontWeight.w500,
                          fontSize: 14.px)),
                  TextSpan(
                    text: '&',
                    style: GoogleFonts.roboto(
                      color: Color(0XFF505050),
                    ),
                  ),
                  TextSpan(
                    text: ' Privacy \npolicy ',
                    style: GoogleFonts.roboto(
                        color: buttonColor,
                        fontWeight: FontWeight.w500,
                        fontSize: 14.px),
                  ),
                ])),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CreateAccountWidget extends StatelessWidget {
  const CreateAccountWidget(
      {super.key, required this.label, required this.hintText,required this.controller});
  final String label;
  final String hintText;
  final TextEditingController controller;
  @override
  Widget build(BuildContext context) {
    return TextField(
      inputFormatters:label=="Mobile Number"? <
          TextInputFormatter>[

        FilteringTextInputFormatter
            .allow(RegExp(r'^\d*?\d*$')),
        LengthLimitingTextInputFormatter(10),
      ]:null,
    controller: controller,
      decoration: InputDecoration(

          // label: Text('Mobile Number'),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: grey.withOpacity(0.3))),
          labelText: label,
          labelStyle: GoogleFonts.poppins(
              fontWeight: FontWeight.w500, fontSize: 14.px, color: black),
          border: OutlineInputBorder(
              borderSide: BorderSide(
                color: black,
              ),
              borderRadius: BorderRadius.circular(10)),

          //  border: OutlineInputBorder(borderSide: BorderSide.none),
          hintText: hintText,
          hintStyle: TextStyle(
            color: grey.withOpacity(0.3),
          ),
          contentPadding: EdgeInsets.all(10)),

    );
  }
}
