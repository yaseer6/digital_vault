import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class StorageBar extends StatelessWidget {
  const StorageBar({super.key,});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: StorageService().getStorageInfo(),
      builder: (context, snapshot) {
        if(!snapshot.hasData) {
          return Center(
            child: CircularProgressIndicator(),
          );
        }

        final data = snapshot.data!;

        final String totalSize = data.totalSize;
        final String usedSize = data.usedSize;
        final double progress = data.usageValue;

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color.fromRGBO(80, 80, 80, 1.0),
                  Color.fromRGBO(40, 40, 40, 1),
                ]
            ),
            border: BoxBorder.all(
              color: Color.fromRGBO(255, 235, 59, 0.5),
              width: 1.0,
            ),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(
                    Icons.storage,
                    color: Color.fromRGBO(252, 213, 130, 1.0),
                  ),
                  SizedBox(width: 12,),
                  Text(
                    'Internal Storage',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 20,
                      color: Colors.white,
                    ),
                  )
                ],
              ),
              const SizedBox(height: 16,),
              Text(
                '$usedSize/ $totalSize Total Usable Storage',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: progress,
                minHeight: 24,
                backgroundColor: const Color.fromRGBO(80, 80, 80, 1),
                color: progress < 0.9? const Color.fromRGBO(252, 213, 130, 1.0): const Color.fromRGBO(225, 0, 0, 1),
                borderRadius: BorderRadius.circular(25),
              ),
            ],
          ),
        );
      }
    );
  }
}