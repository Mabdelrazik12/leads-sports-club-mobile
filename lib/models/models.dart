class GuestProfile {
  final String name;
  final String first;
  final String email;
  final String phone;
  final String dob;
  final String gender;
  final String address;
  final String city;
  final String governorate;
  final String initials;

  const GuestProfile({
    required this.name,
    required this.first,
    required this.email,
    required this.phone,
    required this.dob,
    required this.gender,
    required this.address,
    required this.city,
    required this.governorate,
    required this.initials,
  });
}

class FeeInfo {
  final double total;
  final String currency;
  final int installmentCount;
  final double installmentAmount;
  final String frequency;
  final String firstDue;

  const FeeInfo({
    required this.total,
    required this.currency,
    required this.installmentCount,
    required this.installmentAmount,
    required this.frequency,
    required this.firstDue,
  });
}

class Stage {
  final String id;
  final String label;
  final String date;
  final String state; // 'done' | 'current' | 'todo'
  final String note;

  const Stage({
    required this.id,
    required this.label,
    required this.date,
    required this.state,
    required this.note,
  });
}

class InterviewInfo {
  final String date;
  final String time;
  final String duration;
  final String location;
  final String address;
  final String officer;
  final String role;
  final String notes;
  final List<String> checklist;

  const InterviewInfo({
    required this.date,
    required this.time,
    required this.duration,
    required this.location,
    required this.address,
    required this.officer,
    required this.role,
    required this.notes,
    required this.checklist,
  });
}

class BankInfo {
  final String beneficiary;
  final String bank;
  final String iban;
  final String account;
  final String swift;
  final String ref;

  const BankInfo({
    required this.beneficiary,
    required this.bank,
    required this.iban,
    required this.account,
    required this.swift,
    required this.ref,
  });
}

class FamilyMember {
  final String name;
  final String relation;

  const FamilyMember({required this.name, required this.relation});
}

class MemberInfo {
  final String id;
  final String name;
  final String since;
  final String tier;
  final String pin;
  final String barcode;
  final String plan;
  final List<FamilyMember> family;

  const MemberInfo({
    required this.id,
    required this.name,
    required this.since,
    required this.tier,
    required this.pin,
    required this.barcode,
    required this.plan,
    required this.family,
  });
}

class Installment {
  final int n;
  final double amount;
  final String due;
  final String status; // 'approved' | 'due' | 'upcoming'
  final String? paidOn;

  const Installment({
    required this.n,
    required this.amount,
    required this.due,
    required this.status,
    this.paidOn,
  });
}

class AppNotification {
  final int id;
  final String cat; // 'payments' | 'status'
  final String type;
  final String icon;
  final String tone;
  final String title;
  final String body;
  final String time;
  final String? action;
  final String? go;

  const AppNotification({
    required this.id,
    required this.cat,
    required this.type,
    required this.icon,
    required this.tone,
    required this.title,
    required this.body,
    required this.time,
    this.action,
    this.go,
  });
}

class Club360Item {
  final String title;
  final String tag;
  final String accent;
  final int? scenes;
  final String? sub;

  const Club360Item({
    required this.title,
    required this.tag,
    required this.accent,
    this.scenes,
    this.sub,
  });
}

// Reservations
class Sport {
  final String name;
  final double pricePerHour;
  final String emoji;

  const Sport({required this.name, required this.pricePerHour, required this.emoji});
}

class Booking {
  final String sport;
  final int court;
  final DateTime date;
  final int hour;
  final int durationHours;
  final int guests;
  final bool repeatWeekly;
  final double totalPrice;

  const Booking({
    required this.sport,
    required this.court,
    required this.date,
    required this.hour,
    required this.durationHours,
    required this.guests,
    required this.repeatWeekly,
    required this.totalPrice,
  });
}

// Marketplace
class MarketplaceListing {
  final int id;
  final String cat;
  final String title;
  final double price;
  final bool negotiable;
  final String loc;
  final String cond;
  final String seller;
  final int views;
  final int likes;

  const MarketplaceListing({
    required this.id,
    required this.cat,
    required this.title,
    required this.price,
    required this.negotiable,
    required this.loc,
    required this.cond,
    required this.seller,
    required this.views,
    required this.likes,
  });
}

// Application form state
class ApplicationForm {
  final String plan; // 'individual' | 'family'
  final String fullName;
  final String email;
  final String phone;
  final String dob;
  final String gender;
  final String address;
  final String city;
  final String governorate;
  final List<FamilyMemberForm> familyMembers;

  const ApplicationForm({
    this.plan = 'individual',
    this.fullName = '',
    this.email = '',
    this.phone = '',
    this.dob = '',
    this.gender = '',
    this.address = '',
    this.city = '',
    this.governorate = '',
    this.familyMembers = const [],
  });

  ApplicationForm copyWith({
    String? plan,
    String? fullName,
    String? email,
    String? phone,
    String? dob,
    String? gender,
    String? address,
    String? city,
    String? governorate,
    List<FamilyMemberForm>? familyMembers,
  }) {
    return ApplicationForm(
      plan: plan ?? this.plan,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      dob: dob ?? this.dob,
      gender: gender ?? this.gender,
      address: address ?? this.address,
      city: city ?? this.city,
      governorate: governorate ?? this.governorate,
      familyMembers: familyMembers ?? this.familyMembers,
    );
  }
}

class FamilyMemberForm {
  final String fullName;
  final String relation;
  final String dob;
  final String nationalId;

  const FamilyMemberForm({
    this.fullName = '',
    this.relation = '',
    this.dob = '',
    this.nationalId = '',
  });

  FamilyMemberForm copyWith({
    String? fullName,
    String? relation,
    String? dob,
    String? nationalId,
  }) {
    return FamilyMemberForm(
      fullName: fullName ?? this.fullName,
      relation: relation ?? this.relation,
      dob: dob ?? this.dob,
      nationalId: nationalId ?? this.nationalId,
    );
  }
}
