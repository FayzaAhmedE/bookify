import 'package:bookify/core/constants/assets_data.dart';
import 'package:bookify/core/theme/app_colors.dart';
import 'package:flutter/widgets.dart';

class CustomErrorWidget extends StatelessWidget {
  const CustomErrorWidget({super.key, required this.errMsg});
  final String errMsg;

  @override
  Widget build(BuildContext context) {
    return  Align(
      alignment: Alignment.center,
      child: Text(errMsg, style: TextStyle(
        color: AppColors.borderLight,
        fontSize: 50,
        fontFamily: AssetsData.kGTSectraFineFont,
        fontWeight: FontWeight.bold
      ),),
    );
  }
}
