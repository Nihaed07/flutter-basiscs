import 'package:demo/10-11-25/ImageProviderEx.dart';
import 'package:demo/10-11-25/SplashScreen.dart';
import 'package:demo/10-11-25/counter_provider.dart';
import 'package:demo/10-11-25/customclass.dart';
import 'package:demo/10-11-25/image_provider.dart';
// import 'package:demo/counter/counterui.dart';
import 'package:demo/todoo/todoosplash.dart';
// import '../ios/todoo/todoosplash.dart';
import 'package:demo/clean/feedback.dart';
import 'package:demo/clean/pick.dart';
import 'package:demo/clean/reg.dart';
import 'package:demo/clean/role_selection.dart';
import 'package:demo/clean/splash.dart';
import 'package:demo/clean/user_home.dart';
import 'package:demo/clean/welcome.dart';
import 'package:demo/staff/staff%20home.dart';
import 'package:demo/telegram/Drawer.dart';
import 'package:demo/telegram/image_picker.dart';
// import 'package:demo/trip/Expense.dart';
// import 'package:demo/trip/bottommnav.dart';
// import 'package:demo/trip/catagory.dart';
// import 'package:demo/trip/settings.dart';
// import 'package:demo/trip/triphome.dart';
import 'package:demo/tudo/formdtls.dart';
import 'package:demo/tudo/tudoo.dart';
import 'package:demo/washin/user/chat_bot.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
  
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CounterProvider()),
        ChangeNotifierProvider(create: (_) => ImageProviderEx()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(fontFamily: 'font7'),
      debugShowCheckedModeBanner: false,
      // home: MyHome(),
      // home: home_2(),
      // home: home_3(),
      // home:home_4()  ,
      // home: stack(),
      // home: stack_2(),
      // home: cards(),
      // home: ds(),
      // home: desighn2(),
      // home: ae(),
      // home: register(),
      // home:login(),
      // home: text2(),
      // home: button(),
      // home: signup(),
      // home: signin(),
      // home: mouse(),
      // home: list(),
      // home: gridview(),
      // home: chats(),
      // home: bottoomnav(),
      // home: Tabbar(),
      // home: Flight(),
      // home: Percentage(),
      // home: Calculator(),
      // home: GeminiCalculator(),
      // home: Datepick(),
      // home: Timepick(),
      // home: DrawerEx(),
      // home:TodoHome(),
      // home: Formdtls(),
      // home:Formdtls(name: '', age: '', gender: '', languages: [],) ,
      // home: Triphome(),
      // home: Bottomnav(),
      // home: Catagory(),
      // home: Expense(),
      // home: Settings(),
      // home: Splash(),
      // home: Welcome(),
      // home: RoleSelection(),
      // home: Reg(),
      // home: UserHome(),
      // home: Pick(),
      // home: Feedback1(),
      // home: MyApp(),
      // home: homepagestaff(),
      // home: image_picker())
      // home: MyApp(),
      // home: SplashScreen()
      // home: CustomLogin(),
      // home: ImagePEx(),
      // home: TodooSplash(),
    );
    ;
  }
}
