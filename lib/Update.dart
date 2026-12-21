import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart';

class Update extends StatefulWidget {
  @override
  HomeState createState() => HomeState();
}

class HomeState extends State<Update> {
  List<Item> items = List();
  Item item;
  DatabaseReference itemRef;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();


  @override
  void initState() {
    super.initState();
    item = Item("");
    final FirebaseDatabase database = FirebaseDatabase.instance; //Rather then just writing FirebaseDatabase(), get the instance.
    itemRef = database.reference().child('city_name');
    itemRef.onChildAdded.listen(_onEntryAdded);
    itemRef.onChildChanged.listen(_onEntryChanged);
  }

  _onEntryAdded(Event event) {
    setState(() {
      items.add(Item.fromSnapshot(event.snapshot));
    });
  }

  _onEntryChanged(Event event) {
    var old = items.singleWhere((entry) {
      return entry.key == event.snapshot.key;
    });
    setState(() {
      items[items.indexOf(old)] = Item.fromSnapshot(event.snapshot);
    });
  }

  void handleSubmit() {
    final FormState form = formKey.currentState;

    if (form.validate()) {
      form.save();
      form.reset();
      itemRef.push().set(item.toJson());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: new Text(
          "Update",
          style: new TextStyle(
              fontSize: 18.0,
              fontWeight: FontWeight.bold,
              color: Colors.black87),
        ),
      ),
      resizeToAvoidBottomPadding: false,
      body: Column(

        children: <Widget>[
          Flexible(
            flex: 0,
            child: Center(
              child: Form(

                key: formKey,
                child: Flex(
                  direction: Axis.vertical,
                  children: <Widget>[
                    new Padding(padding: EdgeInsets.only(top: 190.0,left: 32, right: 32,)),

                    ListTile(

                      title: TextFormField(

                        decoration: new InputDecoration(

                          labelText: "Enter a City Name",

                          fillColor: Colors.white,
                          border: new OutlineInputBorder(
                            borderRadius: new BorderRadius.circular(25.0),
                            borderSide: new BorderSide(
                                color: Colors.blue,
                                style: BorderStyle.solid,
                            ),
                          ),
                        ),
                        initialValue: "",
                        onSaved: (val) => item.title = val,
                        validator: (val) => val == "" ? val : null,
                      ),
                    ),
                    SizedBox(height: 20,),
                    Container(
                      padding: EdgeInsets.only(left: 32, right: 32,),
                      width: double.infinity,
                      height: 50,
                      child: FlatButton(
                        shape: StadiumBorder(),
                        onPressed: (){
                          handleSubmit();
                        },
                        color: Colors.cyan[600],
                        textColor: Colors.white,
                        child: Text("Submit", style: TextStyle(fontSize: 16),),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
          Flexible(
            child: FirebaseAnimatedList(
              query: itemRef,
              itemBuilder: (BuildContext context, DataSnapshot snapshot,
                  Animation<double> animation, int index) {
                return new ListTile(
                  leading: Icon(Icons.message),
                  title: Text(items[index].title),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class Item {
  String key;
  String title;

  Item(this.title);

  Item.fromSnapshot(DataSnapshot snapshot)
      : key = snapshot.key,
        title = snapshot.value["title"];

  toJson() {
    return {
      "title": title,
    };
  }
}