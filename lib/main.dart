import 'package:flutter/material.dart';
void main()
{
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: mainpage(),
  ));
}
class mainpage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            color: Colors.red,
            height: MediaQuery.of(context).size.height/2,
            width: double.infinity,
            child: Center(
              child: MaterialButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)
                => Gamepage()));
              },
                color: Colors.white,
                shape: CircleBorder(),
                height: 100,
                minWidth: 100,
              child: Text("START"),),
            ),
          ),
          Container(
            color: Colors.yellowAccent,
            height: MediaQuery.of(context).size.height/2,
            width: double.infinity,
            child: Center(
              child: MaterialButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)
                => Gamepage()));
              },
                color: Colors.white,
                shape: CircleBorder(),
                height: 100,
                minWidth: 100,
              child: Text("START"),),
              
            ),
          )
        ],
      ),
    );
  }
}

class Gamepage extends StatefulWidget {


  @override
  State<Gamepage> createState() => _GamepageState();
}

class _GamepageState extends State<Gamepage> {
  double RedCardheight = 0;
  double YellowCardheight = 0;

  int PlayerAscore = 0;
  int PlayerBscore = 0;

  bool initialized = false;
  @override
  Widget build(BuildContext context) {


    if (initialized == false){
      RedCardheight = MediaQuery.of(context).size.height /2;
      YellowCardheight = MediaQuery.of(context).size.height /2;
      initialized = true;
    }


    return Scaffold(
      body: Column(
        children: [
          MaterialButton(
            onPressed: (){
              print(RedCardheight);
              setState(() {
                RedCardheight = RedCardheight + 30;
                YellowCardheight = YellowCardheight -30;
                PlayerAscore = PlayerAscore +5;
              });

              double screenheight = MediaQuery.of(context).size.height;
              double winningheight = MediaQuery.of(context).size.height-80;

              if (RedCardheight > winningheight){
                Navigator.push(context, MaterialPageRoute(builder: (context)
                =>ResultPage(PlayerAscore ,"a")));
              }
            },
            padding: EdgeInsets.zero,
            child: Container(
              color: Colors.red,
              height: RedCardheight,
              width: double.infinity,
              alignment: Alignment.topLeft,
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                      child: Text("Player A",
                        style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),)),
                  Text(PlayerAscore.toString(),style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),)
                ],
              ),
            ),
          ),
          MaterialButton(
            onPressed: (){
              setState(() {
                YellowCardheight = YellowCardheight +30;
                RedCardheight = RedCardheight -30;
                PlayerBscore = PlayerBscore +5;
              });
              double winningheight = MediaQuery.of(context).size.height -80;
              print(YellowCardheight);
              print(winningheight);

              if (YellowCardheight>winningheight){
                Navigator.push(context,
                MaterialPageRoute(builder: (context)=>ResultPage(PlayerBscore, "b")));
              }

            },
            padding: EdgeInsets.zero,
            child: Container(
              color: Colors.yellowAccent,
              height: YellowCardheight,
              width: double.infinity,
              alignment: Alignment.bottomLeft,
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(child: Text("Player B",
                  style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),)),
                  Text(PlayerBscore.toString(),style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),)
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

class ResultPage extends StatelessWidget {
  int score = 0;
  String player = "";
  ResultPage(this.score, this.player);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: player == "a" ? Colors.red : Colors.yellowAccent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(score.toString(),style: TextStyle(fontSize: 60,fontWeight: FontWeight.bold),),
            Text(player == "a" ? "PLAYER A WON" : "PLAYER B WON",
              style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
            MaterialButton(onPressed: (){
              Navigator.pop(context);
              Navigator.pop(context);
            },
              color: Colors.white,
              child: Text("RESTART"),
            ),
          ],
        ),
      )
    );
  }
}
