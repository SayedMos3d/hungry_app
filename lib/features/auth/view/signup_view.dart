import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry_app/core/constants/app_colors.dart';
import 'package:hungry_app/shared/custom_text.dart';
import 'package:hungry_app/shared/custom_text_field.dart';

import '../widgets/custon_auth_botton.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  TextEditingController _namecontroller = TextEditingController();
  TextEditingController _emailcontroller = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
  TextEditingController _confermPasswordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Center(
          child: Form(
            key: formKey,
            child: Column(

              children: [
                Gap(100),

                SvgPicture.asset('assets/logo/Hungry_.svg'),

                Gap(60),
                CustomText(text: 'Create Account ,Discover The Fast Food ',
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w700),
                Gap(70),
                CustomTextField(hint: 'name', isPassword: false, controller: _namecontroller),
                Gap(20),

                CustomTextField(hint: 'email', isPassword: false, controller: _emailcontroller),
                Gap(20),
                CustomTextField(hint: 'password', isPassword: true, controller: _passwordController),
                Gap(20),

                CustomTextField(hint: 'confermPassword', isPassword: true, controller: _confermPasswordController),
                Gap(20),
                CustonAuthBotton(
                  text: 'signUp',
                onTap: (){
                  if(formKey.currentState!.validate()){
                    print('valid');
                  }},),


              ],
            ),
          ),
        ),
      ),

    );
  }
}
