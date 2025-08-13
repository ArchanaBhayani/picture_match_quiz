import 'dart:async';
import 'package:flutter/material.dart';
import 'AllData.dart';
import 'Select_Level_Page.dart';
import 'main.dart';

class Level_Page extends StatefulWidget {
  int levelNo;
  int levelIndex;
  Level_Page(this.levelNo, this.levelIndex, {super.key});

  @override
  State<Level_Page> createState() => _Level_PageState();
}

class _Level_PageState extends State<Level_Page> with TickerProviderStateMixin{
  List<String> tapList = [];
  List<String> imgs = [];
  List<int> tapindex = [];
  int items = 0;
  Timer? time;
  AnimationController? animationController;
  Animation? animation;
  int animationTime=5;

  @override
  void initState()
  {
    super.initState();

    AllData.images.shuffle();

    if(widget.levelIndex < 3)
    {
      items = 12;
    }
    else if(widget.levelIndex < 6)
    {
      items = 16;
    }
    else
    {
      items = 20;
    }

    for(int i = 0; i < items / 2; i++)
    {
      imgs.add(AllData.images[i]);
      imgs.add(AllData.images[i]);
    }
    imgs.shuffle();
    tapList = List.filled(imgs.length, "tap");

    animationController = AnimationController(vsync: this,duration: Duration(seconds: animationTime));
    animation = Tween<double>(begin: animationTime.toDouble(),end: 0).animate(animationController!);
    animationController!.forward();

    animation!.addListener(() {
      setState(() {
        if(animation!.isCompleted)
          {

            for(int i=0;i<imgs.length;i++)
              {
                tapList[i]="untap";
              }

            animationTime=30;
            animationController = AnimationController(vsync: this,duration: Duration(seconds: animationTime));
            animation = Tween<double>(begin: 0,end: animationTime.toDouble()).animate(animationController!);
            animationController!.forward();
            animation!.addListener(() {
              setState(() {

              });
            },);

          }

      });

    },);
    timer();
  }


  @override
  void dispose() {
    animationController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff009688),
        title: Text(
          'Level No:-${widget.levelNo} / Second -${time!.tick}',
          style: TextStyle(
            fontSize: 25,
            color: Colors.white,
          ),
        ),
      ),
      body: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result)
        {
          if(!didPop)
          {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
              return HomePage();
            }));
          }
        },
        child: Column (
          children: [
            Container (
              margin: EdgeInsets.all(20),
              child: LinearProgressIndicator(
                color: Colors.black12,
                borderRadius: BorderRadius.circular(20),
                minHeight: 10,
                value: (animationTime==5)?1-animationController!.value:animationController!.value,
                valueColor: AlwaysStoppedAnimation<Color>(
                  Colors.black, // Progress color
                ),
              ),
            ),
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: items == 12 ? 3 : items == 16 ? 4 : 5,
                ),
                itemCount: items,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      setState(() {
                        imagematch(index);
                      });
                    },
                    child: Container(
                      margin: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Color(0xff009688),
                        border: Border.all(
                          width: 2.0,
                          color: Colors.black,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: tapList[index] == 'tap'
                          ? Image.asset(
                        "images/${imgs[index]}",
                        fit: BoxFit.contain,
                      )
                          : null,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> imagematch(int index) async {
    if (tapList[index] == 'untap' && tapindex.length < 2) {
      tapList[index] = 'tap';
      tapindex.add(index);

      if (tapindex.length == 2) {
        if (imgs[tapindex[0]] == imgs[tapindex[1]]) {
          tapindex.clear();
          checkWin();
        } else {
          await Future.delayed(Duration(seconds: 1)).then((value) {
            tapList[tapindex[0]] = 'untap';
            tapList[tapindex[1]] = 'untap';
            tapindex.clear();
            setState(() {});
          });
        }
      }
    }
  }

  void checkWin() {
    if(!tapList.contains('untap'))
    {
      AllData.lastlevel = widget.levelNo + 1;

      if(Preference.getLevelStatus(widget.levelNo)=="pending")
      {
        print("Last level = ${widget.levelNo}");
        Preference.setLastLevel(widget.levelNo+1);
      }
      Preference.setWin(widget.levelNo);

      int timeTaken = time!.tick;
      Preference.setLeveltimeCnt(widget.levelNo, timeTaken);
      
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return AlertDialog(
            backgroundColor: Colors.white,
            title: Text(
              'NEW RECORD!',
              style: TextStyle(
                color: Colors.black,
                fontSize: 15,
                  fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Completed the Level',
                  style: TextStyle(
                    fontSize: 20,
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) {
                      return Select_Level();
                    },
                   )
                  );
                },
                child: Text(
                  'Ok',
                  style: TextStyle(
                    color: Color(0xff009688),
                  ),
                ),
              ),
            ],
          );
        },
      );
    }
  }
  void timer()
  {
    time = Timer.periodic(Duration(seconds: 1), (timer)
    {
      if (time!.tick == 30)
      {
        time!.cancel();
      }
      setState(() {});
    });
  }

}