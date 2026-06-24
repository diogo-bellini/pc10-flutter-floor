import 'package:flutter_floor/db/app_database.dart';
import 'package:flutter_floor/models/person.dart';
import 'package:flutter_floor/models/person_dao.dart';

class PersonRepository {
  final AppDatabase database;
  late final PersonDao personDao;

  PersonRepository(this.database) {
    personDao = database.personDao;
  }

  Stream<List<Person>> buscarTodasAsPessoas() => personDao.buscarTodasAsPessoas();
  Future<void> inserirPessoa(Person person) => personDao.inserirPessoa(person);
}