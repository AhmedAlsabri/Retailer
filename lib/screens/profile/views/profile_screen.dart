import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:retailer/components/network_image_with_loader.dart';
import 'package:retailer/constants.dart';
import 'package:retailer/route/route_constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'components/profile_card.dart';
import 'components/profile_menu_item_list_tile.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final errorColor = Colors.red; 
 // Use final instead of const
 int idwhoseler=0;
 String namewhoseler='';
 String logoewhoseler='';
Future<void> retrieveuserInfo() async {
    //WidgetsFlutterBinding.ensureInitialized();
    SharedPreferences prefs1 = await SharedPreferences.getInstance();
    idwhoseler = prefs1.getInt('idwhoseler') ?? 0;
     namewhoseler = prefs1.getString('namewhoseler').toString() ?? "0";
     logoewhoseler = prefs1.getString('logoewhoseler').toString() ?? "0";
    // form_name = prefs1.getString('formname').toString() ?? "0";
  }

  @override
  Widget build(BuildContext context) {
    final isRTL = Directionality.of(context) == TextDirection.rtl;
 retrieveuserInfo();
    return Scaffold(
      body: ListView(
        children: [
          ProfileCard(
            name:namewhoseler,
            email: idwhoseler.toString(),
            imageSrc: logoewhoseler,
            press: () {

              Navigator.pushNamed(context, userInfoScreenRoute);
            },
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: defaultPadding, vertical: defaultPadding * 1.5),
            child: GestureDetector(
              onTap: () {},
              child: const AspectRatio(
                aspectRatio: 1.8,
                child:
                    NetworkImageWithLoader("https://i.imgur.com/dz0BBom.png"),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
            child: Text(
              isRTL ? "الحساب" : "Account",
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
          const SizedBox(height: defaultPadding / 2),
          // ProfileMenuListTile(
          //   text: isRTL ? "الطلبات" : "Orders",
          //   svgSrc: "assets/icons/Order.svg",
          //   press: () {
          //     Navigator.pushNamed(context, ordersScreenRoute);
          //   },
          // ),
          // ProfileMenuListTile(
          //   text: isRTL ? "الإرجاع" : "Returns",
          //   svgSrc: "assets/icons/Return.svg",
          //   press: () {},
          // ),
          
        
          ProfileMenuListTile(
            text: isRTL ? "العناوين" : "Addresses",
            svgSrc: "assets/icons/Address.svg",
            press: () {
              Navigator.pushNamed(context, addressesScreenRoute);
            },
          ),
          const SizedBox(height: defaultPadding),
          const SizedBox(height: defaultPadding),
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: defaultPadding, vertical: defaultPadding / 2),
            child: Text(
              isRTL ? "المساعدة والدعم" : "Help & Support",
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
          ProfileMenuListTile(
            text: isRTL ? "احصل على المساعدة" : "Get Help",
            svgSrc: "assets/icons/Help.svg",
            press: () {
              Navigator.pushNamed(context, getHelpScreenRoute);
            },
          ),
          ProfileMenuListTile(
            text: isRTL ? "الأسئلة المتكررة" : "FAQ",
            svgSrc: "assets/icons/FAQ.svg",
            press: () {},
            isShowDivider: false,
          ),
          const SizedBox(height: defaultPadding),

          // Log Out
          ListTile(
            onTap: () {},
            minLeadingWidth: 24,
            leading: SvgPicture.asset(
              "assets/icons/Logout.svg",
              height: 24,
              width: 24,
              colorFilter: ColorFilter.mode(
                errorColor, // Using the final errorColor here
                BlendMode.srcIn,
              ),
            ),
            title: Text(
              isRTL ? "تسجيل الخروج" : "Log Out",
              style: TextStyle(color: errorColor, fontSize: 14, height: 1),
            ),
          )
        ],
      ),
    );
  }
}
