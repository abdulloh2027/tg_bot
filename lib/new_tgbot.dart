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
  var token = '8568458876:AAEmJccbcI3Rap5G7JOXVpXQO40ieMNAnjI';
  final username = (await Telegram(token).getMe()).username;
  var teledart = TeleDart(token, Event(username!));
  teledart.start();


  String apiKey =
      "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";
  Uri url = Uri.https("api.openai.com", "/v1/responses");
 
TeleDartMessage message;
teledart.onCommand('start').listen((message){
   startfunksiya(message) ;
});


teledart.onCommand('start').listen((message) {

}) ;



(callbackQuery) {
    var data = callbackQuery.data;
    if (data == '/login') {
      teledart.telegram.sendMessage(callbackQuery.from.id, 'Login jarayoni boshlandi');
    } else if (data == '/registratsiya') {
      teledart.telegram.sendMessage(callbackQuery.from.id, 'Registratsiya jarayoni boshlandi');
    } else if (data == '/chatgpt') {
      teledart.telegram.sendMessage(callbackQuery.from.id, 'ChatGPT yordamiga xush kelibsiz!');
    }
};
















}















void startfunksiya(TeleDartMessage message){
message.reply('Assalomu alaykum botimizga xush kelibsiz'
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

  ],)) ;
}






void loginfunksiya(TeleDartMessage message){
  message.reply(
      'Assalomu alaykum botimizga xush kelibsiz',
      replyMarkup: InlineKeyboardMarkup(
        inlineKeyboard: [
          [
            InlineKeyboardButton(text: 'login', callbackData: '/login'),
            InlineKeyboardButton(text: 'registratsiya', callbackData: '/registratsiya'),
          ],
          [
            InlineKeyboardButton(text: 'Chatgpt yordami', callbackData: '/chatgpt'),
          ],
        ],
      ),
    );
}
































extension on TeleDart {
  get telegram => null;
}
