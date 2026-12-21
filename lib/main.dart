import 'package:flutter/material.dart';
import 'package:roti_bank/Update.dart';
import 'package:roti_bank/listview.dart';
import 'package:roti_bank/search.dart';


void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return new MaterialApp(
      title: 'Flutter Demo',
      theme: new ThemeData(
        primarySwatch: Colors.cyan,
      ),
      home: new FirstRoute(),
    );
  }
}
class FirstRoute extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: new Text(
          "Menu",
          style: new TextStyle(
            fontSize: 18.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body:Center(
        child: new Column(

          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[

            new RaisedButton(
              shape: StadiumBorder(),
              padding: EdgeInsets.symmetric(vertical: 20.0, horizontal: 110.0),
              textColor: Colors.white,
              color: Colors.cyan[600],
              child: Text('List View',
                style: TextStyle(
                  fontSize: 17.0,
                  fontWeight: FontWeight.bold,
                ),),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Listview()),

                );
              },
            ),
            const SizedBox(height: 30),
            new RaisedButton(
              shape: StadiumBorder(),
              padding: EdgeInsets.symmetric(vertical: 20.0, horizontal: 117.0),
              textColor: Colors.white,
              color: Colors.cyan[600],
              child: Text('Update',
                style: TextStyle(
                  fontSize: 17.0,
                  fontWeight: FontWeight.bold,
                ),),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Update()),
                );
              },
            ),
            const SizedBox(height: 30),
            new RaisedButton(
              shape: StadiumBorder(),
              padding: EdgeInsets.symmetric(vertical: 20.0, horizontal: 115.0),
              textColor: Colors.white,
              color: Colors.cyan[600],
              child: Text('Weather',
                style: TextStyle(
                  fontSize: 17.0,
                  fontWeight: FontWeight.bold,
                ),),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Search()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
