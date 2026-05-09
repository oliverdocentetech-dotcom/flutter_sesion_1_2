import 'package:flutter/material.dart';
import 'package:test_flutter_class/detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final _nameController = TextEditingController();
  String _name = '';

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text('Home Screen'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.mobile_friendly, size: 40, color: Colors.deepOrange,),
                SizedBox(
                  width: 10,
                ),
                Text('Hola mundo!',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepOrange
                )),
              ],
            ),
            SizedBox(
              height: 20,
            ),
            Text('Mi nombre es: '+_name),
            SizedBox(
              height: 20,
            ),
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Ingrese su nombre',
                hintText: 'Ej: Juan Pérez',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            ElevatedButton(
                onPressed: () {
                  setState(() {
                    _name = _nameController.text;
                  });
                },
                child: Text('Actualizar nombre')),
            ElevatedButton(
                onPressed: (){
                  Navigator.push(
                      context, MaterialPageRoute(
                      builder: (context) => DetailScreen(
                          name: _nameController.text)));
                },
                child: Text('Ir a detalle'))
          ],
        ),
      ),
    );
  }
}