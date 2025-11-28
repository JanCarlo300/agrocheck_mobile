enum ItemType { status, text, number, photo }

class ChecklistItem {
  final String id;
  final String label;
  final ItemType type;
  final bool photoRequired;

  ChecklistItem({
    required this.id,
    required this.label,
    required this.type,
    this.photoRequired = false,
  });
}
