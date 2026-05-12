import 'package:arkatama_project/views/widgets/transaction_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/transaction_controller.dart';

class TransactionPage extends StatelessWidget {
  TransactionPage({super.key});

  final controller = Get.find<TransactionController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Transaksi")),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.toNamed("/addTransaction");
        },
        child: const Icon(Icons.add),
      ),

      body: Obx(() {
        if (controller.transactions.isEmpty) {
          return const Center(child: Text("Belum ada transaksi"));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.transactions.length,
          itemBuilder: (context, index) {
            final item = controller.transactions[index];
            return TransactionCard(item: item);
          },
        );
      }),
    );
  }
}
