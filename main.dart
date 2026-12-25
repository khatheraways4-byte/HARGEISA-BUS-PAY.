import 'package:flutter/material.dart';
void main() => runApp(const HBPApp());
const green = Color(0xFF087A49);
class HBPApp extends StatelessWidget {
  const HBPApp({super.key});
  @override Widget build(BuildContext context) => MaterialApp(
    title: 'HARGAISA BUS PAY', debugShowCheckedModeBanner: false,
    theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: green), useMaterial3: true, scaffoldBackgroundColor: const Color(0xFFF2F8F4)),
    home: const WelcomePage());
}
class WelcomePage extends StatefulWidget { const WelcomePage({super.key}); @override State<WelcomePage> createState()=>_WelcomePageState(); }
class _WelcomePageState extends State<WelcomePage> {
  String lang='Soomaali';
  @override Widget build(BuildContext context)=>Scaffold(body:SafeArea(child:Padding(padding:const EdgeInsets.all(22),child:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
    const Spacer(),const Icon(Icons.directions_bus_filled,size:78,color:green),const SizedBox(height:16),
    const Text('HARGAISA BUS PAY',textAlign:TextAlign.center,style:TextStyle(fontSize:25,fontWeight:FontWeight.w900,color:green)),
    const SizedBox(height:8),const Text('Safar fudud. Lacag-bixin ammaan ah.',textAlign:TextAlign.center),
    const SizedBox(height:30),const Text('Dooro luuqaddaada',style:TextStyle(fontWeight:FontWeight.bold)),
    DropdownButtonFormField<String>(value:lang,items:const [DropdownMenuItem(value:'Soomaali',child:Text('Soomaali')),DropdownMenuItem(value:'English',child:Text('English')),DropdownMenuItem(value:'العربية',child:Text('العربية'))],onChanged:(v)=>setState(()=>lang=v??'Soomaali')),
    const SizedBox(height:14),FilledButton(style:FilledButton.styleFrom(backgroundColor:green,padding:const EdgeInsets.all(16)),onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const RolePage())),child:const Text('NEXT')),
    const Spacer(),const Text('Android · iPhone · Web',textAlign:TextAlign.center,style:TextStyle(color:Colors.black45,fontSize:12))
  ])))));
}
class RolePage extends StatelessWidget { const RolePage({super.key}); @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Dooro adeeggaaga')),body:Padding(padding:const EdgeInsets.all(18),child:Column(children:[
  roleCard(context,Icons.drive_eta,'Darawal','Diiwaangeli baskaaga',const DriverPage()),const SizedBox(height:12),
  roleCard(context,Icons.qr_code_scanner,'Rakaab','Scan QR oo bixi lacagta',const PassengerPage())
]))); }
Widget roleCard(BuildContext c,IconData icon,String title,String sub,Widget page)=>Card(color:Colors.white,child:ListTile(contentPadding:const EdgeInsets.all(18),leading:CircleAvatar(backgroundColor:const Color(0xFFE4F3EA),child:Icon(icon,color:green)),title:Text(title,style:const TextStyle(fontWeight:FontWeight.bold,fontSize:18)),subtitle:Text(sub),trailing:const Icon(Icons.arrow_forward_ios,color:green),onTap:()=>Navigator.push(c,MaterialPageRoute(builder:(_)=>page))));
class DriverPage extends StatefulWidget { const DriverPage({super.key}); @override State<DriverPage> createState()=>_DriverPageState(); }
class _DriverPageState extends State<DriverPage>{
 final name=TextEditingController(),phone=TextEditingController(),bus=TextEditingController(),suffix=TextEditingController(),fare=TextEditingController();
 @override void dispose(){name.dispose();phone.dispose();bus.dispose();suffix.dispose();fare.dispose();super.dispose();}
 Widget field(String label,TextEditingController c,{TextInputType type=TextInputType.text})=>Padding(padding:const EdgeInsets.only(bottom:10),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(label,style:const TextStyle(fontWeight:FontWeight.w600)),const SizedBox(height:5),TextField(controller:c,keyboardType:type,decoration:const InputDecoration())]));
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Diiwaangelinta Darawalka')),body:ListView(padding:const EdgeInsets.all(18),children:[
 field('Magaca oo buuxa',name),field('Telefoonka darawalka',phone,type:TextInputType.phone),field('Taargada baska',bus),field('3-da lambar ee ugu dambaysa ee ZAAD',suffix,type:TextInputType.number),field('Qiimaha kursiga (SlSh)',fare,type:TextInputType.number),
 const Card(child:Padding(padding:EdgeInsets.all(12),child:Text('Lacagta diiwaangelinta: $15. Waxaa loo qorsheeyay in lagu bixiyo ZAAD 638211827 marka payment integration-ka rasmiga ah la xiro.'))),
 FilledButton(onPressed:()=>ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Foomka UI-ga waa diyaar; gudbinta server-ka weli lama xirin.'))),child:const Text('Gudbi codsiga'))
 ]));
}
class PassengerPage extends StatelessWidget { const PassengerPage({super.key}); @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Rakaab')),body:ListView(padding:const EdgeInsets.all(18),children:[
 const Icon(Icons.qr_code_scanner,size:82,color:green),const Text('Scan QR Code-ka kursigaaga',textAlign:TextAlign.center,style:TextStyle(fontSize:20,fontWeight:FontWeight.bold)),const SizedBox(height:16),
 for(final p in ['ZAAD','eDahab','Kaash Plus']) Card(color:Colors.white,child:ListTile(leading:const Icon(Icons.account_balance_wallet,color:green),title:Text(p),subtitle:const Text('Waxay u baahan tahay API rasmi ah'))),
 const Card(child:Padding(padding:EdgeInsets.all(12),child:Text('Lacag dhab ah lama diri karo ilaa merchant API-ga iyo server-ka ammaan ah la isku xiro.')))
 ]));}
class SeatsPage extends StatefulWidget { const SeatsPage({super.key}); @override State<SeatsPage> createState()=>_SeatsPageState(); }
class _SeatsPageState extends State<SeatsPage>{final paid=<int>{};int? selected;
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('40-ka kursi')),body:Padding(padding:const EdgeInsets.all(16),child:Column(children:[
 Text('${paid.length} la xaqiijiyay · ${40-paid.length} aan la bixin'),
 Expanded(child:GridView.builder(itemCount:40,gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:5,crossAxisSpacing:8,mainAxisSpacing:8),itemBuilder:(_,i){final n=i+1;return InkWell(onTap:()=>setState(()=>selected=n),child:Container(decoration:BoxDecoration(color:paid.contains(n)?Colors.green:Colors.red,borderRadius:BorderRadius.circular(10),border:selected==n?Border.all(color:Colors.black,width:3):null),child:Center(child:Text('$n',style:const TextStyle(color:Colors.white,fontWeight:FontWeight.bold)))));})),
 if(selected!=null)Row(children:[Expanded(child:OutlinedButton(onPressed:()=>setState(()=>paid.add(selected!)),child:const Text('Kaash / Mobile yar'))),Expanded(child:OutlinedButton(onPressed:()=>setState(()=>paid.remove(selected!)),child:const Text('Ka noqo')))])
 ])));
}
