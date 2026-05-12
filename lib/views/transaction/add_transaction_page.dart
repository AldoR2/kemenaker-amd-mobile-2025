import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../controllers/transaction_controller.dart';

import '../../services/image_service.dart';

class AddTransactionPage extends StatefulWidget {
  const AddTransactionPage({super.key});

  @override
  State<AddTransactionPage> createState() => _AddTransactionPageState();
}

class _AddTransactionPageState extends State<AddTransactionPage> {
  final controller = Get.find<TransactionController>();

  @override
  void initState() {
    super.initState();
    controller.clearForm();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(title: const Text("Tambah Transaksi")),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              /// DESKRIPSI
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
                  return const SizedBox();
                }

                return ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(
                    controller.image.value!,
                    height: 120,
                    width: double.infinity,

                    fit: BoxFit.cover,
                  ),
                );
              }),

              const SizedBox(height: 16),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () async {
                    final picked = await ImageService.pickImage();
                    if (picked != null) {
                      controller.image.value = picked;
                    }
                  },
                  child: const Text("Upload Gambar"),
                ),
              ),

              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    controller.addData();
                  },
                  child: const Text("Simpan"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
