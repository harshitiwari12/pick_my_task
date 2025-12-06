import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pickmytask_app/widget/location_tile.dart';
import '../../data/models/location_model.dart';
import 'history_controller.dart';

class HistoryView extends GetView<HistoryController> {
  const HistoryView({Key? key}) : super(key: key);

  Widget _buildList() {
    return Obx(() {
      final list = controller.history;
      if (list.isEmpty) {
        return const Center(child: Text('No history available.'));
      }
      return ListView.separated(
        itemCount: list.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (_, idx) {
          final LocationModel loc = list[idx];
          return LocationTile(location: loc);
        },
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Location History'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_forever),
            onPressed: () {
              Get.defaultDialog(
                title: 'Clear history?',
                middleText: 'This will remove all saved locations in memory.',
                onConfirm: () {
                  controller.clearAll();
                  Get.back();
                },
                onCancel: () {},
              );
            },
          )
        ],
      ),
      body: _buildList(),
    );
  }
}
