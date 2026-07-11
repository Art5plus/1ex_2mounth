import 'package:flutter/material.dart';

class FeedbackScreen extends StatefulWidget {
  @override
  FeedbackScreenState createState() => FeedbackScreenState();


}

class FeedbackScreenState extends State<FeedbackScreen> {
  TextEditingController Username = TextEditingController();
  String name = "";
  bool isSent = false;
  bool ErrorShowName = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        centerTitle: true,
        title: Text('Обратная связь'),
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Напишите нам',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 20),

            Text(
              'Введите ваше имя и нажмите кнопку отправки.',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 20),

            TextField(
              onChanged: (value) {name = value;},
              controller: Username,
              keyboardType: TextInputType.text,
              decoration: InputDecoration(
                labelText: 'Ваше имя',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20,),
          Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: () {
              setState(() {
                if(name.isEmpty){
                  isSent = false;
                  ErrorShowName = true;
                }else {
                  ErrorShowName = false;
                isSent = true;}
              });
            }, child: Text('Отправить'),
            ),
          ],
        ),

        if(ErrorShowName)
        Center(child: Text('Пожалуйста введите имя !!!',style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,
        color: Colors.red),),),
        SizedBox(height: 20),
        if (isSent)
        Center(
          child: Text('Отправлено! Спасибо, $name',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,
          color: Colors.green),
          ),
        )
        ],
        ),
        
      ),
    );
  }
}
