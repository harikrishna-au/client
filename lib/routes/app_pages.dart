import 'package:flutter_getx_boilerplate/modules/auth/auth.dart';
import 'package:flutter_getx_boilerplate/modules/home/home.dart';
import 'package:flutter_getx_boilerplate/modules/me/cards/cards_screen.dart';
import 'package:flutter_getx_boilerplate/modules/modules.dart';
import 'package:flutter_getx_boilerplate/modules/users/users_binding.dart';
import 'package:flutter_getx_boilerplate/modules/users/users_screen.dart';
import 'package:flutter_getx_boilerplate/modules/users/users_screen.dart';
import 'package:flutter_getx_boilerplate/modules/users/create_user_screen.dart';
import 'package:flutter_getx_boilerplate/modules/billing/create_bill_screen.dart';
import 'package:flutter_getx_boilerplate/modules/billing/billing_binding.dart';
import 'package:flutter_getx_boilerplate/modules/payment/payment_screen.dart';
import 'package:flutter_getx_boilerplate/modules/payment/payment_binding.dart';
import 'package:flutter_getx_boilerplate/modules/receipt/receipt_screen.dart';
import 'package:get/get.dart';

part 'app_routes.dart';

class AppPages {
  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: Routes.SPLASH,
      page: () => SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: Routes.AUTH,
      page: () => AuthScreen(),
      binding: AuthBinding(),
      children: [
        // GetPage(name: Routes.REGISTER, page: () => RegisterScreen()),
        GetPage(name: Routes.LOGIN, page: () => LoginScreen()),
      ],
    ),
    GetPage(
        name: Routes.HOME,
        page: () => HomeScreen(),
        binding: HomeBinding(),
        children: [
          GetPage(name: Routes.CARDS, page: () => CardsScreen()),
        ]),
    GetPage(
      name: Routes.USERS,
      page: () => UsersScreen(),
      binding: UsersBinding(),
      children: [
        GetPage(name: Routes.CREATE_USER, page: () => CreateUserScreen()),
      ],
    ),
    GetPage(
      name: Routes.CREATE_BILL,
      page: () => CreateBillScreen(),
      binding: BillingBinding(),
    ),
    GetPage(
      name: Routes.PAYMENT,
      page: () => PaymentScreen(),
      binding: PaymentBinding(),
    ),
    GetPage(
      name: Routes.RECEIPT,
      page: () => ReceiptScreen(),
    ),
  ];
}
