import 'package:flutter/material.dart';
import 'review_model.dart';

class TradesmanModel {
  final String id;
  final String name;
  final String category;
  final String categoryIcon;
  final double rating;
  final int reviewCount;
  final double hourlyRate;
  final String location;
  final String bio;
  final List<String> skills;
  final bool isAvailable;
  final int completedJobs;
  final int yearsExperience;
  final Color avatarColor;
  final List<ReviewModel> reviews;

  const TradesmanModel({
    required this.id,
    required this.name,
    required this.category,
    required this.categoryIcon,
    required this.rating,
    required this.reviewCount,
    required this.hourlyRate,
    required this.location,
    required this.bio,
    required this.skills,
    required this.isAvailable,
    required this.completedJobs,
    required this.yearsExperience,
    required this.avatarColor,
    this.reviews = const [],
  });

  String get initials {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    return name.isNotEmpty ? name[0].toUpperCase() : '?';
  }
}
