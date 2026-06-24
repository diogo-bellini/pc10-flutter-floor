import 'package:flutter/material.dart';
import 'package:flutter_floor/db/person_repository.dart';
import 'package:flutter_floor/views/main_page.dart';
import 'package:flutter_floor/viewsModel/person_view_model.dart';
import 'package:provider/provider.dart';

import 'db/app_database.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  final database = await $FloorAppDatabase.databaseBuilder('app_database.db').build();
  final personRepository = PersonRepository(database);

  runApp(
    ChangeNotifierProvider(
      create: (context) => PersonViewModel(personRepository),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Floor & Provider App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: MainPage(),
    );
  }
}
