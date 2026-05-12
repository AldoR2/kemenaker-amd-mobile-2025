import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../controllers/transaction_controller.dart';

import '../../services/image_service.dart';

class EditTransactionPage extends StatelessWidget {
  EditTransactionPage({super.key});

  final controller = Get.find<TransactionController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Transaksi")),
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            children: [
              TextField(
                controller: controller.titleC,

                decoration: const InputDecoration(labelText: "Deskripsi"),
              ),

              const SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text("Rp", style: TextStyle(fontSize: 20)),
                  const SizedBox(width: 6),
                  Expanded(
                    child: TextField(
                      controller: controller.amountC,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: const InputDecoration(labelText: "Nominal"),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              Obx(() {
                return DropdownButtonFormField(
                  value: controller.type.value,
                  items: const [
                    DropdownMenuItem(value: "income", child: Text("Pemasukan")),
                    DropdownMenuItem(
                      value: "expense",
                      child: Text("Pengeluaran"),
                    ),
                  ],

                  onChanged: (value) {
                    controller.type.value = value!;
                  },
                );
              }),

              const SizedBox(height: 16),

              Obx(() {
                if (controller.image.value == null) {
                  return Container(
                    width: double.infinity,
                    height: 140,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey),
                    ),
                    child: const Center(child: Text("Belum ada gambar")),
                  );
                }

                return ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(
                    controller.image.value!,
                    width: double.infinity,
                    height: 140,
                    fit: BoxFit.cover,
                  ),
                );
              }),

              const SizedBox(height: 16),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () async {
                    final picked = await ImageService.pickImage();
                    if (picked != null) {
                      controller.image.value = picked;
                    }
                  },

                  icon: const Icon(Icons.image),
                  label: const Text("Ganti Gambar"),
                ),
              ),

              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    controller.updateData();
                  },
                  child: const Text("Update"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
