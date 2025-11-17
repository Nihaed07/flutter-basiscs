import 'package:flutter/material.dart';

class home_2 extends StatefulWidget {
  const home_2({super.key});

  @override
  State<home_2> createState() => _home_2State();
}

class _home_2State extends State<home_2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10)),
          height: 636,
          width: 400,
          
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.purple,borderRadius: BorderRadius.circular(10)),
                  height: 300,
                  width: 400,
                  
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                         color: Colors.green,
                        borderRadius: BorderRadius.circular(10)),
                      height: 200,
                      width: 190,
                     
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Column(
                      children: [Container(
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius:BorderRadius.circular(10)),
                        height: 50,
                        width:183 ,
                        
                      ),
                        SizedBox(
                  height: 10,
                ),
                    
                      Container(
                        decoration: BoxDecoration(
                            color: Colors.red,
                          borderRadius:BorderRadius.circular(10) ),
                        height:140 ,
                        width: 183,
                      
                      ),
                      ],
                      

                    ),
                   
                    
                  ],
                
               

              
            ),
            SizedBox(height: 10,),
            
            Column(children: [Container(
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(10)),
              height: 100,
              width: 380,
              
            )],)
              ],
            
          ),
          
        ),
      ),
    ),
    );
  }
}
