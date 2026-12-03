import 'package:flutter/widgets.dart';

import 'tokens.dart';

double appBottomNavInset(BuildContext context) {
  return AppSizes.navHeight +
      AppSizes.navOverhang +
      AppSpacing.lg * 2 +
      MediaQuery.paddingOf(context).bottom;
}
