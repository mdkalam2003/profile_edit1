import 'package:flutter/material.dart';


Widget buildUserInfo() {
  return Row(
    children: [
      // User Avatar with active status indicator
      Stack(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.deepOrange,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text('KR', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
          )
        ],
      ),
      const SizedBox(width: 12),
      // User Name and Active Status
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Kane Reene', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 4),
          Text('Active 1m ago', style: TextStyle(color: Colors.grey[600], fontSize: 12)),
        ],
      ),
    ],
  );
}