import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'Widget/photo_gallery.dart';
import 'Widget/text_widget.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
      title: "Assignment 6",
      home: MyHomeApp(),
    );
  }

}

class MyHomeApp extends StatelessWidget {
  const MyHomeApp({super.key});

  @override
  Widget build(BuildContext context){
    final screenWidth = MediaQuery.of(context).size.height;

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.fromLTRB(10, 30, 10, 20),
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const TextWidget(
                  text: "Discover",
                  fontName: 'comfortaa',
                  fontSize: 36,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -0.54,
                  height: 1,
                ),
                SizedBox(height: 20,),
                const TextWidget(text: "WHAT'S NEW TODAY"),
                SizedBox(height: 20,),
                Container(
                  width: double.infinity,
                  height: screenWidth * 0.43, 
                  decoration: BoxDecoration(
                    image: const DecorationImage(image: AssetImage('assets/images/top_img.png'),
                    fit: BoxFit.cover,
                  ),
                  ),
                ),
                SizedBox(height: 15,),
                Row(
                  children: [
                    CircleAvatar(
                      backgroundImage: AssetImage("assets/images/author_img.png"),
                    ),
                    SizedBox(width: 7,),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Zahidul Islam Sagor", style: GoogleFonts.roboto(fontWeight: FontWeight.w700, fontSize: 13, ),),
                        Text("@zisagor", style: GoogleFonts.roboto(fontSize: 11, fontWeight: FontWeight.w400, height: 1))
                      ],
                    )
                  ],
                ),
                SizedBox(height: 35,),
                TextWidget(text: 'BROWSE ALL',),
                SizedBox(height: 15,),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: Column(
                      children: [
                        BuildPhotoGallery(imagePath: "assets/images/img1.png", height: 250),
                        SizedBox(height: 10,),
                        BuildPhotoGallery(imagePath: "assets/images/img2.png", height: 350),
                        SizedBox(height: 10,),
                        BuildPhotoGallery(imagePath: "assets/images/img3.png", height: 250),
                        SizedBox(height: 10,),
                        BuildPhotoGallery(imagePath: "assets/images/img4.png", height: 350),
                        SizedBox(height: 10,),
                        BuildPhotoGallery(imagePath: "assets/images/img5.png", height: 350),
                      ],
                    )),
                    SizedBox(width: 10,),
                    Expanded(child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        BuildPhotoGallery(imagePath: "assets/images/img6.png", height: 350),
                        SizedBox(height: 10,),
                        BuildPhotoGallery(imagePath: "assets/images/img7.png", height: 350),
                        SizedBox(height: 10,),
                        BuildPhotoGallery(imagePath: "assets/images/img8.png", height: 250),
                        SizedBox(height: 10,),
                        BuildPhotoGallery(imagePath: "assets/images/img9.png", height: 350),
                        SizedBox(height: 10,),
                        BuildPhotoGallery(imagePath: "assets/images/img10.png", height: 250),
                      ],
                    ))
                  ],
                ),
                SizedBox(height: 20,),
                SizedBox(
                  width: double.infinity, 
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 15),
                      side: BorderSide(
                        color: Colors.black,
                        width: 2
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6)
                      )
                    ),
                    onPressed: () {},
                    child: const TextWidget(text: 'SEE MORE', letterSpacing: 0.3, height: 0,)
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

