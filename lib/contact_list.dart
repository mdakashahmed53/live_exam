import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> contactList = [
      {"name": "Jawad", "number": "01711111111"},
      {"name": "Ferdus", "number": "01822222222"},
      {"name": "Hasan", "number": "01933333333"},
      {"name": "Akash", "number": "01333333333"},
      {"name": "Rakib", "number": "01433333333"},
      {"name": "Akash", "number": "01633333333"},
    ];

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text('Contact List'),
          centerTitle: true,
          backgroundColor: Colors.grey,
          titleTextStyle: TextStyle(
            fontSize: 20,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(
                  // hint: Text('Enter here'),
                  hintText: 'Enter Here',
                  labelText: 'Name',
                ),
              ),
              SizedBox(height: 10),
              TextFormField(
                decoration: InputDecoration(
                  // hint: Text('Enter here'),
                  hintText: 'Enter Here',
                  labelText: 'Number',
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                height: 40,
                child: ElevatedButton(
                  onPressed: () {},
                  child: Text('Add', style: TextStyle(fontSize: 23)),
                ),
              ),
              SizedBox(height: 10),
              Expanded(
                child: ListView.builder(
                  itemCount: contactList.length,
                  itemBuilder: (context, index) {
                    return Card(
                      child: ListTile(
                        title: Text(contactList[index]['name']!),
                        subtitle: Text(contactList[index]['number']!),
                        leading: Icon(Icons.person, size: 40),
                        trailing: Icon(
                          Icons.phone,
                          size: 35,
                          color: Colors.blue,
                        ),
                        titleTextStyle: TextStyle(
                          color: Colors.red,
                          fontSize: 20,
                        ),
                        subtitleTextStyle: TextStyle(
                          fontSize: 18,
                          color: Colors.black54,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
