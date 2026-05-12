import 'dart:convert';
import 'dart:io';

import 'package:arkatama_project/models/transaction_model.dart';
import 'package:arkatama_project/services/local_storage_service.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class TransactionController extends GetxController {
  RxList<TransactionModel> transactions = <TransactionModel>[].obs;
  TransactionModel? selectedTransaction;

  final titleC = TextEditingController();
  final amountC = TextEditingController();

  RxString type = "expense".obs;
  Rx<File?> image = Rx<File?>(null);

  @override
  void onInit() {
    super.onInit();
    loadTransactions();
    if (Get.arguments != null && Get.arguments is TransactionModel) {
      selectedTransaction = Get.arguments as TransactionModel;
      setEditData(selectedTransaction!);
    }
  }

  void setEditData(TransactionModel transaction) {
    selectedTransaction = transaction;
    titleC.text = transaction.title;
    amountC.text = transaction.amount.toString();
    type.value = transaction.type;
    if (transaction.imagePath != null) {
      image.value = File(transaction.imagePath!);
    } else {
      image.value = null;
    }
  }

  void clearForm() {
    titleC.clear();
    amountC.clear();
    type.value = "expense";
    image.value = null;
    selectedTransaction = null;
  }

  Future<void> loadTransactions() async {
    try {
      final data = await LocalStorageService.getData();
      transactions.value = data
          .map((e) => TransactionModel.fromJson(jsonDecode(e)))
          .toList();
    } catch (e) {
      Get.snackbar("Error", "Gagal mengambil data");
    }
  }

  Future<void> saveTransactions() async {
    final data = transactions.map((e) => jsonEncode(e.toJson())).toList();
    await LocalStorageService.saveData(data);
  }

  Future<void> addData() async {
    if (!validateForm()) return;
    final trx = TransactionModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: titleC.text,
      amount: int.parse(amountC.text),
      type: type.value,
      date: DateTime.now().toString(),
      imagePath: image.value?.path,
    );

    transactions.add(trx);
    await saveTransactions();
    clearForm();
    Get.back();
    Get.snackbar("Berhasil", "Transaksi berhasil ditambahkan");
  }

  Future<void> updateData() async {
    if (!validateForm()) return;

    final updatedTransaction = TransactionModel(
      id: selectedTransaction!.id,
      title: titleC.text,
      amount: int.parse(amountC.text),
      type: type.value,
      date: selectedTransaction!.date,
      imagePath: image.value?.path,
    );
    final index = transactions.indexWhere(
      (e) => e.id == selectedTransaction!.id,
    );

    if (index != -1) {
      transactions[index] = updatedTransaction;
      await saveTransactions();
    }

    clearForm();
    Get.back();
    Get.snackbar("Berhasil", "Transaksi berhasil diperbarui");
  }

  Future<void> deleteTransaction(String id) async {
    transactions.removeWhere((e) => e.id == id);
    await saveTransactions();
  }

  bool validateForm() {
    if (titleC.text.isEmpty) {
      Get.snackbar("Error", "Deskripsi wajib diisi");
      return false;
    }
    if (amountC.text.isEmpty) {
      Get.snackbar("Error", "Nominal wajib diisi");
      return false;
    }
    return true;
  }

  int get totalIncome {
    return transactions
        .where((e) => e.type == 'income')
        .fold(0, (sum, item) => sum + item.amount);
  }

  int get totalExpense {
    return transactions
        .where((e) => e.type == 'expense')
        .fold(0, (sum, item) => sum + item.amount);
  }

  int get balance => totalIncome - totalExpense;

  @override
  void onClose() {
    titleC.dispose();
    amountC.dispose();
    super.onClose();
  }
}
