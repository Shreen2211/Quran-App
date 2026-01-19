import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:quran/model/prayer_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 2;

  final List<String> tabs = ['أوقات الصلاة', 'كل الوسائط', 'جميع التصنيفات'];

  Dio dio = Dio();

  @override
  void initState() {
    super.initState();
    getPrayerTimes();
  }


  Future<void> getPrayerTimes() async {
    try {
      final response = await dio.get(
        'https://api.aladhan.com/v1/timingsByCity/12-01-2026?city=Cairo&country=Egypt&method=5',
      );
      Prayer? pray= Prayer.fromJson(response.data);
      print(pray?.data?.timings?.dhuhr);
    } catch (e) {
      print(e);
    }
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.symmetric(vertical: 50, horizontal: 25),
          child: DefaultTabController(
            length: 3,
            child: Column(
              spacing: 20,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(Icons.search),
                    Row(
                      spacing: 15,
                      children: [Text('القرآن الكريم'), Icon(Icons.menu)],
                    ),
                  ],
                ),
                Stack(
                  children: [
                    Image.asset('assets/image/Group 25.png'),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Text('الظهر'),
                          Text('11:45'),
                          Text('م'),
                          Text('الصلاه التالية : العصر '),
                          Text('2:35 مساءًا '),
                        ],
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [Text('الايات اليوميه'), Text('سورة الفاتحة ')],
                ),
                Container(
                  padding: EdgeInsets.all(15),
                  width: MediaQuery.of(context).size.width - 40,
                  height: 160,
                  decoration: BoxDecoration(
                    color: Color(0xff2C2C2C),
                    borderRadius: BorderRadius.all(Radius.circular(16)),
                  ),
                  child: Column(
                    spacing: 15,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Icon(
                          Icons.favorite,
                          color: Color(0xff828282),
                          size: 30,
                        ),
                      ),
                      Text(
                        'الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ',
                        style: TextStyle(
                          color: Color(0xffFFE9C2),
                          fontSize: 30,
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'سورة الفاتحة - الجزء الثلاثون - آية ١',
                          style: TextStyle(
                            color: Color(0xffFFE9C2),
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                //container tap bar
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: const Color(0xffEAD8C5), // اللون الفاتح
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: List.generate(tabs.length, (index) {
                      final isSelected = selectedIndex == index;

                      return Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedIndex = index;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? const Color(0xff8B5A2B) // البني
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              tabs[index],
                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.brown,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
                //body
                if (selectedIndex == 2)
                  GridView.builder(
                    padding: EdgeInsets.zero,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 16,
                    ),
                    shrinkWrap: true,
                    itemCount: 6,
                    itemBuilder: (context, index) {
                      return Container(
                        width: 110,
                        height: 124,
                        decoration: BoxDecoration(
                          color: Color(0xffF0E6D2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset('assets/image/image 17.png'),
                            Text(
                              'أسماء الله الحسني',
                              style: TextStyle(color: Color(0xff795547)),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                if (selectedIndex == 1)
                  ListView.separated(
                    physics: NeverScrollableScrollPhysics(),
                    separatorBuilder: (context, index) => SizedBox(height: 10),
                    padding: EdgeInsets.all(0),
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return Container(
                        width: MediaQuery.of(context).size.width,
                        height: 72,
                        margin: EdgeInsets.all(2),
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          textDirection: TextDirection.rtl,
                          children: [
                            Text('المقالات'),
                            Text('قم بتصفح المقالات الدينية من هنا'),
                          ],
                        ),
                      );
                    },
                    itemCount: 6,
                  ),
                //هنااااا
                if (selectedIndex == 0)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: Column(
                      spacing: 20,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // المكان
                            Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: const [
                                    Text(
                                      'المكان',
                                      style: TextStyle(
                                        fontSize: 10,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    Text(
                                      'القاهرة، مصر',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xff8B5A2B),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(width: 4),
                                Icon(
                                  Icons.location_on,
                                  color: Color(0xff8B5A2B),
                                  size: 20,
                                ),
                              ],
                            ),
                            // التاريخ
                            Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: const [
                                    Text(
                                      '12 الثلاثاء ديسمبر 2024',
                                      style: TextStyle(
                                        fontSize: 10,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    Text(
                                      'الأحد ربيع الأول 1445',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xff8B5A2B),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(width: 4),
                                Icon(
                                  Icons.calendar_today,
                                  color: Color(0xff8B5A2B),
                                  size: 20,
                                ),
                              ],
                            ),
                          ],
                        ),
                        Container(
                          width: 350,
                          height: 212,
                          decoration: BoxDecoration(color: Color(0xffF0E6D2)),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.access_alarm, size: 150),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                spacing: 30,
                                textDirection: TextDirection.rtl,
                                children: [
                                  Column(
                                    children: [
                                      Text('الوقت المتبقي'),
                                      Text('لصلاه الظهر'),
                                    ],
                                  ),
                                  Text('-04:45'),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
