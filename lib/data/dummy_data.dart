import 'package:flutter/material.dart';

import '../models/activity_model.dart';
import '../models/trip_model.dart';

/// Unsplash photo URLs used across the app.
///
/// These IDs are best-effort and were not verified against Unsplash from the
/// build environment. If one fails to load, the app shows an error placeholder.
/// Swap the ID here to fix it.
class DummyImages {
  DummyImages._();

  static String _unsplash(String photoId, {int width = 1200}) =>
      'https://images.unsplash.com/$photoId?auto=format&fit=crop&w=$width&q=80';

  static final String torii = _unsplash('photo-1545569341-9eb8b30979d9');
  static final String tokyoSkyline =
      _unsplash('photo-1536098561742-ca998e48cbcc');
  static final String fuji = _unsplash('photo-1490806843957-31f4c9a91c65');
  static final String breakfast = _unsplash('photo-1553621042-f6e147245754');
  static final String ramen = _unsplash('photo-1569718212165-3a8278d5f624');
  static final String cafe = _unsplash('photo-1501339847302-ac426a4a7cbb');
  static final String bamboo = _unsplash('photo-1493976040374-85c8e12f0c0e');
  static final String osaka = _unsplash('photo-1590559899731-a382839e5549');
  static final String portrait =
      _unsplash('photo-1494790108377-be9c29b29330', width: 400);
}

class DummyData {
  DummyData._();

  // ---------------------------------------------------------------------------
  // Itinerary (costs in US dollars)
  // ---------------------------------------------------------------------------

  static final List<TripDay> _days = [
    TripDay(
      number: 1,
      date: 'Jan 10',
      aiTip:
          'Start in Hamar Weyne early, while the old streets are still quiet.',
      activities: [
        Activity(
          id: 'd1-a1',
          title: 'Breakfast',
          startTime: '9:00 AM',
          duration: '25m',
          location: 'Hamar Weyne',
          imageUrl: DummyImages.breakfast,
          category: ActivityCategory.breakfast,
          cost: 5,
          walkingKm: 1.2,
        ),
        Activity(
          id: 'd1-a2',
          title: 'Hamar Weyne Old Town Walk',
          startTime: '10:30 AM',
          duration: '1h 30m',
          location: 'Hamar Weyne, Mogadishu',
          imageUrl: DummyImages.cafe,
          category: ActivityCategory.culture,
          cost: 0,
          walkingKm: 2.0,
        ),
        Activity(
          id: 'd1-a3',
          title: 'Seafood Lunch at Lido',
          startTime: '12:30 PM',
          duration: '1h',
          location: 'Lido Beach',
          imageUrl: DummyImages.ramen,
          category: ActivityCategory.food,
          cost: 12,
          walkingKm: 0.9,
        ),
      ],
    ),
    TripDay(
      number: 2,
      date: 'Jan 11',
      aiTip:
          'Spend the morning at Lido Beach before the afternoon heat, then have dinner in Hamar Jajab.',
      activities: [
        Activity(
          id: 'd2-a1',
          title: 'Morning at Lido Beach',
          startTime: '8:30 AM',
          duration: '2h',
          location: 'Lido Beach',
          imageUrl: DummyImages.tokyoSkyline,
          category: ActivityCategory.nature,
          cost: 0,
          walkingKm: 1.4,
        ),
        Activity(
          id: 'd2-a2',
          title: 'Lunch by the Water',
          startTime: '1:00 PM',
          duration: '1h',
          location: 'Lido Beach',
          imageUrl: DummyImages.breakfast,
          category: ActivityCategory.food,
          cost: 10,
          walkingKm: 0.5,
        ),
        Activity(
          id: 'd2-a3',
          title: 'Dinner in Hamar Jajab',
          startTime: '7:00 PM',
          duration: '1h 30m',
          location: 'Hamar Jajab, Mogadishu',
          imageUrl: DummyImages.ramen,
          category: ActivityCategory.food,
          cost: 15,
          walkingKm: 2.2,
        ),
      ],
    ),
    TripDay(
      number: 3,
      date: 'Jan 12',
      aiTip:
          'Take a guided car tour in the morning with a licensed driver, and be back before dark.',
      activities: [
        Activity(
          id: 'd3-a1',
          title: 'Guided City Tour',
          startTime: '8:00 AM',
          duration: '3h',
          location: 'Mogadishu',
          imageUrl: DummyImages.osaka,
          category: ActivityCategory.sightseeing,
          cost: 80,
          walkingKm: 0.0,
        ),
        Activity(
          id: 'd3-a2',
          title: 'Tea Break in Hamar Weyne',
          startTime: '11:30 AM',
          duration: '1h',
          location: 'Hamar Weyne',
          imageUrl: DummyImages.cafe,
          category: ActivityCategory.food,
          cost: 4,
          walkingKm: 1.0,
        ),
        Activity(
          id: 'd3-a3',
          title: 'Dinner at the Guest House',
          startTime: '6:30 PM',
          duration: '1h 30m',
          location: 'Lido Beach',
          imageUrl: DummyImages.ramen,
          category: ActivityCategory.food,
          cost: 20,
          walkingKm: 0.3,
        ),
      ],
    ),
    TripDay(
      number: 4,
      date: 'Jan 13',
      aiTip:
          'Keep today light: a slow breakfast, a craft shopping stop, then sunset at the beach.',
      activities: [
        Activity(
          id: 'd4-a1',
          title: 'Breakfast at the Guest House',
          startTime: '9:00 AM',
          duration: '1h',
          location: 'Lido Beach',
          imageUrl: DummyImages.breakfast,
          category: ActivityCategory.breakfast,
          cost: 8,
          walkingKm: 0.1,
        ),
        Activity(
          id: 'd4-a2',
          title: 'Craft Shopping',
          startTime: '11:00 AM',
          duration: '1h 30m',
          location: 'Hamar Weyne',
          imageUrl: DummyImages.bamboo,
          category: ActivityCategory.shopping,
          cost: 25,
          walkingKm: 1.8,
        ),
        Activity(
          id: 'd4-a3',
          title: 'Sunset at Lido Beach',
          startTime: '5:30 PM',
          duration: '1h 30m',
          location: 'Lido Beach',
          imageUrl: DummyImages.tokyoSkyline,
          category: ActivityCategory.nature,
          cost: 0,
          walkingKm: 3.0,
        ),
      ],
    ),
  ];

  static final Trip trip = Trip(
    title: 'Mogadishu Trip',
    destinations: const ['Mogadishu', 'Lido Beach', 'Hamar Weyne'],
    dateRange: 'Jan 10 – 17',
    travelers: 4,
    coverImageUrl: DummyImages.tokyoSkyline,
    days: _days,
  );

  static const String freeTimeToday = '2h 20m';

  static final AiRecommendation aiRecommendation = AiRecommendation(
    title: 'AI Recommendation',
    message:
        "You're in Hamar Weyne! Found a tea house just 7 minutes from your next stop.",
    imageUrl: DummyImages.cafe,
  );

  // ---------------------------------------------------------------------------
  // Bookings
  // ---------------------------------------------------------------------------

  static final List<Booking> bookings = [
    Booking(
      id: 'b1',
      type: BookingType.hotel,
      title: 'Lido Guest House',
      subtitle: 'Lido Beach, Mogadishu · 3 nights',
      dateLabel: 'Jan 10',
      dateTime: 'Jan 10 – 13 · Check-in 2:00 PM',
      imageUrl: DummyImages.tokyoSkyline,
      status: BookingStatus.confirmed,
      reference: 'MG-48213',
    ),
    Booking(
      id: 'b2',
      type: BookingType.restaurant,
      title: 'Seafood Lunch',
      subtitle: 'Lido Beach, Mogadishu · Party of 4',
      dateLabel: 'Jan 10',
      dateTime: 'Jan 10 · 12:30 PM',
      imageUrl: DummyImages.ramen,
      status: BookingStatus.confirmed,
      reference: 'MG-48790',
    ),
    Booking(
      id: 'b3',
      type: BookingType.activity,
      title: 'Beach Cabana',
      subtitle: 'Lido Beach, Mogadishu · 4 guests',
      dateLabel: 'Jan 11',
      dateTime: 'Jan 11 · 8:30 AM',
      imageUrl: DummyImages.tokyoSkyline,
      status: BookingStatus.pending,
      reference: 'MG-51266',
    ),
    Booking(
      id: 'b4',
      type: BookingType.activity,
      title: 'Airport Pickup',
      subtitle: 'Mogadishu Airport · Private car',
      dateLabel: 'Jan 10',
      dateTime: 'Jan 10 · 2:00 PM',
      imageUrl: DummyImages.osaka,
      status: BookingStatus.confirmed,
      reference: 'MG-52004',
    ),
    Booking(
      id: 'b5',
      type: BookingType.restaurant,
      title: 'Dinner in Hamar Jajab',
      subtitle: 'Hamar Jajab, Mogadishu · Party of 4',
      dateLabel: 'Jan 11',
      dateTime: 'Jan 11 · 7:00 PM',
      imageUrl: DummyImages.ramen,
      status: BookingStatus.pending,
      reference: 'MG-52311',
    ),
    Booking(
      id: 'b6',
      type: BookingType.activity,
      title: 'Guided City Tour',
      subtitle: 'Mogadishu · Licensed driver and guide',
      dateLabel: 'Jan 12',
      dateTime: 'Jan 12 · 8:00 AM',
      imageUrl: DummyImages.osaka,
      status: BookingStatus.pending,
      reference: 'MG-53007',
    ),
    Booking(
      id: 'b7',
      type: BookingType.activity,
      title: 'Tea Tasting Workshop',
      subtitle: 'Hamar Weyne, Mogadishu · 2 guests',
      dateLabel: 'Jan 8',
      dateTime: 'Jan 8 · 2:00 PM',
      imageUrl: DummyImages.cafe,
      status: BookingStatus.completed,
      reference: 'MG-47501',
    ),
  ];

  // ---------------------------------------------------------------------------
  // Explore / profile
  // ---------------------------------------------------------------------------

  static const List<TravelPreference> preferences = [
    TravelPreference(label: 'Food', icon: Icons.restaurant_outlined),
    TravelPreference(label: 'Culture', icon: Icons.account_balance_outlined),
    TravelPreference(label: 'Nature', icon: Icons.park_outlined),
    TravelPreference(label: 'Shopping', icon: Icons.shopping_bag_outlined),
    TravelPreference(label: 'Nightlife', icon: Icons.nightlife_outlined),
    TravelPreference(label: 'Relaxation', icon: Icons.spa_outlined),
    TravelPreference(label: 'Photography', icon: Icons.photo_camera_outlined),
    TravelPreference(label: 'Family', icon: Icons.family_restroom_outlined),
    TravelPreference(label: 'Adventure', icon: Icons.hiking_outlined),
  ];

  static final List<SavedDestination> savedDestinations = [
    SavedDestination(
        name: 'Hamar Weyne',
        subtitle: 'Mogadishu · Old town',
        imageUrl: DummyImages.cafe),
    SavedDestination(
        name: 'Lido Beach',
        subtitle: 'Mogadishu · Beach',
        imageUrl: DummyImages.tokyoSkyline),
    SavedDestination(
        name: 'Hamar Jajab',
        subtitle: 'Mogadishu · Dining',
        imageUrl: DummyImages.ramen),
    SavedDestination(
        name: 'Jazeera Beach',
        subtitle: 'Mogadishu · Sunset',
        imageUrl: DummyImages.osaka),
  ];

  static final UserProfile profile = UserProfile(
    name: 'Super Azhar',
    email: 'info@azhar.so',
    phone: '+252 61 4439398',
    dateOfBirth: '23 Dec 1999',
    passportCountry: 'Not set',
    avatarUrl: DummyImages.portrait,
  );

  static const Set<String> initialProfilePreferences = {
    'Food',
    'Culture',
    'Nature'
  };

  static final List<AppNotification> notifications = [
    AppNotification(
      title: 'Reservation confirmed',
      message: 'Seafood Lunch at Lido Beach is booked for Jan 10 at 12:30 PM.',
      time: '2m ago',
    ),
    AppNotification(
      title: 'Driver reminder',
      message:
          'Your licensed driver will meet you at the guest house at 7:45 AM on Jan 12.',
      time: '1h ago',
    ),
    AppNotification(
      title: 'Travel advisory',
      message:
          'Check the latest government travel advice for Somalia before you depart.',
      time: 'Yesterday',
    ),
  ];
}
