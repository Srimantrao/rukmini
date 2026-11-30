// ignore_for_file: file_names, strict_top_level_inference, unnecessary_non_null_assertion, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rukmini/controller/api/call/call_api.dart';
import 'package:rukmini/controller/api/controllers/drawer/home/pendingTransaction/pending_transaction_controller.dart';
import 'package:rukmini/view/utils/app_color.dart';
import 'package:rukmini/view/utils/app_icon.dart';
import 'package:rukmini/view/utils/app_size.dart';
import 'package:rukmini/view/utils/app_string.dart';
import 'package:rukmini/view/utils/widget/appBar.dart';
import 'package:rukmini/view/utils/widget/drawer.dart';
import 'package:rukmini/view/utils/widget/fullScreen.dart';
import 'package:shimmer/shimmer.dart';

class DueGirvi extends StatefulWidget {
  const DueGirvi({super.key});

  @override
  State<DueGirvi> createState() => _DueGirviState();
}

class _DueGirviState extends State<DueGirvi> {
  final pendingTransactionController = Get.put(PendingTransactionController());
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    if (Get.currentRoute.contains('/dueOverGirvi')) {
      pendingTransactionController.currentFilter.value = '2';
    } else {
      pendingTransactionController.currentFilter.value = '1';
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      CallApi.callPendingTransaction(
        isRefresh: true,
        isFilterer: pendingTransactionController.currentFilter.value,
      );
    });

    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!pendingTransactionController.isLoadMore.value &&
            pendingTransactionController.hasMoreData.value) {
          CallApi.callPendingTransaction(
            isLoadMoreAction: true,
            isFilterer: pendingTransactionController.currentFilter.value,
            search: pendingTransactionController.searchTextController.text,
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Fullscreen(
        drawer: homeDrawer(),
        isPadding: false,
        appBar: appBar(
          back: true,
          title: pendingTransactionController.isSearching.value
              ? _buildNameSearchField()
              : pendingTransactionController.isLocalitySearching.value
              ? _buildLocalitySearchField()
              : AppString.pendingTransaction,
          searchIcon: !pendingTransactionController.isLocalitySearching.value,
          searchOnPressed: () {
            pendingTransactionController.isSearching.value =
                !pendingTransactionController.isSearching.value;
            if (!pendingTransactionController.isSearching.value) {
              pendingTransactionController.searchTextController.clear();
              CallApi.callPendingTransaction(
                isRefresh: true,
                isFilterer: pendingTransactionController.currentFilter.value,
              );
            }
          },
        ),
        child: Column(
          children: [_buildLegendBar(), listOfPendingTransaction()],
        ),
      );
    });
  }

  Widget listOfPendingTransaction() {
    final bool isDesktopOrTablet = AppSize.isDesktop || AppSize.isTablet;

    return Expanded(
      child: Obx(() {
        if (pendingTransactionController.isLoading.value &&
            pendingTransactionController.pendingTransactionList.isEmpty) {
          return _buildShimmerLoading();
        }
        if (pendingTransactionController.pendingTransactionList.isEmpty) {
          return Center(
            child: Text(
              AppString.noDataFound,
              style: TextStyle(
                color: AppColor.subText,
                fontSize: AppSize.size15,
                fontWeight: FontWeight.w500,
              ),
            ),
          );
        }

        final list = pendingTransactionController.pendingTransactionList;

        if (isDesktopOrTablet) {
          return RefreshIndicator(
            onRefresh: () => CallApi.callPendingTransaction(
              isRefresh: true,
              isFilterer: pendingTransactionController.currentFilter.value,
              search: pendingTransactionController.searchTextController.text,
            ),
            child: GridView.builder(
              controller: _scrollController,
              padding: EdgeInsets.all(AppSize.p16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: AppSize.isDesktop ? 3 : 2,
                crossAxisSpacing: AppSize.p16,
                mainAxisSpacing: AppSize.p16,
                mainAxisExtent: 120,
              ),
              itemCount: list.length +
                  (pendingTransactionController.isLoadMore.value ? 1 : 0),
              itemBuilder: (context, index) {
                if (index < list.length) {
                  return _buildCard(list[index], isGrid: true);
                } else {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CircularProgressIndicator(
                        color: AppColor.dashboardGold,
                      ),
                    ),
                  );
                }
              },
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () => CallApi.callPendingTransaction(
            isRefresh: true,
            isFilterer: pendingTransactionController.currentFilter.value,
            search: pendingTransactionController.searchTextController.text,
          ),
          child: ListView.separated(
            controller: _scrollController,
            padding: EdgeInsets.all(AppSize.p12),
            itemCount: list.length +
                (pendingTransactionController.isLoadMore.value ? 1 : 0),
            separatorBuilder: (context, index) =>
                const SizedBox(height: 10),
            itemBuilder: (context, index) {
              if (index < list.length) {
                return _buildCard(list[index], isGrid: false);
              } else {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CircularProgressIndicator(
                      color: AppColor.dashboardGold,
                    ),
                  ),
                );
              }
            },
          ),
        );
      }),
    );
  }

  Widget _buildLegendBar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppSize.p16, vertical: AppSize.p10),
      decoration: BoxDecoration(
        color: AppColor.cardBg,
        border: Border(
          bottom: BorderSide(color: AppColor.border),
        ),
      ),
      child: Row(
        children: [
          _buildLegendItem(
            AppColor.yellow,
            AppString.duedateover,
            onTap: () {
              pendingTransactionController.currentFilter.value = '1';
              CallApi.callPendingTransaction(
                isRefresh: true,
                isFilterer: pendingTransactionController.currentFilter.value,
              );
            },
          ),
          const SizedBox(width: 24),
          _buildLegendItem(
            AppColor.orange,
            AppString.oneyearup,
            onTap: () {
              pendingTransactionController.currentFilter.value = '2';
              CallApi.callPendingTransaction(
                isRefresh: true,
                isFilterer: pendingTransactionController.currentFilter.value,
              );
            },
          ),
          const Spacer(),
          GestureDetector(
            onTap: () {
              pendingTransactionController.currentFilter.value = null;
              pendingTransactionController.searchTextController.clear();
              CallApi.callPendingTransaction(
                isRefresh: true,
                isFilterer: pendingTransactionController.currentFilter.value,
              );
            },
            child: Text(
              AppString.clear,
              style: TextStyle(
                color: AppColor.dashboardGold,
                fontWeight: FontWeight.w600,
                fontSize: AppSize.size12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(Color color, String label, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: AppSize.size14,
            height: AppSize.size14,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          SizedBox(width: AppSize.p8),
          Text(
            label,
            style: TextStyle(
              fontSize: AppSize.size14,
              color: AppColor.mainText,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(var data, {bool isGrid = false}) {
    Color indicatorColor = AppColor.orange;
    if (pendingTransactionController.currentFilter.value == '1') {
      indicatorColor = AppColor.yellow;
    } else if (pendingTransactionController.currentFilter.value == '2') {
      indicatorColor = AppColor.oneYearup;
    }

    return Container(
      decoration: BoxDecoration(
        color: AppColor.cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColor.border),
        boxShadow: [
          BoxShadow(
            color: AppColor.black.withOpacity(AppColor.isDark ? 0.3 : 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                width: 5,
                color: indicatorColor,
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              data.custName ?? "null",
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: AppSize.p16 * 1.025,
                                color: AppColor.mainText,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Text(
                            data.uniqueId ?? "",
                            style: TextStyle(
                              color: AppColor.dashboardGold,
                              fontWeight: FontWeight.bold,
                              fontSize: AppSize.size15,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: AppSize.p10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildDetailItem(
                            AppIcon.date,
                            data.girviDate ?? "01 JAN 1970",
                          ),
                          _buildDetailItem(
                            AppIcon.calendar,
                            data.dueDate ?? "22 JUL 2026",
                          ),
                        ],
                      ),
                      SizedBox(height: AppSize.p8 * 0.75),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildDetailItem(
                            AppIcon.rupee,
                            data.givenAmt ?? "0.00",
                          ),
                          _buildDetailItem(
                            AppIcon.wallet,
                            data.balance?.toString() ?? "0",
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailItem(IconData icon, String value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: AppColor.dashboardGold),
        SizedBox(width: AppSize.p8 * 0.75),
        Text(
          value,
          style: TextStyle(
            color: AppColor.mainText,
            fontSize: AppSize.size14,
            fontFamily: 'Poppins',
          ),
        ),
      ],
    );
  }

  Widget _buildShimmerLoading() {
    return Shimmer.fromColors(
      baseColor: AppColor.isDark
          ? AppColor.shimmerBaseDark
          : AppColor.baseColor,
      highlightColor: AppColor.isDark
          ? AppColor.shimmerHighlightDark
          : AppColor.highlightColor,
      child: ListView.builder(
        itemCount: 8,
        padding: EdgeInsets.all(AppSize.p12),
        itemBuilder: (context, index) {
          return Container(
            height: 100,
            margin: const EdgeInsets.symmetric(vertical: 5),
            decoration: BoxDecoration(
              color: AppColor.cardBg,
              borderRadius: BorderRadius.circular(12),
            ),
          );
        },
      ),
    );
  }

  Widget _buildNameSearchField() {
    return TextField(
      controller: pendingTransactionController.searchTextController,
      autofocus: true,
      style: const TextStyle(color: AppColor.white),
      cursorColor: AppColor.white,
      decoration: InputDecoration(
        hintText: AppString.searchName,
        hintStyle: TextStyle(color: AppColor.white.withOpacity(0.7)),
        border: InputBorder.none,
      ),
      onChanged: (value) {
        CallApi.callPendingTransaction(
          isRefresh: true,
          search: value,
          isFilterer: pendingTransactionController.currentFilter.value,
          locality: pendingTransactionController.localityTextController.text,
        );
      },
    );
  }

  Widget _buildLocalitySearchField() {
    return TextField(
      controller: pendingTransactionController.localityTextController,
      autofocus: true,
      style: const TextStyle(color: AppColor.white),
      cursorColor: AppColor.white,
      decoration: InputDecoration(
        hintText: AppString.searchLocality,
        hintStyle: TextStyle(color: AppColor.white.withOpacity(0.7)),
        border: InputBorder.none,
      ),
      onChanged: (value) {
        CallApi.callPendingTransaction(
          isRefresh: true,
          locality: value,
          isFilterer: pendingTransactionController.currentFilter.value,
          search: pendingTransactionController.searchTextController.text,
        );
      },
    );
  }
}
