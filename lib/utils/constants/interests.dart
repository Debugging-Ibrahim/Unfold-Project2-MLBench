/// Data model representing an interest item
class UInterestItem {
  final String id;
  final String label;
  final String emoji;

  const UInterestItem({
    required this.id,
    required this.label,
    required this.emoji,
  });
}

/// Constant list of 20 predefined interest categories for UnFold
class UNavInterests {
  UNavInterests._();

  static const List<UInterestItem> items = [
    UInterestItem(id: 'photography', label: 'Photography', emoji: '📸'),
    UInterestItem(id: 'music', label: 'Music', emoji: '🎵'),
    UInterestItem(id: 'travel', label: 'Travel', emoji: '✈️'),
    UInterestItem(id: 'art', label: 'Art', emoji: '🎨'),
    UInterestItem(id: 'fitness', label: 'Fitness', emoji: '💪'),
    UInterestItem(id: 'food_cooking', label: 'Food & Cooking', emoji: '🍕'),
    UInterestItem(id: 'gaming', label: 'Gaming', emoji: '🎮'),
    UInterestItem(id: 'technology', label: 'Technology', emoji: '💻'),
    UInterestItem(id: 'nature', label: 'Nature', emoji: '🌿'),
    UInterestItem(id: 'pets', label: 'Pets', emoji: '🐾'),
    UInterestItem(id: 'movies_tv', label: 'Movies & TV', emoji: '🎬'),
    UInterestItem(id: 'books', label: 'Books', emoji: '📚'),
    UInterestItem(id: 'sports', label: 'Sports', emoji: '⚽'),
    UInterestItem(id: 'dance', label: 'Dance', emoji: '💃'),
    UInterestItem(id: 'yoga', label: 'Yoga', emoji: '🧘'),
    UInterestItem(id: 'architecture', label: 'Architecture', emoji: '🏛️'),
    UInterestItem(id: 'science', label: 'Science', emoji: '🔬'),
    UInterestItem(id: 'comedy', label: 'Comedy', emoji: '😂'),
    UInterestItem(id: 'wellness', label: 'Wellness', emoji: '🌸'),
    UInterestItem(id: 'fashion', label: 'Fashion', emoji: '👗'),
  ];
}
