import 'package:flutter/material.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     backgroundColor: Color(0xffF3E8D5),
      body: Container(
        width: MediaQuery.of(context).size.width,
        margin: EdgeInsets.symmetric(horizontal: 24, vertical: 150),
        child: Column(
          spacing: 20,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset('assets/image/image 14.png'),
            Image.asset('assets/image/image 13.png'),
            Align(
              alignment: Alignment.centerRight,
              child: Text('تطبيق العبادات',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                'تعلم الدين الاسلامي عن طريق تصنيفات وملفات وشروحات ومحاضرات ٫٫الخ , يوفر أوقات الصلاة وخطب والقرآن الكريم كامل مع توفير تفسير وقراءة بالصوت ٫٫ اكتشف المزيد بنفسك',
                textAlign: TextAlign.right,
                textDirection: TextDirection.rtl,
              ),
            ),
            InkWell(
              onTap:(){
                Navigator.pushNamed(context, '/home');
              } ,
              child: Container(
                height: 42,
                width: MediaQuery.of(context).size.width - 40,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black, width: 2),
                  borderRadius: BorderRadius.all(Radius.circular(5)),
                ),
                child: Center(child: Text('أبدأ الآن')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
