import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ServiceIconOption {
  final String key;
  final String label;
  final IconData icon;
  final Color color;

  const ServiceIconOption({
    required this.key,
    required this.label,
    required this.icon,
    required this.color,
  });
}

class ServiceItem {
  final String id;
  final String title;
  final String description;
  final String iconKey;
  final String createdBy;
  final DateTime? updatedAt;

  const ServiceItem({
    required this.id,
    required this.title,
    required this.description,
    required this.iconKey,
    required this.createdBy,
    this.updatedAt,
  });

  static const List<ServiceIconOption> availableIcons = [
    ServiceIconOption(
      key: 'code',
      label: 'Development',
      icon: Icons.code_rounded,
      color: Color(0xFF0D9488),
    ),
    ServiceIconOption(
      key: 'design',
      label: 'UI/UX Design',
      icon: Icons.palette_outlined,
      color: Color(0xFFEC4899),
    ),
    ServiceIconOption(
      key: 'cloud',
      label: 'Cloud Ops',
      icon: Icons.cloud_done_outlined,
      color: Color(0xFF2563EB),
    ),
    ServiceIconOption(
      key: 'security',
      label: 'Security',
      icon: Icons.shield_outlined,
      color: Color(0xFF7C3AED),
    ),
    ServiceIconOption(
      key: 'analytics',
      label: 'Analytics',
      icon: Icons.insights_rounded,
      color: Color(0xFFF97316),
    ),
    ServiceIconOption(
      key: 'support',
      label: 'IT Support',
      icon: Icons.support_agent_rounded,
      color: Color(0xFF059669),
    ),
    ServiceIconOption(
      key: 'marketing',
      label: 'Marketing',
      icon: Icons.campaign_outlined,
      color: Color(0xFFE11D48),
    ),
    ServiceIconOption(
      key: 'repair',
      label: 'Maintenance',
      icon: Icons.build_circle_outlined,
      color: Color(0xFF475569),
    ),
  ];

  static ServiceIconOption resolveIcon(String key) {
    return availableIcons.firstWhere(
          (item) => item.key == key,
      orElse: () => availableIcons.first,
    );
  }

  factory ServiceItem.fromFirestore(DocumentSnapshot doc) {
    final data = (doc.data() as Map<String, dynamic>?) ?? {};
    final timestamp = data['updatedAt'] as Timestamp?;
    return ServiceItem(
      id: doc.id,
      title: (data['title'] ?? '') as String,
      description: (data['description'] ?? '') as String,
      iconKey: (data['iconKey'] ?? 'code') as String,
      createdBy: (data['createdBy'] ?? '') as String,
      updatedAt: timestamp?.toDate(),
    );
  }

  Map<String, dynamic> toMap() {
  return {
  'title': title.trim(),
  'description': description.trim(),
  'iconKey': iconKey,
  'createdBy': createdBy,
  'updatedAt': FieldValue.serverTimestamp(),
  };
  }
}