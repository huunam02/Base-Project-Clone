import '/config/global_text_style.dart';
import '/lang/l.dart';
import '/screen/navbar/controller/navbar_controller.dart';
import '/screen/setting/setting.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class NavbarScreen extends StatefulWidget {
  const NavbarScreen({super.key});

  @override
  State<NavbarScreen> createState() => _NavbarScreenState();
}

class _NavbarScreenState extends State<NavbarScreen> {
  int _selectedIndex = 0;
  final List<Widget> _screens = [
    Container(),
    Container(),
    Container(),
    SettingScreen(),
  ];

  final navbarCtl = Get.find<NavbarController>();

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/bg.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            Expanded(child: _screens[_selectedIndex]),
            Obx(
              () => navbarCtl.isShow.value
                  ? ClipRRect(
                      borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(16.0),
                          topRight: Radius.circular(16.0)),
                      child: BottomAppBar(
                        height: 80,
                        color: const Color(0xFF1D273E),
                        child: Row(
                          children: [
                            buildNavBarItem(
                              _selectedIndex == 0
                                  ? "assets/icons/ic_journal_choice.svg"
                                  : "assets/icons/ic_journal.svg",
                              L.journal.tr,
                              0,
                            ),
                            buildNavBarItem(
                              _selectedIndex == 1
                                  ? "assets/icons/ic_dream_choice.svg"
                                  : "assets/icons/ic_dream.svg",
                              L.dreams.tr,
                              1,
                            ),
                            buildNavBarItem(
                              _selectedIndex == 2
                                  ? "assets/icons/ic_chat_choice.svg"
                                  : "assets/icons/ic_chat.svg",
                              L.chat.tr,
                              2,
                            ),
                            buildNavBarItem(
                              _selectedIndex == 3
                                  ? "assets/icons/ic_setting_choice.svg"
                                  : "assets/icons/ic_setting.svg",
                              L.settings.tr,
                              3,
                            ),
                          ],
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            )
          ],
        ),
      ),
    );
  }

  Widget buildNavBarItem(String icon, String label, int index) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          _onItemTapped(index);
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              icon,
              height: 20,
              width: 20,
              fit: BoxFit.cover,
            ),
            const SizedBox(
              height: 4.0,
            ),
            Text(
              label,
              style: _selectedIndex == index
                  ? GlobalTextStyles.font12w400BlackPoppins
                  : GlobalTextStyles.font12w400WhitePoppins,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
