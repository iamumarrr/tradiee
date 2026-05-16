import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/tradesman_model.dart';
import '../../data/models/review_model.dart';

// ─── Mock Data ────────────────────────────────────────────────────────────────

final List<TradesmanModel> _mockTradesmen = [
  TradesmanModel(
    id: 't1',
    name: 'John Smith',
    category: 'Electrician',
    categoryIcon: '⚡',
    rating: 4.8,
    reviewCount: 124,
    hourlyRate: 85,
    location: 'Sydney, NSW',
    bio: 'Licensed electrician with 15+ years of experience in residential and commercial projects. Specialising in solar panel installation, switchboard upgrades, and EV charger installation.',
    skills: ['Solar Installation', 'Switchboard Upgrade', 'EV Charger', 'Rewiring', 'Safety Inspections'],
    isAvailable: true,
    completedJobs: 312,
    yearsExperience: 15,
    avatarColor: const Color(0xFF1A237E),
    reviews: [
      ReviewModel(id: 'r1', reviewerName: 'Sarah M.', reviewerInitials: 'SM', rating: 5.0, comment: 'John did a fantastic job with my solar installation. Very professional and efficient.', date: DateTime(2024, 3, 10)),
      ReviewModel(id: 'r2', reviewerName: 'Tom B.', reviewerInitials: 'TB', rating: 4.5, comment: 'Great work on the switchboard. Arrived on time and cleaned up after himself.', date: DateTime(2024, 2, 20)),
    ],
  ),
  TradesmanModel(
    id: 't2',
    name: 'Mike Johnson',
    category: 'Plumber',
    categoryIcon: '🚰',
    rating: 4.9,
    reviewCount: 98,
    hourlyRate: 75,
    location: 'Melbourne, VIC',
    bio: 'Master plumber with expertise in emergency repairs, bathroom renovations, and pipe relining. Available 24/7 for urgent callouts.',
    skills: ['Emergency Repairs', 'Pipe Relining', 'Bathroom Reno', 'Hot Water Systems', 'Drainage'],
    isAvailable: true,
    completedJobs: 245,
    yearsExperience: 12,
    avatarColor: const Color(0xFF00695C),
    reviews: [
      ReviewModel(id: 'r3', reviewerName: 'Lisa K.', reviewerInitials: 'LK', rating: 5.0, comment: 'Mike fixed our burst pipe at midnight. Absolute lifesaver!', date: DateTime(2024, 3, 5)),
      ReviewModel(id: 'r4', reviewerName: 'James P.', reviewerInitials: 'JP', rating: 5.0, comment: 'Renovated our entire bathroom. Stunning result!', date: DateTime(2024, 1, 15)),
    ],
  ),
  TradesmanModel(
    id: 't3',
    name: 'David Lee',
    category: 'Carpenter',
    categoryIcon: '🪚',
    rating: 4.7,
    reviewCount: 76,
    hourlyRate: 65,
    location: 'Brisbane, QLD',
    bio: 'Custom furniture maker and renovation carpenter. I create bespoke pieces that transform your living spaces with premium craftsmanship.',
    skills: ['Custom Furniture', 'Deck Building', 'Kitchen Cabinets', 'Timber Flooring', 'Framing'],
    isAvailable: false,
    completedJobs: 189,
    yearsExperience: 10,
    avatarColor: const Color(0xFF5D4037),
    reviews: [
      ReviewModel(id: 'r5', reviewerName: 'Anna R.', reviewerInitials: 'AR', rating: 5.0, comment: 'David built us a stunning deck. Exceptional craftsmanship!', date: DateTime(2024, 2, 28)),
    ],
  ),
  TradesmanModel(
    id: 't4',
    name: 'Sarah Wilson',
    category: 'Painter',
    categoryIcon: '🎨',
    rating: 4.9,
    reviewCount: 143,
    hourlyRate: 55,
    location: 'Perth, WA',
    bio: 'Professional painter specialising in interior and exterior painting, feature walls, and decorative finishes. Meticulous prep work for a lasting result.',
    skills: ['Interior Painting', 'Exterior Painting', 'Feature Walls', 'Texture Coatings', 'Colour Consulting'],
    isAvailable: true,
    completedJobs: 387,
    yearsExperience: 8,
    avatarColor: const Color(0xFF6A1B9A),
    reviews: [
      ReviewModel(id: 'r6', reviewerName: 'Chris D.', reviewerInitials: 'CD', rating: 5.0, comment: 'Sarah painted our whole house. Perfect finish every time!', date: DateTime(2024, 3, 12)),
    ],
  ),
  const TradesmanModel(
    id: 't5',
    name: 'Tom Brown',
    category: 'Plumber',
    categoryIcon: '🚰',
    rating: 4.5,
    reviewCount: 61,
    hourlyRate: 70,
    location: 'Adelaide, SA',
    bio: 'Qualified plumber offering competitive rates for general maintenance, hot water systems, and new installations.',
    skills: ['General Maintenance', 'Hot Water', 'Tap Installation', 'Drain Clearing', 'Gas Fitting'],
    isAvailable: true,
    completedJobs: 142,
    yearsExperience: 7,
    avatarColor: Color(0xFF0277BD),
    reviews: [],
  ),
  TradesmanModel(
    id: 't6',
    name: 'Emma Taylor',
    category: 'Locksmith',
    categoryIcon: '🔒',
    rating: 4.9,
    reviewCount: 88,
    hourlyRate: 90,
    location: 'Sydney, NSW',
    bio: '24/7 emergency locksmith. Lock-outs, re-keying, security upgrades, and smart lock installation. Fast response time guaranteed.',
    skills: ['Emergency Lockout', 'Re-keying', 'Smart Locks', 'Safe Installation', 'CCTV'],
    isAvailable: true,
    completedJobs: 210,
    yearsExperience: 9,
    avatarColor: const Color(0xFFC62828),
    reviews: [
      ReviewModel(id: 'r7', reviewerName: 'Paul G.', reviewerInitials: 'PG', rating: 5.0, comment: 'Arrived in 20 mins when I was locked out. Brilliant service!', date: DateTime(2024, 3, 8)),
    ],
  ),
  const TradesmanModel(
    id: 't7',
    name: 'James White',
    category: 'HVAC',
    categoryIcon: '❄️',
    rating: 4.7,
    reviewCount: 55,
    hourlyRate: 95,
    location: 'Melbourne, VIC',
    bio: 'Fully licensed HVAC technician. Air conditioning installation, servicing, and repairs for all major brands.',
    skills: ['AC Installation', 'AC Service', 'Ducted Systems', 'Split Systems', 'Refrigeration'],
    isAvailable: false,
    completedJobs: 165,
    yearsExperience: 11,
    avatarColor: Color(0xFF006064),
    reviews: [],
  ),
  const TradesmanModel(
    id: 't8',
    name: 'Chris Davis',
    category: 'Electrician',
    categoryIcon: '⚡',
    rating: 4.6,
    reviewCount: 39,
    hourlyRate: 80,
    location: 'Brisbane, QLD',
    bio: 'Experienced electrician covering residential and light commercial work. Friendly, reliable, and fully insured.',
    skills: ['Residential Wiring', 'LED Lighting', 'Smoke Alarms', 'Ceiling Fans', 'PowerPoints'],
    isAvailable: true,
    completedJobs: 98,
    yearsExperience: 6,
    avatarColor: Color(0xFF37474F),
    reviews: [],
  ),
];

// ─── State ────────────────────────────────────────────────────────────────────

class TradesmanState {
  final List<TradesmanModel> tradesmen;
  final bool isLoading;
  final String selectedCategory;
  final String searchQuery;

  const TradesmanState({
    this.tradesmen = const [],
    this.isLoading = false,
    this.selectedCategory = 'all',
    this.searchQuery = '',
  });

  List<TradesmanModel> get filtered {
    var list = tradesmen;
    if (selectedCategory != 'all') {
      list = list.where((t) => t.category.toLowerCase() == selectedCategory.toLowerCase()).toList();
    }
    if (searchQuery.isNotEmpty) {
      list = list.where((t) =>
          t.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
          t.category.toLowerCase().contains(searchQuery.toLowerCase()) ||
          t.location.toLowerCase().contains(searchQuery.toLowerCase())).toList();
    }
    return list;
  }

  List<TradesmanModel> get featured => tradesmen.where((t) => t.rating >= 4.8).toList();

  TradesmanState copyWith({
    List<TradesmanModel>? tradesmen,
    bool? isLoading,
    String? selectedCategory,
    String? searchQuery,
  }) =>
      TradesmanState(
        tradesmen: tradesmen ?? this.tradesmen,
        isLoading: isLoading ?? this.isLoading,
        selectedCategory: selectedCategory ?? this.selectedCategory,
        searchQuery: searchQuery ?? this.searchQuery,
      );
}

class TradesmanNotifier extends StateNotifier<TradesmanState> {
  TradesmanNotifier() : super(const TradesmanState()) {
    _load();
  }

  Future<void> _load() async {
    state = state.copyWith(isLoading: true);
    await Future.delayed(const Duration(milliseconds: 400));
    state = state.copyWith(tradesmen: _mockTradesmen, isLoading: false);
  }

  void selectCategory(String category) =>
      state = state.copyWith(selectedCategory: category);

  void search(String query) => state = state.copyWith(searchQuery: query);

  TradesmanModel? getById(String id) {
    try {
      return state.tradesmen.firstWhere((t) => t.id == id);
    } catch (_) {
      return null;
    }
  }
}

final tradesmanProvider =
    StateNotifierProvider<TradesmanNotifier, TradesmanState>(
  (ref) => TradesmanNotifier(),
);
