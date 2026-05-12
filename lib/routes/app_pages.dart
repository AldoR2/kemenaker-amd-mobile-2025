import 'package:arkatama_project/bindings/dashboard_binding.dart';
import 'package:arkatama_project/bindings/onboarding_binding.dart';
import 'package:arkatama_project/bindings/transaction_binding.dart';
import 'package:arkatama_project/views/dashboard/dashboard_page.dart';
import 'package:arkatama_project/views/onboarding/onboarding_page.dart';
import 'package:arkatama_project/views/transaction/add_transaction_page.dart';
import 'package:arkatama_project/views/transaction/edit_transaction_page.dart';
import 'package:arkatama_project/views/transaction/transaction_page.dart';
import 'package:get/get.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: "/",
      page: () => DashboardPage(),
      bindings: [OnboardingBinding(), TransactionBinding(), DashboardBinding()],
    ),
    GetPage(
      name: "/onBoarding",
      page: () => OnboardingPage(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: "/addTransaction",
      page: () => AddTransactionPage(),
      binding: TransactionBinding(),
    ),
    GetPage(name: "/editTransaction", page: () =>  EditTransactionPage()),
    GetPage(
      name: "/transactionPage",
      page: () => TransactionPage(),
      binding: TransactionBinding(),
    ),
  ];
}
