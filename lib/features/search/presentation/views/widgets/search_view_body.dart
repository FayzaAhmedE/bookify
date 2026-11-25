import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/constants/assets_data.dart';
import 'package:bookify/core/theme/app_text_styles.dart';
import 'package:bookify/core/utils/extensions.dart';
import 'package:bookify/features/search/presentation/views/widgets/search_result_list_view.dart';
import 'package:bookify/features/search/presentation/views/widgets/custom_text_field.dart';
import 'package:material_ui/material_ui.dart';

class SearchViewBody extends StatelessWidget {
  const SearchViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomTextField(),
          const SizedBox(height: 30),
          Text('Results', style: AppTextStyles.textStyle20.copyWith(
            fontFamily: AssetsData.kGTSectraFineFont,
            fontSize: 24
          ),),
          AppSizes.gapH16,
          const Expanded(child: SearchResultListView()),
        ],
      ),
    );
  }
}
