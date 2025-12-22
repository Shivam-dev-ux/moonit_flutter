import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:line_icons/line_icons.dart';
import 'package:moonit/app/theams/app_colors.dart';
import 'package:moonit/app/utils/image_const/image_constant.dart';

class HomePageAppBar extends StatefulWidget {
  final String dropDownValue;
  final List<String> dropDownItems;
  final Function onDropDownValueChange;

  const HomePageAppBar({
    super.key,
    required this.dropDownValue,
    required this.dropDownItems,
    required this.onDropDownValueChange
  });

  @override
  State<HomePageAppBar> createState() => _HomePageAppBarState();
}

class _HomePageAppBarState extends State<HomePageAppBar> {
  final TextEditingController _searchTextController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: primaryColor.withValues(alpha: 0.5),
            blurRadius: 10,
            offset: Offset(0, 4),
          )
        ],
      ),
      child: AppBar(
        backgroundColor: whiteColor,
        elevation: 2,
        leadingWidth: 100,
        actionsPadding: EdgeInsets.only(right: 16),
        surfaceTintColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Image.asset(SplashImages.SPLASH_LOGO),
        ),
        actions: [
          Icon(LineIcons.user),
          Icon(LineIcons.shoppingBag)
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(38),
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 16).copyWith(bottom: 8),
            height: 38,
            decoration: BoxDecoration(
              color: whiteColor,
              border: Border.all(color: bottomUnselectIconColor, width: 0.5),
              borderRadius: BorderRadius.circular(10)
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Flexible(
                  child: SizedBox(
                    height: 38,
                    child: Align(
                      alignment: Alignment.center,
                      child: TextField(
                        textAlignVertical: TextAlignVertical.center,
                        decoration: InputDecoration(
                          hintText: "textField/search/hintText".tr,
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(horizontal: 12),
                          border: InputBorder.none,
                          hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(color: shimmerColor, fontWeight: FontWeight.w400)
                        ),
                        controller: _searchTextController,
                      ),
                    ),
                  ),
                ),
                VerticalDivider(width: 1, thickness: 1, color: bottomUnselectIconColor, indent: 5, endIndent: 5),
                DropdownButtonHideUnderline(
                  child: DropdownButton2<String>(
                    isExpanded: true,
                    items: widget.dropDownItems.map((String item) => DropdownMenuItem<String>(
                      value: item,
                      child: Text(item, style: TextStyle(fontSize: 14)),
                    )).toList(),
                    value: widget.dropDownValue,
                    onChanged: (String? value) => widget.onDropDownValueChange(value),
                    buttonStyleData: ButtonStyleData(
                      padding: EdgeInsets.symmetric(horizontal: 4),
                      height: 40,
                      width: Get.width * 0.3
                    ),
                    menuItemStyleData: const MenuItemStyleData(height: 40)
                  )),
                Container(
                  height: 38,
                  width: Get.width * 0.15,
                  decoration: BoxDecoration(
                    color: secondaryColor,
                    borderRadius: BorderRadius.only(topRight: Radius.circular(10), bottomRight: Radius.circular(10)),
                    border: Border.all(color: yellowPaletteColor, width: 1)
                  ),
                  child: Icon(LineIcons.search),
                )
              ],
            ),
          )),
      ),
    );
  }
}