import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/rolling_number.dart';
import 'package:jet_order/app/config/animations/stagger_in.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/extensions/price_extension.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/buttons/primary_button.dart';
import 'package:jet_order/app/config/layouts/cards/jet_card.dart';
import 'package:jet_order/app/config/layouts/headers/page_header.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/layouts/states/app_state_builder.dart';
import 'package:jet_order/app/config/layouts/states/jet_toast.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/bloc/data/data_state.dart';
import 'package:jet_order/app/core/data/models/wallet_transaction.dart';
import 'package:jet_order/app/core/data/repositories/catalog_repository.dart';
import 'package:jet_order/app/core/dependencies/injection.dart';
import 'package:jet_order/app/features/wallet/controller/wallet_cubit.dart';
import 'package:jet_order/app/features/wallet/view/wallet_widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `Wallet`: the balance counts up, the donut draws on.
class WalletPage extends StatelessWidget {
  /// Creates the page.
  const WalletPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return BlocProvider(
      create: (_) => WalletCubit(getIt<CatalogRepository>())..load(),
      child: Scaffold(
        body: SafeArea(
          child: ListView(
            physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
            children: [
              PageHeader(
                title: t.wallet.title,
                titleStart: 35.w,
                subtitle: Text(t.wallet.subtitle, style: AppTextStyle.subtitle1),
              ),
              SizedBox(height: 25.h),
              Padding(
                padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    StaggerIn(index: 2, child: Text(t.wallet.balance, style: AppTextStyle.subtitle2)),
                    SizedBox(height: 6.h),
                    StaggerIn(
                      index: 3,
                      child: CountUp(
                        value: WalletCubit.balance,
                        builder: (v) => Text(v.jod, style: AppTextStyle.h3.copyWith(height: 1.1)),
                      ),
                    ),
                    SizedBox(height: 18.h),
                    StaggerIn(
                      index: 4,
                      child: Row(
                        children: [
                          Expanded(
                            child: PrimaryButton(
                              label: t.wallet.deposited,
                              outlined: true,
                              icon: AppAssets.depositedIcon,
                              height: 42.h,
                              onPressed: () => JetToast.show(context, t.wallet.deposited),
                            ),
                          ),
                          SizedBox(width: 18.w),
                          Expanded(
                            child: PrimaryButton(
                              label: t.wallet.withdraw,
                              icon: AppAssets.withdrawIcon,
                              height: 42.h,
                              onPressed: () => JetToast.show(context, t.wallet.withdraw),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 25.h),
                    SectionTitle(
                      t.wallet.statistics,
                      trailing: Row(
                        children: [
                          Text(t.wallet.today.toUpperCase(), style: AppTextStyle.subtitle2Bold),
                          AppSvg(AppAssets.arrowIcon, size: 18.r),
                        ],
                      ),
                    ),
                    SizedBox(height: 15.h),
                    StaggerIn(
                      index: 5,
                      child: JetCard(
                        padding: EdgeInsetsDirectional.symmetric(horizontal: 15.w, vertical: 15.h),
                        child: Row(
                          children: [
                            const WalletDonut(share: 0.4),
                            SizedBox(width: 30.w),
                            Expanded(
                              child: Column(
                                children: [
                                  _Legend(color: colors.tertiary, label: t.wallet.deposited, value: WalletCubit.deposited),
                                  SizedBox(height: 10.h),
                                  _Legend(color: colors.secondary, label: t.wallet.withdraw, value: WalletCubit.withdrawn),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 25.h),
                    SectionTitle(t.wallet.transactions, trailing: Text(t.common.seeAll.toUpperCase(), style: AppTextStyle.subtitle2Bold)),
                    SizedBox(height: 15.h),
                    BlocBuilder<WalletCubit, DataState<List<WalletTransaction>>>(
                      builder: (context, state) => AppStateBuilder<List<WalletTransaction>>(
                        state: state,
                        onRetry: context.read<WalletCubit>().load,
                        loading: const AppLoadingLayout(rows: 2, rowHeight: 110, padding: EdgeInsetsDirectional.zero),
                        builder: (context, list) => Column(
                          children: [
                            for (final (i, tx) in list.indexed)
                              Padding(
                                padding: EdgeInsetsDirectional.only(bottom: 15.h),
                                child: StaggerIn(
                                  index: i,
                                  child: TransactionCard(tx: tx),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.color, required this.label, required this.value});

  final Color color;
  final String label;
  final double value;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Container(
        width: 8.r,
        height: 8.r,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
      SizedBox(width: 8.w),
      Expanded(child: Text(label, style: AppTextStyle.subtitle2)),
      CountUp(
        value: value,
        builder: (v) => Text(v.jod, style: AppTextStyle.h4.copyWith(height: 1)),
      ),
    ],
  );
}
