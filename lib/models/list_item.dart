import 'dart:convert';

class ListItem {
  const ListItem({
    required this.id,
    required this.text,
    this.checked = false,
  });

  final String id;
  final String text;
  final bool checked;

  ListItem copyWith({String? text, bool? checked}) {
    return ListItem(
      id: id,
      text: text ?? this.text,
      checked: checked ?? this.checked,
    );
  }

  Map<String, dynamic> toJson() => {'id': id, 'text': text, 'checked': checked};

  factory ListItem.fromJson(Map<String, dynamic> json) {
    return ListItem(
      id: json['id'] as String,
      text: json['text'] as String,
      checked: json['checked'] as bool,
    );
  }
}

List<ListItem> decodeListItems(String itemsJson) {
  final decoded = jsonDecode(itemsJson) as List;
  return decoded
      .map((e) => ListItem.fromJson(e as Map<String, dynamic>))
      .toList();
}

String encodeListItems(List<ListItem> items) {
  return jsonEncode(items.map((e) => e.toJson()).toList());
}
