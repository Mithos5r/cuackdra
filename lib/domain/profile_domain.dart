class UserProfile {
  final String name;
  final String email;
  final String level;
  final String levelLabel;
  final int ducksInHome;
  final int cuacksClub;
  final int ordersMade;
  final bool isAuthenticated;
  final String? avatarUrl;
  final DateTime? lastPasswordUpdate;

  const UserProfile({
    required this.name,
    required this.email,
    required this.level,
    required this.levelLabel,
    required this.ducksInHome,
    required this.cuacksClub,
    required this.ordersMade,
    required this.isAuthenticated,
    this.avatarUrl,
    this.lastPasswordUpdate,
  });
}

class LoyaltyCardDomain {
  final int cuacksAvailable;
  final int cuacksTarget;
  final String rewardName;

  const LoyaltyCardDomain({
    required this.cuacksAvailable,
    required this.cuacksTarget,
    required this.rewardName,
  });

  double get progress {
    if (cuacksTarget == 0) return 0;
    return (cuacksAvailable / cuacksTarget).clamp(0.0, 1.0);
  }
}

class OrderDomain {
  final String id;
  final String title;
  final String status;
  final bool inTransit;
  final String eta;

  const OrderDomain({
    required this.id,
    required this.title,
    required this.status,
    required this.inTransit,
    required this.eta,
  });
}

class ProfileContentDomain {
  final UserProfile user;
  final LoyaltyCardDomain loyalty;
  final List<OrderDomain> orders;
  final int cartItems;
  final int wishlistCount;

  const ProfileContentDomain({
    required this.user,
    required this.loyalty,
    required this.orders,
    required this.cartItems,
    required this.wishlistCount,
  });
}
