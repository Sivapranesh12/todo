import 'package:material_ui/material_ui.dart';

void main() {
  runApp( MyApp());
}
class MyApp extends StatefulWidget{
  @override
  State<MyApp> createState() => _MyAppState();
}
class _MyAppState extends State<MyApp> {
  String displayText ="No Text Data"; 
  List<String> tasklist=[];
  TextEditingController textController = TextEditingController();


  @override
  Widget build(BuildContext context) {return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Todo List App"),
          backgroundColor: Colors.blueAccent,
        ),
        body: Column(       
          children: [

            Row(
              children: [
                Expanded(
                  child:  Container(
                  padding: EdgeInsets.all(5),
                  child: TextField(
                    controller: textController,
                    decoration: InputDecoration(border: OutlineInputBorder(),
                    label: Text("Username"),
                    ),),),
                ),
                MaterialButton(
                  color: Colors.blue,
                  height: 50,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                  onPressed: (){
                    setState(() {
                      if(textController.text != ""){
                    tasklist.add(textController.text);
                    textController.clear();}
                });
              },
              child: Text("Add"),
            ),
              ],
            ),
            
            Flexible(
              child: ListView.builder(
                itemCount: tasklist.length,
                itemBuilder: (context, index){
                  return Row(children: [
                    Expanded(
                    child: Container(
                    padding: EdgeInsets.all(7),
                    child: Text(tasklist[index]),
                  ),
                ),
                MaterialButton(
                  child: Icon(Icons.delete, color: Colors.blue),onPressed: () {

                    setState(() {
                      tasklist.removeAt(index);
                    });
                  },)
                
                ],
              );
                },),
            )
          ],
        )
      ),
    );    
  }
}
