// ignore_for_file: non_constant_identifier_names
import 'dart:async';

import 'package:teledart/teledart.dart';
import 'package:teledart/telegram.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:teledart/model.dart';
import 'dart:io';
import 'package:hive/hive.dart';




Future <void> main()async {
var path=Directory.current.path;
Hive.init(path);  
var box=await Hive.openBox("ali");
  var token = '8546448220:AAF0RD_vhaOktFvwOHb4stxf1dFhvVbi3_4';
  final username = (await Telegram(token).getMe()).username;
  var teledart = TeleDart(token, Event(username!));
  teledart.start();


  String apiKey =
      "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";
  Uri url = Uri.https("api.openai.com", "/v1/responses");

 String? command = '' ;
print("Saqlangan loginlar${box.toMap().entries}");

var f ;

f=teledart.onCommand('start')
.listen((message) =>message.reply('Assalomu alaykum botimizga xush kelibsiz'
,replyMarkup: InlineKeyboardMarkup(
  inlineKeyboard:[
[
  InlineKeyboardButton(text: 'login',
  callbackData: '/login'),
  InlineKeyboardButton(text: 'registratsiya',
  callbackData: '/registratsiya'
  ),
],
[
InlineKeyboardButton(text: 'Chatgpt yordami',
callbackData: '/chatgpt'
),
],

  ],))) ;
  f.cancel() ;
teledart.onCallbackQuery().listen((callback){
command = callback.data ;
  
 if(command=="/login"){
teledart.sendMessage(callback.message!.chat.id, "Iltimos loginingizni kirgizing" ) ;
  }else  
if (command == "/registratsiya") {
  teledart.sendMessage(callback.message!.chat.id,
      "Iltimos ismingizni kiriting biz uni login sifatida saqlaymiz");

  var sub;
  sub = teledart.onMessage().listen((message) {
    var login = message.text;
    if (login != null && login.length > 1) {
      box.put(login, login);
      teledart.sendMessage(message.chat.id,
          "✅ Siz muvaffaqiyatli registratsiyadan o'tdingiz. Login-$login Parol-$login");
    } else {
      teledart.sendMessage(message.chat.id,
          "❌ Login yaroqsiz, qayta urinib ko‘ring");
    }
    sub.cancel(); // listenerni o‘chirib tashlaydi
  });
}else if(command=="/chatgpt"){
var  chatgptcode ;
  chatgptcode = 
  teledart.onMessage().listen((message)async{ 
   final response= await http.post(
    url,
    headers: {
      "Content-Type": "application/json",
      "Authorization": "Bearer $apiKey",
    },
    body: json.encode({
      "model": "gpt-5", 
      "input":
          message.text,
    }),
  );
  message.reply("Ai sizga javob beryabdi");
  message.reply(response.body);


  print("AI sizga javob beryabdi");
  print(response.body);
  chatgptcode.cancel() ;
  });
}
}) ;
print(box.toMap()) ;
teledart.onMessage(keyword:"loginlar") .listen((message){
  message.reply("Saqlangan loginlar${box.toMap().entries}");
}) ;

//kelgan messageni termilanga chop qilish
String user;
String yordam_text="";
  // Har bir xabarni VS Code terminaliga chiqarish
  teledart.onMessage().listen((message) {
     user = message.from?.username ?? '${message.from?.firstName} ${message.from?.lastName}';
     yordam_text = message.text ?? '';
    print('👤 Foydalanuvchi: $user | ✉️ Xabar: $yordam_text');
    
  });


teledart.onCommand().listen((message) {
 user = message.from?.username ?? '${message.from?.firstName} ${message.from?.lastName}';
 yordam_text = message.text ?? '';
  if(message.text=='/yordam'){
teledart.sendMessage(8106870738, '👤 Foydalanuvchi: $user | ✉️ Xabar: $yordam_text') ;
  teledart.onMessage().listen((message){
  teledart.sendMessage(8106870738, '👤 Foydalanuvchi: $user | ✉️ Xabar: $yordam_text') ;
}) ;

  }
}) ;




teledart.onMessage().listen((message) {
  if (box.toMap().containsKey(message.text) ) {
 
message.reply('Quydagi darsliklardan birini tanlang'
      ,replyMarkup: ReplyKeyboardMarkup(
      resizeKeyboard: true,

      keyboard:[
          [
            KeyboardButton(text: "/excel"),
            KeyboardButton(text: "/word"),

          ],
          [
              KeyboardButton(text: "/PPT"),
              KeyboardButton(text: "/flutter")
          ],
          [
            KeyboardButton(text: "/yordam"),
          ],

      ],
       ));



teledart.onCommand('flutter')
.listen((message) =>message.reply('Darliklar'
,replyMarkup: InlineKeyboardMarkup(inlineKeyboard: [
  [
              InlineKeyboardButton(text: "Flutter class haqida",
              callbackData: "/flutterclass"
              ),
               InlineKeyboardButton(text: "Flutter var haqida",
              callbackData: "/fluttervar"
              ),
  ],
  [
                InlineKeyboardButton(text: "Flutter hive hotira",
              callbackData: "/flutterhive"
              ),   
  ]
],
),)) ;







//excel darsliklar
teledart.onCommand('excel')

    .listen((message)=> message.reply('quydagi darsliklardan birini tanlang'
      ,replyMarkup: InlineKeyboardMarkup(

      inlineKeyboard:[
          [
            InlineKeyboardButton(
              text: "excel 1chi dars",
              callbackData: "/excel1"
            ),
            InlineKeyboardButton(
              text: "excel 2chi dars",
              callbackData: "/excel2"
            ),

          ],
          [
            InlineKeyboardButton(
              text: "excel darslik",
              callbackData: "/exceldarslik"
              ),
               InlineKeyboardButton(
              text: "excel formulalar",
              callbackData: "/excelformulalar"
              ),

          ],


      ],
       )));


//excel video link
teledart.onCallbackQuery().listen((callback) {
  var data = callback.data;

  switch (data) {
    case "/excel1":
      teledart.sendMessage(
        callback.message!.chat.id,
        "https://youtu.be/MjpouNoLdrc?si=cvpVIr3dvAvYNjIq",
      );
      break;

    case "/excel2":
      teledart.sendMessage(
        callback.message!.chat.id,
        "https://youtu.be/Pt8RELu4t6o?si=EfIpnIQRK8YV4C4X",
      );
      break;

    case "/exceldarslik":
      teledart.sendMessage(
        callback.message!.chat.id,
        "https://youtu.be/z5khOEI3Qyw?si=U8we0iNMrT6x_ifG",
      );
      break;

      case "/excelformulalar":
      teledart.sendMessage(
        callback.message!.chat.id,
        "https://youtu.be/L6TFvWlfhLU?si=dnUf1XIXI7xCkbmL",
      );
      break;

  }
});


//flutter vido link
teledart.onCallbackQuery().listen((callback) {
  var data = callback.data;

  switch(data){

      case "/flutterclass" :
      teledart.sendMessage(callback.message!.chat.id,
      "https://youtu.be/ye8-Pp4srTc?si=8lv5qkyC2JX4v7w1"
      ) ;
      break ;
      case "/fluttervar" :
      teledart.sendMessage(callback.message!.chat.id,
      "https://youtu.be/2Ibsh9FRGlw"
      ) ;
      break ;
      case "/flutterhive" :
      teledart.sendMessage(callback.message!.chat.id,
      "https://youtu.be/_Wjc3Ln8n7w?si=Y97UVd4v8VwDAsTB"
      ) ;
      break ;
  }
  
}) ;

//photo qaytarish
teledart.onUrl().listen((message) {
  message.replyPhoto(message.text) ;
}) ;










  

  }}) ;



}

extension on TeleDart {
  Null get telegram => null;
}













/*


# Add regular dependencies here.
dependencies:
  args: ^2.7.0
  teledart: ^0.6.1
  




*/




























/*
KeyboardButton
teledart.onCommand('start')
.listen((message) =>message.reply('login va parol kiriting'
 ,replyMarkup: ReplyKeyboardMarkup(
resizeKeyboard: true ,

keyboard: [
  [
    KeyboardButton(text: '/login'),
    KeyboardButton(text: '/registratsiya'),
  ],
],
 )) 
 ) ;



inline keyboard if


teledart.onCallbackQuery().listen((callback){
  var tekshirish = callback.data ;
if(tekshirish=='Ali'){
  teledart.sendMessage(callback.message!.chat.id,'quydagi darsliklardan birini tanlang'
      ,replyMarkup: ReplyKeyboardMarkup(
      resizeKeyboard: true,

      keyboard:[
          [
            KeyboardButton(text: "/excel"),
            KeyboardButton(text: "/word"),

          ],
          [
              KeyboardButton(text: "/PPT"),
          ],
          [
            KeyboardButton(text: "yordam"),
          ],

      ],
       ),
  ) ;
}
}) ;





*/

































































































































































































































































































































































































































































































































































































































/*
//yordamni uzatish
teledart.onCommand('/yordam').listen((message){
  message.reply("so'rovingizni yuboring admin sizga javob beradi");
}) ;

teledart.sendMessage(8106870738, 'foydalanuvchi:$user | xabar: $yordam_text') ;
*/














/*
teledart.onCommand('exceldarslik').listen((message) {
  message.reply("https://youtu.be/z5khOEI3Qyw?si=U8we0iNMrT6x_ifG") ;
}) ;

teledart.onCommand('excel1').listen((message) {
  message.reply("https://youtu.be/MjpouNoLdrc?si=cvpVIr3dvAvYNjIq") ;
}) ;

teledart.onCommand('excel2').listen((message) {
  message.reply("https://youtu.be/Pt8RELu4t6o?si=EfIpnIQRK8YV4C4X") ;
}) ;

*/
















/*
teledart.onCommand('menyu')
    .listen((mess){
      mess.reply('''
*********************************************
*      Sanck Fastfood xush kelibsiz         *
* 1. Lavash - 25000  /lavash                *
* 2. Burger - 20000  /burger                *
* 3. Hot-Dog - 15000 /hotdog                *
* 4. Fries - 10000 /fries                   *
* 5. Cola - 5000 /cola                      *
*********************************************
''') ;
    }) ;
String lavashMiqdor="" ;
String burgerMiqdor="" ;
String hotdogMiqdor="" ;
String friesMiqdor="" ;
String colaMiqdor="" ;

  teledart.onMessage()
    .listen((mess){
      String selected = mess.text.toString() ;
      switch (selected) {
        case "1": { 
        mess.reply ("Lavash - 25000 \n olish uchun /lavash") ;
        lavashMiqdor=mess.text! ;
        break;
        }

        case "2": {
          mess.reply ("Burger - 20000\nIltimos miqdorni kiriting") ;
          burgerMiqdor=mess.text! ;
        
          break;
        }

        case "3": {
          mess.reply ("Hot-Dog - 15000\nIltimos miqdorni kiriting") ;
          
        }

        case "4" : {
          mess.reply ("Fries - 10000\nIltimos miqdorni kiriting") ;
          
        }

        case "5" : {
          mess.reply ("Cola - 5000 \n Iltimos miqdorni kiriting") ;
          
        }
      }}) ;


teledart.onCommand('lavash')
    .listen((message){
      message.reply('Iltimos miqdorni kiriting:');
      message.reply("Lavash Narxi ${int.parse(message.text!)*25000}");  
    }); 
    
teledart.onCommand('burger')
    .listen((message){
      message.reply('Iltimos miqdorni kiriting:');
      message.reply("Burger Narxi ${int.parse(message.text!)*20000}");  
    });

teledart.onCommand('hotdog')
    .listen((message){
      message.reply('Iltimos miqdorni kiriting:');
      message.reply("Hot-Dog Narxi ${int.parse(message.text!)*15000}");  
    });

teledart.onCommand('fries')
    .listen((message){
      message.reply('Iltimos miqdorni kiriting:');
      message.reply("Fries Narxi ${int.parse(message.text!)*10000}");  
    });

teledart.onCommand('cola')
    .listen((message){ 
      message.reply('Iltimos miqdorni kiriting:');
      message.reply("Cola Narxi ${int.parse(message.text!)*5000}");  
    });
*/    

















































// int? tanlanganNarx;

// teledart.onMessage().listen((message) {
//   String text = message.text ?? "";

//   // 1–5 bo‘lsa → mahsulot tanlandi
//   if (text == "1") {
//     tanlanganNarx = 25000;
//     message.reply("Lavash tanlandi\nIltimos miqdorni kiriting:");
//     return;
//   }

//   // Agar narx tanlangan bo‘lsa → bu xabar = miqdor
//   if (tanlanganNarx != null) {
//     int? miqdor = int.tryParse(text);

//     if (miqdor == null) {
//       message.reply("Iltimos miqdorni raqam bilan kiriting!");
//       return;
//     }

//     int jami = tanlanganNarx! * miqdor;
//     message.reply("Jami $jami so‘m bo‘ladi.");

//     tanlanganNarx = null; // reset
    
//   }

// if (text == "2") {
//     tanlanganNarx = 20000;
//     message.reply("Burger tanlandi\nIltimos miqdorni kiriting:");
//     return;
//   }

//   // Agar narx tanlangan bo‘lsa → bu xabar = miqdor
//   if (tanlanganNarx != null) {
//     int? miqdor = int.tryParse(text);

//     if (miqdor == null) {
//       message.reply("Iltimos miqdorni raqam bilan kiriting!");
//       return;
//     }

//     int jami = tanlanganNarx! * miqdor;
//     message.reply("Jami $jami so‘m bo‘ladi.");

//     tanlanganNarx = null; // reset
//   }

// if (text == "3") {
//     tanlanganNarx = 15000;
//     message.reply("Hot-dog tanlandi\nIltimos miqdorni kiriting:");
//     return;
//   }

//   // Agar narx tanlangan bo‘lsa → bu xabar = miqdor
//   if (tanlanganNarx != null) {
//     int? miqdor = int.tryParse(text);

//     if (miqdor == null) {
//       message.reply("Iltimos miqdorni raqam bilan kiriting!");
//       return;
//     }

//     int jami = tanlanganNarx! * miqdor;
//     message.reply("Jami $jami so‘m bo‘ladi.");

//     tanlanganNarx = null; // reset
//   }

//   if (text == "4") {
//     tanlanganNarx = 10000;
//     message.reply("Fries tanlandi\nIltimos miqdorni kiriting:");
//     return;
//   }

//   // Agar narx tanlangan bo‘lsa → bu xabar = miqdor
//   if (tanlanganNarx != null) {
//     int? miqdor = int.tryParse(text);

//     if (miqdor == null) {
//       message.reply("Iltimos miqdorni raqam bilan kiriting!");
//       return;
//     }

//     int jami = tanlanganNarx! * miqdor;
//     message.reply("Jami $jami so‘m bo‘ladi.");

//     tanlanganNarx = null; // reset
//   }

//   if (text == "5") {
//     tanlanganNarx = 5000;
//     message.reply("Cola tanlandi\nIltimos miqdorni kiriting:");
//     return;
//   }

//   // Agar narx tanlangan bo‘lsa → bu xabar = miqdor
//   if (tanlanganNarx != null) {
//     int? miqdor = int.tryParse(text);

//     if (miqdor == null) {
//       message.reply("Iltimos miqdorni raqam bilan kiriting!");
//       return;
//     }

//     int jami = tanlanganNarx! * miqdor;
//     message.reply("Jami $jami so‘m bo‘ladi.");

//     tanlanganNarx = null; // reset
//   }

  
// });


extension on TeleDartCallbackQuery {
  Null get text => null;
}