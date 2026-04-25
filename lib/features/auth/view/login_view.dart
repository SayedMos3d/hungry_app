import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry_app/core/constants/app_colors.dart';
import 'package:hungry_app/shared/custom_text.dart';
import 'package:hungry_app/shared/custom_text_field.dart';

import '../widgets/custon_auth_botton.dart';

class LoginView extends StatelessWidget {
   LoginView({super.key});
  TextEditingController _emailController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.primary,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Form(
              key:formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Gap(100),
                  SvgPicture.asset('assets/logo/Hungry_.svg'),
                  Gap(10),
                  CustomText(text: 'Wellcom Back ,Discover The Fast Food ',
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700),
                  Gap(70),
                  CustomTextField(hint: "email",
                    isPassword: false,
                    controller: _emailController,),
                  Gap(30),
                  CustomTextField(hint: "password",
                    isPassword: true,
                    controller: _passwordController,),
                  Gap(30),

                  CustonAuthBotton(
                    text: 'login',
                    onTap: (){
                      if(formKey.currentState!.validate()){
                        print('valid');
                      }},),

                ],
              ),
            ),
            
          ),
        ),

      ),
    );
  }
}
