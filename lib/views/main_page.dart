import 'package:flutter/material.dart';
import 'package:flutter_floor/models/person.dart';
import 'package:flutter_floor/viewsModel/person_view_model.dart';
import 'package:provider/provider.dart';

class MainPage extends StatelessWidget{
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<PersonViewModel>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: const Text('Cadastro de Pessoas')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: TextField(
                    controller: viewModel.nomeController,
                    decoration: const InputDecoration(labelText: 'Nome'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  flex: 1,
                  child: TextField(
                    controller: viewModel.idadeController,
                    decoration: const InputDecoration(labelText: 'Idade'),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () {
                    viewModel.inserirPessoa();
                    FocusScope.of(context).unfocus(); 
                  },
                  child: const Text('Add'),
                )
              ],
            ),
          ),
          
          Expanded(
            child: StreamBuilder<List<Person>>(
              stream: viewModel.buscarTodasAsPessoas(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Erro: ${snapshot.error}'));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('Nenhuma pessoa cadastrada.'));
                }

                final persons = snapshot.data!;
                
                return ListView.builder(
                  itemCount: persons.length,
                  itemBuilder: (context, index) {
                    final person = persons[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      child: ListTile(
                        leading: const CircleAvatar(child: Icon(Icons.person)),
                        title: Text(person.nome), 
                        subtitle: Text('Idade: ${person.idade}'),
                        trailing: Text('#${person.id}'),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
  
}