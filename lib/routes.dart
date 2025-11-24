import 'package:monke_app/preview/preview.dart';
import 'package:monke_app/bills/bills.dart';
import 'package:monke_app/bills/bill_details.dart';
import 'package:monke_app/home/home.dart';

var appRoutes = {
  '/': (context) => const MyHomePage(),
  '/preview': (context) => const Preview(),
  '/bills': (context) => const Bills(),
  '/bill_details': (context) => const BillDetails(),
};
