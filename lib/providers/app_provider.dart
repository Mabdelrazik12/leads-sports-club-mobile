import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/models.dart';
import '../data/mock_data.dart';

// App state
class AppState {
  final String currency;
  final bool isLoggedIn;
  final bool isMember;
  final ApplicationForm applicationForm;
  final List<Booking> bookings;
  final List<MarketplaceListing> savedListings;
  final List<MarketplaceListing> myListings;
  final Set<int> savedListingIds;

  const AppState({
    this.currency = 'EGP',
    this.isLoggedIn = false,
    this.isMember = false,
    this.applicationForm = const ApplicationForm(),
    this.bookings = const [],
    this.savedListings = const [],
    this.myListings = const [],
    this.savedListingIds = const {},
  });

  AppState copyWith({
    String? currency,
    bool? isLoggedIn,
    bool? isMember,
    ApplicationForm? applicationForm,
    List<Booking>? bookings,
    List<MarketplaceListing>? savedListings,
    List<MarketplaceListing>? myListings,
    Set<int>? savedListingIds,
  }) {
    return AppState(
      currency: currency ?? this.currency,
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      isMember: isMember ?? this.isMember,
      applicationForm: applicationForm ?? this.applicationForm,
      bookings: bookings ?? this.bookings,
      savedListings: savedListings ?? this.savedListings,
      myListings: myListings ?? this.myListings,
      savedListingIds: savedListingIds ?? this.savedListingIds,
    );
  }
}

class AppNotifier extends Notifier<AppState> {
  @override
  AppState build() => const AppState();

  void setCurrency(String currency) => state = state.copyWith(currency: currency);
  void setLoggedIn(bool value) => state = state.copyWith(isLoggedIn: value);
  void setMember(bool value) => state = state.copyWith(isMember: value);

  void updateApplicationForm(ApplicationForm form) =>
      state = state.copyWith(applicationForm: form);

  void addBooking(Booking booking) =>
      state = state.copyWith(bookings: [...state.bookings, booking]);

  void cancelBooking(int index) {
    final updated = [...state.bookings];
    updated.removeAt(index);
    state = state.copyWith(bookings: updated);
  }

  void toggleSaved(int listingId) {
    final ids = Set<int>.from(state.savedListingIds);
    if (ids.contains(listingId)) {
      ids.remove(listingId);
    } else {
      ids.add(listingId);
    }
    state = state.copyWith(savedListingIds: ids);
  }

  void addMyListing(MarketplaceListing listing) =>
      state = state.copyWith(myListings: [...state.myListings, listing]);
}

final appProvider = NotifierProvider<AppNotifier, AppState>(AppNotifier.new);

// Convenience selectors
final currencyProvider = Provider<String>((ref) => ref.watch(appProvider).currency);
final savedListingIdsProvider = Provider<Set<int>>((ref) => ref.watch(appProvider).savedListingIds);
final bookingsProvider = Provider<List<Booking>>((ref) => ref.watch(appProvider).bookings);
final myListingsProvider = Provider<List<MarketplaceListing>>((ref) => ref.watch(appProvider).myListings);

// Money formatter
String formatMoney(double amount, String currency) {
  final n = amount.round().toString().replaceAllMapped(
    RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
    (m) => '${m[1]},',
  );
  return currency == 'USD' ? '\$$n' : 'EGP $n';
}
