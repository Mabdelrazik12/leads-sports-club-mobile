import '../models/models.dart';

class MockData {
  MockData._();

  static const GuestProfile guest = GuestProfile(
    name: 'Karim Hassan',
    first: 'Karim',
    email: 'karim.hassan@example.com',
    phone: '+20 100 234 5678',
    dob: '1992-04-18',
    gender: 'Male',
    address: '14 Gezira St., Zamalek',
    city: 'Cairo',
    governorate: 'Cairo',
    initials: 'KH',
  );

  static const FeeInfo fee = FeeInfo(
    total: 60000,
    currency: 'EGP',
    installmentCount: 6,
    installmentAmount: 10000,
    frequency: 'Monthly',
    firstDue: '2026-06-20',
  );

  static const List<Stage> stages = [
    Stage(id: 'submitted', label: 'Application Submitted', date: 'May 28', state: 'done',
        note: 'Received and queued for review.'),
    Stage(id: 'review', label: 'Internal Review', date: 'Jun 2', state: 'done',
        note: 'Documents verified by the membership committee.'),
    Stage(id: 'interview', label: 'Membership Interview', date: 'Jun 12', state: 'current',
        note: 'Appointment scheduled at the membership office.'),
    Stage(id: 'payment', label: 'Payment & Activation', date: '—', state: 'todo',
        note: 'Choose your plan and confirm payment to activate.'),
  ];

  static const InterviewInfo interview = InterviewInfo(
    date: 'Friday, 12 June 2026',
    time: '11:30 AM',
    duration: '30 minutes',
    location: 'Membership Office — Leads Sports Club',
    address: 'Clubhouse, 1st Floor, Main Entrance',
    officer: 'Ms. Mona Farid',
    role: 'Membership Relations',
    notes: 'Please arrive 15 minutes early. Bring the original of every document you uploaded. The interview is a short verification conversation — no preparation required beyond your documents.',
    checklist: [
      'Original national ID',
      'Original proof of residence (utility bill)',
      'Two recent passport-size photos',
      'Printed or digital application reference',
    ],
  );

  static const BankInfo bank = BankInfo(
    beneficiary: 'Leads Sports Club — Membership',
    bank: 'National Bank',
    iban: 'EG38 0003 0001 0000 0012 3456 789',
    account: '0100 0123 4567 89',
    swift: 'NBEGEGCX',
    ref: 'LSC-2026-04871',
  );

  static const MemberInfo member = MemberInfo(
    id: 'LSC-2026-04871',
    name: 'Karim Hassan',
    since: 'June 2026',
    tier: 'Full Member',
    pin: '4 8 2 0',
    barcode: 'LSC202604871',
    plan: 'Family',
    family: [
      FamilyMember(name: 'Layla Hassan', relation: 'Wife'),
      FamilyMember(name: 'Omar Hassan', relation: 'Son'),
      FamilyMember(name: 'Nour Hassan', relation: 'Daughter'),
    ],
  );

  static const List<Installment> installments = [
    Installment(n: 1, amount: 10000, due: '20 Jun 2026', status: 'approved', paidOn: '19 Jun 2026'),
    Installment(n: 2, amount: 10000, due: '20 Jul 2026', status: 'due', paidOn: null),
    Installment(n: 3, amount: 10000, due: '20 Aug 2026', status: 'upcoming', paidOn: null),
    Installment(n: 4, amount: 10000, due: '20 Sep 2026', status: 'upcoming', paidOn: null),
    Installment(n: 5, amount: 10000, due: '20 Oct 2026', status: 'upcoming', paidOn: null),
    Installment(n: 6, amount: 10000, due: '20 Nov 2026', status: 'upcoming', paidOn: null),
  ];

  static const List<AppNotification> notifications = [
    AppNotification(id: 1, cat: 'payments', type: 'due', icon: 'wallet', tone: 'warn',
        title: 'Installment 2 is due soon',
        body: 'EGP 10,000 due on 20 Jul 2026. Pay now to stay on schedule.',
        time: '2h ago', action: 'Pay Now', go: 'installmentChoose'),
    AppNotification(id: 2, cat: 'payments', type: 'approved', icon: 'shieldChk', tone: 'ok',
        title: 'Payment approved',
        body: 'Your first installment of EGP 10,000 has been approved by the membership office.',
        time: 'Yesterday', action: 'View Digital Card', go: 'activation'),
    AppNotification(id: 3, cat: 'status', type: 'scheduled', icon: 'cal', tone: 'info',
        title: 'Interview scheduled',
        body: 'Friday, 12 June at 11:30 AM, Membership Office — Gezira.',
        time: '2 days ago', action: 'Confirm Slot', go: 'interview'),
    AppNotification(id: 4, cat: 'status', type: 'verified', icon: 'shieldChk', tone: 'ok',
        title: 'Documents verified',
        body: 'Your ID and proof of residence passed verification.',
        time: '3 days ago', action: null, go: null),
    AppNotification(id: 5, cat: 'payments', type: 'rejected', icon: 'warnTri', tone: 'danger',
        title: 'Proof needs resubmission',
        body: 'The uploaded receipt was unclear. Please upload a clearer copy of your transfer.',
        time: '4 days ago', action: 'Resubmit Proof', go: 'installment'),
    AppNotification(id: 6, cat: 'status', type: 'update', icon: 'info', tone: 'neutral',
        title: 'Application received',
        body: 'We received your membership application and queued it for review.',
        time: '1 week ago', action: null, go: null),
  ];

  static const List<Club360Item> club360 = [
    Club360Item(title: 'Sports Pitches', tag: 'Facilities', accent: '#1E3257', scenes: 6,
        sub: 'Football, handball, and multi-use pitches under floodlights'),
    Club360Item(title: 'Clubhouse & Grounds', tag: 'Facilities', accent: '#1E3257'),
    Club360Item(title: 'Performance Academy', tag: 'Training', accent: '#E8772E'),
    Club360Item(title: 'Members Lounge & Cafe', tag: 'Hospitality', accent: '#C8601C'),
    Club360Item(title: 'Champions Hall', tag: 'Heritage', accent: '#0C1626'),
  ];

  static const List<Sport> sports = [
    Sport(name: 'Football', pricePerHour: 350, emoji: '⚽'),
    Sport(name: 'Basketball', pricePerHour: 220, emoji: '🏀'),
    Sport(name: 'Padel', pricePerHour: 280, emoji: '🎾'),
    Sport(name: 'Volleyball', pricePerHour: 180, emoji: '🏐'),
    Sport(name: 'Squash', pricePerHour: 150, emoji: '🟡'),
    Sport(name: 'Swimming', pricePerHour: 120, emoji: '🏊'),
  ];

  static const double guestFeePerPerson = 75;

  static const List<MarketplaceListing> listings = [
    MarketplaceListing(id: 1, cat: 'Health & Nutrition', title: 'Whey Protein Isolate — 2.5kg Unopened', price: 2200, negotiable: true, loc: 'Zamalek Branch', cond: 'New', seller: 'Rami Adel', views: 110, likes: 19),
    MarketplaceListing(id: 2, cat: 'Apparel', title: 'Nike Dri-FIT Training Set — Brand New', price: 1800, negotiable: false, loc: 'Sheikh Zayed Branch', cond: 'New', seller: 'Hana Magdy', views: 54, likes: 6),
    MarketplaceListing(id: 3, cat: 'Cars & Vehicles', title: 'Hyundai Tucson 2019 — Family SUV', price: 620000, negotiable: true, loc: 'Maadi', cond: 'Good', seller: 'Leila Samir', views: 178, likes: 22),
    MarketplaceListing(id: 4, cat: 'Match Tickets', title: 'Two VIP Tickets — Cairo Derby 2026', price: 6000, negotiable: false, loc: 'Sheikh Zayed Branch', cond: 'New', seller: 'Mariam El-Sayed', views: 318, likes: 41),
    MarketplaceListing(id: 5, cat: 'Cars & Vehicles', title: 'BMW X3 2020 — 42k km', price: 950000, negotiable: true, loc: 'Sheikh Zayed Branch', cond: 'Good', seller: 'Hesham Abdelrahman', views: 258, likes: 31),
    MarketplaceListing(id: 6, cat: 'Services', title: 'Private Swim Coaching — 5 sessions', price: 3500, negotiable: true, loc: 'Sheikh Zayed Pool', cond: 'New', seller: 'Coach Layla Adel', views: 78, likes: 14),
    MarketplaceListing(id: 7, cat: 'Sports Gear', title: 'Wilson Pro Staff Tennis Racket', price: 4200, negotiable: true, loc: 'Zamalek Branch', cond: 'Like New', seller: 'Omar Hassan', views: 140, likes: 18),
    MarketplaceListing(id: 8, cat: 'Fitness Equipment', title: 'Adjustable Dumbbell Set — 2x 24kg', price: 5400, negotiable: true, loc: 'Sheikh Zayed Branch', cond: 'Like New', seller: 'Nourhan Khaled', views: 88, likes: 10),
    MarketplaceListing(id: 9, cat: 'Footwear', title: 'Adidas Predator Football Boots — Size 42', price: 2800, negotiable: true, loc: 'Nasr City', cond: 'Like New', seller: 'Khaled Mostafa', views: 69, likes: 0),
    MarketplaceListing(id: 10, cat: 'Bikes & Cycles', title: 'Trek FX 3 Hybrid Bike — Size M', price: 7200, negotiable: true, loc: 'Zamalek Branch', cond: 'Good', seller: 'Amr Gad', views: 134, likes: 12),
    MarketplaceListing(id: 11, cat: 'Electronics', title: 'Garmin Forerunner 265 GPS Watch', price: 9500, negotiable: true, loc: 'Zamalek Branch', cond: 'Good', seller: 'Tarek Nabil', views: 211, likes: 27),
    MarketplaceListing(id: 12, cat: 'Sports Gear', title: 'Wilson Tennis Bag + 3 Racket Covers', price: 1600, negotiable: true, loc: 'Nasr City', cond: 'Good', seller: 'Farah El-Din', views: 82, likes: 5),
    MarketplaceListing(id: 13, cat: 'Sports Gear', title: 'Yonex Badminton Racket + Shuttlecocks Bundle', price: 3300, negotiable: true, loc: 'Nasr City', cond: 'Good', seller: 'Sara Fathy', views: 87, likes: 11),
    MarketplaceListing(id: 14, cat: 'Books & Media', title: 'Football Tactics Books Bundle (4 titles)', price: 900, negotiable: false, loc: 'Maadi', cond: 'Like New', seller: 'Yassin Mostafa', views: 45, likes: 7),
    MarketplaceListing(id: 15, cat: 'Memorabilia', title: 'Signed Al Ahly Jersey — 2023/24 Season', price: 15000, negotiable: true, loc: 'Maadi', cond: 'New', seller: 'Youssef Ibrahim', views: 502, likes: 88),
  ];

  static const double walletBalance = 1280;
}
