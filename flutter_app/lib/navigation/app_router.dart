import 'package:flutter/material.dart';
import 'package:product_flow/pages/login_screen.dart';
import 'package:product_flow/pages/dashboard.dart';
import 'package:product_flow/pages/two_fa.dart';
import 'package:product_flow/pages/address_detail.dart';
import 'package:product_flow/pages/address_list.dart';
import 'package:product_flow/pages/change_password.dart';
import 'package:product_flow/pages/customer_create.dart';
import 'package:product_flow/pages/customer_list.dart';
import 'package:product_flow/pages/invoice_create.dart';
import 'package:product_flow/pages/invoice_detail.dart';
import 'package:product_flow/pages/invoice_list.dart';
import 'package:product_flow/pages/offer_create.dart';
import 'package:product_flow/pages/offer_detail.dart';
import 'package:product_flow/pages/offer_export.dart';
import 'package:product_flow/pages/offer_list.dart';
import 'package:product_flow/pages/product_create.dart';
import 'package:product_flow/pages/product_list.dart';
import 'package:product_flow/pages/setting.dart';

class AppRouter {
  static const String loginScreen = '/';
  static const String dashboard = '/dashboard';
  static const String twoFa = '/two_fa';
  static const String addressDetail = '/address_detail';
  static const String addressList = '/address_list';
  static const String changePassword = '/change_password';
  static const String customerCreate = '/customer_create';
  static const String customerList = '/customer_list';
  static const String invoiceCreate = '/invoice_create';
  static const String invoiceDetail = '/invoice_detail';
  static const String invoiceList = '/invoice_list';
  static const String offerCreate = '/offer_create';
  static const String offerDetail = '/offer_detail';
  static const String offerExport = '/offer_export';
  static const String offerList = '/offer_list';
  static const String productCreate = '/product_create';
  static const String productList = '/product_list';
  static const String setting = '/setting';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case loginScreen:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case dashboard:
        return MaterialPageRoute(builder: (_) => const DashboardPage());
      case twoFa:
        return MaterialPageRoute(builder: (_) => const TwoFaPage());
      case addressDetail:
        return MaterialPageRoute(builder: (_) => const AddressDetailPage());
      case addressList:
        return MaterialPageRoute(builder: (_) => const AddressListPage());
      case changePassword:
        return MaterialPageRoute(builder: (_) => const ChangePasswordPage());
      case customerCreate:
        return MaterialPageRoute(builder: (_) => const CustomerCreatePage());
      case customerList:
        return MaterialPageRoute(builder: (_) => const CustomerListPage());
      case invoiceCreate:
        return MaterialPageRoute(builder: (_) => const InvoiceCreatePage());
      case invoiceDetail:
        return MaterialPageRoute(builder: (_) => const InvoiceDetailPage());
      case invoiceList:
        return MaterialPageRoute(builder: (_) => const InvoiceListPage());
      case offerCreate:
        return MaterialPageRoute(builder: (_) => const OfferCreatePage());
      case offerDetail:
        return MaterialPageRoute(builder: (_) => const OfferDetailPage());
      case offerExport:
        return MaterialPageRoute(builder: (_) => const OfferExportPage());
      case offerList:
        return MaterialPageRoute(builder: (_) => const OfferListPage());
      case productCreate:
        return MaterialPageRoute(builder: (_) => const ProductCreatePage());
      case productList:
        return MaterialPageRoute(builder: (_) => const ProductListPage());
      case setting:
        return MaterialPageRoute(builder: (_) => const SettingPage());
      default:
        return MaterialPageRoute(builder: (_) => const Scaffold(
          body: Center(child: Text('No route defined for ${settings.name}')),
        ));
    }
  }
}