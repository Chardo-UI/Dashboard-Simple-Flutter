import 'package:dashboard/main.dart';
import 'package:flutter/material.dart';

class MyCalculator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Kalkulator Sederhana',
      theme: ThemeData(
        primarySwatch: Colors.orange,
      ),
      home: Calculator(),
    );
  }
}

class Calculator extends StatefulWidget {
  @override
  _CalculatorState createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  Widget calcbutton(String btntxt, Color btncolor, Color txtcolor) {
    return Container(
      child: ElevatedButton(
        onPressed: () {
          calculation(btntxt);
        },
        child: Text(
          btntxt,
          style: TextStyle(
            fontSize: 20, 
            color: txtcolor
          ),
        ),
        style: ElevatedButton.styleFrom(
          shape: CircleBorder(),
          backgroundColor: btncolor,
          padding: EdgeInsets.all(20)
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text('Kalkulator Sederhana'),
        backgroundColor: Colors.blueGrey,
        leading: IconButton(
        icon: Icon(Icons.arrow_back),
        onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => MyApp()));
      },
    ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 5),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Text(
                      text,
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 100
                      ),
                    ),
                  )
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                calcbutton('AC', Colors.grey, Colors.black),
                calcbutton('+/-', Colors.grey, Colors.black),
                calcbutton('%', Colors.grey, Colors.black),
                calcbutton('/', Colors.orange, Colors.white)
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                calcbutton('7', Colors.grey.shade800, Colors.white),
                calcbutton('8', Colors.grey.shade800, Colors.white),
                calcbutton('9', Colors.grey.shade800, Colors.white),
                calcbutton('x', Colors.orange, Colors.white)
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                calcbutton('4', Colors.grey.shade800, Colors.white),
                calcbutton('5', Colors.grey.shade800, Colors.white),
                calcbutton('6', Colors.grey.shade800, Colors.white),
                calcbutton('-', Colors.orange, Colors.white)
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                calcbutton('1', Colors.grey.shade800, Colors.white),
                calcbutton('2', Colors.grey.shade800, Colors.white),
                calcbutton('3', Colors.grey.shade800, Colors.white),
                calcbutton('+', Colors.orange, Colors.white)
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: (){
                    calculation('0');
                  }, 
                  child: Text(
                    '0',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    shape: StadiumBorder(),
                    backgroundColor: Colors.grey,
                    padding: EdgeInsets.fromLTRB(34, 20, 120, 20)
                  )
                ),
                calcbutton('.', Colors.grey, Colors.white),
                calcbutton('=', Colors.orange, Colors.white)
              ],
            ),
            SizedBox(height: 10),
          ],
        ),
        ),

    );
  }

  String text = '0';
  String result = '';
  String finalResult = '';
  double numOne = 0;
  double numTwo = 0;
  String opr = '';  
  String preOpr = '';

  void calculation(String btntxt) {
    try {
      if (btntxt == 'AC') {
        text = '0';
        result = '';
        finalResult = '';
        numOne = 0;
        numTwo = 0;
        opr = '';
        preOpr = '';
      }
      else if (btntxt == '=' && opr == '='){
        if (preOpr == '+') {
          finalResult = add();
        }
        else if (preOpr == '-') {
          finalResult = sub();
        }
        else if (preOpr == 'x') {
          finalResult = mul();
        }
        else if (preOpr == '/') {
          finalResult = div();
        }
      }
      else if (btntxt == '+' || btntxt == '-' || btntxt == 'x' || btntxt == '/' || btntxt == '=') {
        if(result.isEmpty) {
          result = '0';
        }
        if (numOne == 0 && result.isNotEmpty) {
          numOne = double.parse(result);
        } else if (result.isNotEmpty) {
          numTwo = double.parse(result);
        }

        if (opr == '+') {
          finalResult = add();
        }
        else if (opr == '-') {
          finalResult = sub();
        }
        else if (opr == 'x') {
          finalResult = mul();
        }
        else if (opr == '/') {
          finalResult = div();
        }
        preOpr = opr;
        opr = btntxt;
        result = '';

        if (finalResult.isEmpty) {
          finalResult = text;
        }
      }

      else if (btntxt == '%') {
        if (result.isNotEmpty) {
          double percent = double.parse(result) / 100;
          result = percent.toString();
          finalResult = doesContainDecimal(result);
        }
      }
       else if (btntxt == '+/-') {
        if (result.isNotEmpty) {
          if (result.toString().startsWith('-')) {
            result = result.toString().substring(1);
          } else {
            result = '-' + result.toString();
          }
          finalResult = result;
        } else if (finalResult.isNotEmpty && finalResult != '0') {
          String currentResult = text;
          if (finalResult.toString().startsWith('-')) {
            currentResult = currentResult.substring(1);
          } else {
            finalResult = '-' + finalResult.toString();
          }
          finalResult = currentResult;
          result = currentResult;
        }
      }

      else if (btntxt == '.') {
        if (!result.toString().contains('.')) {
          if (result.isEmpty) {
            result = '0.';
          } else {
            result = result.toString() + '.';
          }   
        }
        finalResult = result;
      }

      else {
        if (result == 'Error') {
          result = '';
        }
        result = result + btntxt;
        finalResult = result;
      }
      setState(() {
        if (finalResult.isNotEmpty) {
          text = finalResult;
        } else {
          text = '0';
        }
      });

    } catch(e) {

    }
  }
  String add(){
    try {
      double sum = numOne + numTwo;
      result = sum.toString();
      numOne = sum;
      return result;
    } catch(e) {
      return 'Error';
    }
  }

  String sub(){
    try {
      double x = numOne - numTwo;
      result = x.toString();
      numOne = x;
      return result;
    } catch(e) {
      return 'Error';
    }
  }

  String mul(){
    try {
      double z = numOne * numTwo;
      result = z.toString();
      numOne = z;
      return result;
    } catch(e) {
      return 'Error';
    }
  }

  String div(){
    try {
      double bagi = numOne / numTwo;
      result = bagi.toString();
      numOne = bagi;
      return result;
    } catch(e) {
      return 'Error';
    }
  }

  String doesContainDecimal(String result) {
    try {
      if (result.contains('.')) {
        List<String> splitDecimal = result.split('.');
        if (splitDecimal.length > 1) {
          bool isAllZeros = splitDecimal[1].replaceAll('0', '').isEmpty;
          if (isAllZeros) {
            return splitDecimal[0];
          }
        }
        return result;
      }
      return result;
    } catch(e) {
      return 'Error';
    }
  }


}


