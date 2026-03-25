class ListDrop {
  final String label;
  final String value;

  ListDrop({
    required this.label,
    required this.value,
  });

  factory ListDrop.fromJson(Map<String, dynamic> json) => ListDrop(
        label: json["label"],
        value: json["value"],
      );

  Map<String, dynamic> toJson() => {
        "label": label,
        "value": value,
      };
}
