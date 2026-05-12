import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/transaction_controller.dart';

import '../../../models/transaction_model.dart';

import '../../../utils/currency_formatter.dart';

class TransactionCard extends StatelessWidget {
  final TransactionModel item;

  TransactionCard({super.key, required this.item});

  final controller = Get.find<TransactionController>();

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),

      child: ListTile(
        leading: item.imagePath != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(8),

                child: Image.file(
                  File(item.imagePath!),
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
              )
            : const Icon(Icons.receipt),

        title: Text(item.title),

        subtitle: Text(CurrencyFormatter.rupiah(item.amount)),

        trailing: PopupMenuButton(
          itemBuilder: (context) => [
            PopupMenuItem(
              child: const Text("Edit"),
              onTap: () {
                Future.delayed(Duration.zero, () {
                  controller.setEditData(item);
                  Get.toNamed('/editTransaction');
                });
              },
            ),

            PopupMenuItem(
              child: const Text("Hapus"),
              onTap: () {
                controller.deleteTransaction(item.id);
              },
            ),
          ],
        ),
      ),
    );
  }
}
