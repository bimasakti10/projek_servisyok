import 'package:flutter/material.dart';
import 'login_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() =>
      _OnboardingPageState();
}

class _OnboardingPageState
    extends State<OnboardingPage> {

  final PageController controller =
      PageController();

  int currentPage = 0;

  List data = [

    {
      "gambar":"assets/images/mekanik.png",
      "judul":"Selamat Datang di",
      "merah":"SERVISYOK",
      "isi":
      "SERVISYOK bantu kamu mengatur dan mengingat jadwal kendaraan"
    },

    {
      "gambar":"assets/images/mesin.png",
      "judul":"Servis Kendaraanmu",
      "merah":"Sekarang!",
      "isi":
      "Kendaraan juga butuh perawatan"
    },

    {
      "gambar":"assets/images/bingung.png",
      "judul":"Bingung Mau Servis",
      "merah":"Dimana?",
      "isi":
      "Tenang, kamu bisa servis kendaraan di SERVISYOK"
    }

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [

            Expanded(
              child: PageView.builder(
                controller: controller,

                onPageChanged: (value){

                  setState(() {
                    currentPage=value;
                  });

                },

                itemCount: data.length,

                itemBuilder:(context,index){

                  return Padding(
                    padding:
                    EdgeInsets.all(30),

                    child: Column(

                      children: [

                        SizedBox(
                          height:50,
                        ),

                        Image.asset(
                          data[index]
                          ["gambar"],
                          height:250,
                        ),

                        SizedBox(
                          height:50,
                        ),

                        Text(
                          data[index]
                          ["judul"],

                          textAlign:
                          TextAlign.center,

                          style: TextStyle(
                              fontSize:36,
                              fontWeight:
                              FontWeight.bold
                          ),
                        ),

                        Text(
                          data[index]
                          ["merah"],

                          style: TextStyle(
                              color:Colors.red,
                              fontSize:36,
                              fontWeight:
                              FontWeight.bold
                          ),
                        ),

                        SizedBox(
                          height:30,
                        ),

                        Text(
                          data[index]
                          ["isi"],

                          textAlign:
                          TextAlign.center,

                          style:
                          TextStyle(
                              fontSize:18
                          ),
                        ),

                        Spacer(),

                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment.center,

                          children:
                          List.generate(

                              data.length,

                                  (i){

                                return Container(
                                  margin:
                                  EdgeInsets.all(5),

                                  width:
                                  currentPage==i
                                      ?20
                                      :10,

                                  height:10,

                                  decoration:
                                  BoxDecoration(

                                      color:
                                      currentPage==i
                                          ?Colors.red
                                          :Colors.grey,

                                      borderRadius:
                                      BorderRadius.circular(
                                          20
                                      )
                                  ),
                                );

                              }),
                        ),

                        SizedBox(
                          height:30,
                        ),

                        SizedBox(
                          width:
                          double.infinity,

                          height:55,

                          child:
                          ElevatedButton(

                            onPressed:(){

                              if(currentPage==2){

                                Navigator.pushReplacement(
                                    context,

                                    MaterialPageRoute(
                                        builder:
                                            (_)=>LoginPage()
                                    )
                                );

                              }

                              else{

                                controller.nextPage(

                                    duration:
                                    Duration(
                                        milliseconds:
                                        300),

                                    curve:
                                    Curves.ease
                                );

                              }

                            },

                            style:
                            ElevatedButton.styleFrom(

                                backgroundColor:
                                Color(0xffC70039),

                                shape:
                                RoundedRectangleBorder(

                                    borderRadius:
                                    BorderRadius.circular(
                                        15
                                    )
                                )
                            ),

                            child:Text(

                              currentPage==2
                                  ?"Mulai"
                                  :"Lanjut",

                              style:
                              TextStyle(

                                  color:
                                  Colors.white,

                                  fontSize:
                                  22,

                                  fontWeight:
                                  FontWeight.bold
                              ),
                            ),
                          ),
                        )

                      ],
                    ),
                  );

                },
              ),
            )

          ],
        ),
      ),
    );
  }
}