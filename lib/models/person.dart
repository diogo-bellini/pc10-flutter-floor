
import 'package:floor/floor.dart';

@entity
class Person {
  @PrimaryKey(autoGenerate: true)
  final int? id;
  final String nome;
  final int idade;

  Person(this.id, this.nome, this.idade);
}