class ProductCategoryEntity {
  final String title;
  final String id;

  ProductCategoryEntity({required this.id, required this.title});

  factory ProductCategoryEntity.fromJson(Map<String, dynamic> json) {
    return ProductCategoryEntity(id: json['id'], title: json['title']);
  }

  Map<String, dynamic> toJson() {
    return {'title': title, 'id': id};
  }
}
