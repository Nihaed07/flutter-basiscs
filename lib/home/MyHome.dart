import 'package:flutter/material.dart';

class MyHome extends StatelessWidget {
  const MyHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Gallery",style: TextStyle(fontWeight: FontWeight.bold),),
        
        backgroundColor:  Color.fromARGB(255, 0, 157, 255),
        
      ),
      backgroundColor: Color.fromARGB(224, 0, 0, 0),
      body: Center(
        child: Container(
          width: 600,
          height: 450,
          decoration: BoxDecoration(
            
            color: Color.fromARGB(255, 0, 157, 255),
            borderRadius: BorderRadius.circular(10)
          ),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(children: [
              Row(
                children: [
                  Container(height: 100, width: 300, 
                  decoration: BoxDecoration(
                    
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: NetworkImage("https://media.istockphoto.com/id/1280385511/photo/colorful-background.jpg?s=612x612&w=0&k=20&c=kj0PRQlgvWLzA1-1me6iZp5mlwsZhC4QlcvIEb1J1bs=")),
                    
                    color: Colors.white,
                    borderRadius: BorderRadiusDirectional.circular(10)
                  ),),
                  const SizedBox(
                    width: 10,
                  ),
                  Container(height: 100, width: 130, decoration: BoxDecoration(
                    image: DecorationImage( 
                      fit: BoxFit.cover,
                      
                      image: NetworkImage("https://images.unsplash.com/photo-1593696954577-ab3d39317b97?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjB8fGZyZWUlMjBpbWFnZXN8ZW58MHx8MHx8fDA%3D")),
                    color: Colors.white,
                    borderRadius: BorderRadiusDirectional.circular(10)
                  ),),
                  const SizedBox(
                    width: 10,
                  ),
                  Container(height: 100, width: 130, decoration: BoxDecoration(
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS8FtfmsssmtxZf6kokdEamdzFmlwot4DvA6A&s")),
                    color: Colors.white,
                    borderRadius: BorderRadiusDirectional.circular(10)
                  ),)
                ],
              ),
              SizedBox(height: 10,),
               Row(
                children: [
                  Column(
                    children: [
                      Container(
                        height: 100,
                        width: 100,
                       decoration: BoxDecoration(
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image:NetworkImage("https://thumbs.dreamstime.com/b/breathtaking-views-hawaii-s-beautiful-scenery-beautiful-nature-professional-photo-no-people-ar-v-job-id-c-d-de-f-bc-ae-cee-ae-356178916.jpg")),
                    color: Colors.white,
                    borderRadius: BorderRadiusDirectional.circular(10)
                  ),
                      ),
                      SizedBox(height: 10,),
                      Container(
                        height: 100,
                        width: 100,
decoration: BoxDecoration(
  image: DecorationImage(
    fit: BoxFit.cover,
    image: NetworkImage("https://static.desygner.com/wp-content/uploads/sites/13/2022/05/04141642/Free-Stock-Photos-01.jpg")),
                    color: Colors.white,
                    borderRadius: BorderRadiusDirectional.circular(10)
                  ),                      ),
                      
                    ],
                  ),
                  SizedBox(width: 10,),
                  Container(
                        height: 210,
                        width: 470,
                       decoration: BoxDecoration(
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: NetworkImage("https://t4.ftcdn.net/jpg/02/56/10/07/360_F_256100731_qNLp6MQ3FjYtA3Freu9epjhsAj2cwU9c.jpg")),
                    color: Colors.white,
                    borderRadius: BorderRadiusDirectional.circular(10)
                  ),
                      ),
                ],
              ),
              SizedBox(height:10,),
              Row(children: [
                Container(height: 100,width: 137,decoration: BoxDecoration(
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: NetworkImage("https://static.vecteezy.com/vite/assets/photo-masthead-375-BoK_p8LG.webp")),
                    color: Colors.white,
                    borderRadius: BorderRadiusDirectional.circular(10)
                  ),
                ),
                SizedBox(width: 10,),
                Container(height: 100,width: 137,decoration: BoxDecoration(
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQO8yhOtHmvDX3BpLgNjSyFzrjBOCJwOpeeCA&s")),
                    color: Colors.white,
                    borderRadius: BorderRadiusDirectional.circular(10)
                  ),
                ),
                 SizedBox(width: 10,),
                Container(height: 100,width: 137,decoration: BoxDecoration(
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: NetworkImage("https://png.pngtree.com/background/20250104/original/pngtree-free-hd-wallpaper-4k-new-background-picture-image_15546678.jpg")),
                    color: Colors.white,
                    borderRadius: BorderRadiusDirectional.circular(10)
                  ),
                ), SizedBox(width: 10,),
                Container(height: 100,width: 137,decoration: BoxDecoration(
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQAqapNdM7mXV8SRAUG6iNzk1WsWWQJ6WQ9GHHqNLCYGDAePKu06NfQJ-X7AdW0IG3Xe_k&usqp=CAU")),
                    color: Colors.white,
                    borderRadius: BorderRadiusDirectional.circular(10)
                  ),
                ),
              ],)
            ]),
          ),
        ),
      ),
    );
  }
}
