import 'package:flutter/material.dart';

import 'activity_model.dart';

class TripDay {
  const TripDay({
    required this.number,
    required this.date,
    required this.aiTip,
    required this.activities,
  });

  final int number;

  /// Short label such as "Oct 10".
  final String date;
  final String aiTip;
  final List<Activity> activities;

  int get activityCount => activities.length;

  double get walkingKm =>
      activities.fold<double>(0.0, (sum, activity) => sum + activity.walkingKm);

  int get totalCost =>
      activities.fold<int>(0, (sum, activity) => sum + activity.cost);
}

class Trip {
  const Trip({
    required this.title,
    required this.destinations,
    required this.dateRange,
    required this.travelers,
    required this.coverImageUrl,
    required this.days,
  });

  final String title;
  final List<String> destinations;
  final String dateRange;
  final int travelers;
  final String coverImageUrl;
  final List<TripDay> days;

  String get destinationLine => destinations.join(' · ');
}

enum BookingType { hotel, restaurant, activity }

enum BookingStatus { confirmed, pending, completed }

extension BookingTypeX on BookingType {
  String get label => switch (this) {
        BookingType.hotel => 'Hotel',
        BookingType.restaurant => 'Restaurant',
        BookingType.activity => 'Activity',
      };
}

extension BookingStatusX on BookingStatus {
  String get label => switch (this) {
        BookingStatus.confirmed => 'Confirmed',
        BookingStatus.pending => 'Pending',
        BookingStatus.completed => 'Completed',
      };
}

class Booking {
  const Booking({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
    required this.dateLabel,
    required this.dateTime,
    required this.imageUrl,
    required this.status,
    required this.reference,
  });

  final String id;
  final BookingType type;
  final String title;
  final String subtitle;

  /// Short day label used for matching against itinerary days, e.g. "Oct 10".
  final String dateLabel;

  /// Human-readable date and time, e.g. "Oct 10 · 12:30 PM".
  final String dateTime;
  final String imageUrl;
  final BookingStatus status;
  final String reference;
}

class UserProfile {
  const UserProfile({
    required this.name,
    required this.email,
    required this.phone,
    required this.dateOfBirth,
    required this.passportCountry,
    required this.avatarUrl,
  });

  final String name;
  final String email;
  final String phone;
  final String dateOfBirth;
  final String passportCountry;
  final String avatarUrl;

  String get firstName => name.split(' ').first;
}

class TravelPreference {
  const TravelPreference({required this.label, required this.icon});

  final String label;
  final IconData icon;
}

class SavedDestination {
  const SavedDestination({
    required this.name,
    required this.subtitle,
    required this.imageUrl,
  });

  final String name;
  final String subtitle;
  final String imageUrl;
}

class AppNotification {
  const AppNotification({
    required this.title,
    required this.message,
    required this.time,
  });

  final String title;
  final String message;
  final String time;
}

class AiRecommendation {
  const AiRecommendation({
    required this.title,
    required this.message,
    required this.imageUrl,
  });

  final String title;
  final String message;
  final String imageUrl;
}
