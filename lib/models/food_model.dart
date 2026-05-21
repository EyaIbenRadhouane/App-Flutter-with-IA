import 'package:cloud_firestore/cloud_firestore.dart';

class FoodModel {
  final String  id;
  final String  foodName;
  final int     calories;
  final String  glycemia;
  final DateTime? date;
  final String? imageBase64;  

  FoodModel({
    required this.id,
    required this.foodName,
    required this.calories,
    required this.glycemia,
    this.date,
    this.imageBase64,
  });

  factory FoodModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return FoodModel(
      id:          doc.id,
      foodName:    data['foodName']    ?? 'Inconnu',
      calories:    (data['calories']   ?? 0) is int
                     ? data['calories']
                     : (data['calories'] as num).toInt(),
      glycemia:    data['glycemia']    ?? 'Bas',
      date:        (data['timestamp']  as Timestamp?)?.toDate(), 
      imageBase64: data['imageBase64'] as String?,               
    );
  }
}