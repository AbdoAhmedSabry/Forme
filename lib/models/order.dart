class Order {
  Order.fromMap(Map<String, dynamic> map)
      : id = map['id'],
        total = map['total'],
        status = map['status'],
        date = DateTime.parse(map['created_at']).toLocal(),
        items = (map['items'] as List).map((item) => '${item['quantity']} × ${item['name']} (${item['color']})').toList();

  final int id;
  final num total;
  final String status;
  final DateTime date;
  final List<String> items;
}
