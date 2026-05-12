import 'package:arkatama_project/controllers/onboarding_controller.dart';
import 'package:arkatama_project/controllers/transaction_controller.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  final transactionController = Get.find<TransactionController>();
  final onboardingController = Get.find<OnboardingController>();

  @override
  void onInit() {
    super.onInit();
    checkOnboarding();
  }

  Future<void> checkOnboarding() async {
    final isFirstInstall = await onboardingController.isFirstInstall();
    if (isFirstInstall) {
      Get.offNamed('/onBoarding');
    }
  }

  int get totalIncome {
    return transactionController.transactions
        .where((e) => e.type == "income")
        .fold(0, (sum, item) => sum + item.amount);
  }

  int get totalExpense {
    return transactionController.transactions
        .where((e) => e.type == "expense")
        .fold(0, (sum, item) => sum + item.amount);
  }

  int get balance {
    return totalIncome - totalExpense;
  }
}
