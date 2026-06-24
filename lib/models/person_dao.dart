import 'package:floor/floor.dart';
import 'package:flutter_floor/models/person.dart';

@dao
abstract class PersonDao {
  @Query('SELECT * FROM Person')
  Stream<List<Person>> buscarTodasAsPessoas();

  @insert
  Future<void> inserirPessoa(Person person);
}