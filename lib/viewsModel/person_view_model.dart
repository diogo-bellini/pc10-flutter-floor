import 'package:flutter/widgets.dart';
import 'package:flutter_floor/db/person_repository.dart';
import 'package:flutter_floor/models/person.dart';

class PersonViewModel extends ChangeNotifier{
  final PersonRepository personRepository;

  final nomeController = TextEditingController();
  final idadeController = TextEditingController();
  
  PersonViewModel(this.personRepository);

  Stream<List<Person>> buscarTodasAsPessoas() => personRepository.buscarTodasAsPessoas();

  Future<void> inserirPessoa() async {
    final nome = nomeController.text;
    final idade = int.tryParse(idadeController.text);

    if (nome.isNotEmpty && idade != null) {
      final person = Person(null, nome, idade); 
      await personRepository.inserirPessoa(person);
      
      nomeController.clear();
      idadeController.clear();
    }
  }
}