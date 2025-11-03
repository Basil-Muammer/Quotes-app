// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:flutter_application_2/Widgets/Card.dart';

// نقطة البداية في التطبيق
void main() {
  runApp(const MyApp());
}

// الواجهة الرئيسية للتطبيق (StatelessWidget لأنها ما بتتغير)
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // إخفاء شريط "Debug" الأحمر
      theme: ThemeData.light(useMaterial3: true), // استخدام ثيم مضيء حديث
      home: Quotes(), // أول شاشة تظهر في التطبيق
    );
  }
}

// دي شاشة عرض الاقتباسات (Quotes)
class Quotes extends StatefulWidget {
  const Quotes({super.key});

  @override
  State<Quotes> createState() => _QuotesState();
}

// كلاس بيخزن بيانات الاقتباس: العنوان والمؤلف
class BestQuotes {
  String title;
  String author;

  BestQuotes({required this.title, required this.author});
}

// الحالة (State) بتاعة شاشة الاقتباسات
class _QuotesState extends State<Quotes> {
  // الكنترولرز عشان نتحكم في النصوص اللي المستخدم بيكتبها
  final myTitle = TextEditingController();
  final myAuthor = TextEditingController();

  // دالة لإضافة اقتباس جديد للقائمة
  addnewQuotes() {
    setState(() {
      AllQuotes.add(BestQuotes(title: myTitle.text, author: myAuthor.text)); // إضافة اقتباس جديد
      myTitle.clear(); // تنظيف الحقول بعد الإضافة
      myAuthor.clear();
    });
  }

  // قائمة كل الاقتباسات
  List AllQuotes = [
    // هنا ممكن تضيف اقتباسات افتراضية لو عايزها تظهر أول ما يفتح التطبيق
    // BestQuotes(author: "Basil Muammer", title: "رايق من نوعة فاخر 🔥"),
  ];

  // دالة لحذف اقتباس معين من القائمة
  delete(BestQuotes item) {
    setState(() {
      AllQuotes.remove(item);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea( // لحماية المحتوى من مناطق مثل النوتش
      top: false,
      child: Scaffold(
        // الزر العائم لإضافة اقتباس جديد
        floatingActionButton: FloatingActionButton(
          highlightElevation: 5.0,
          onPressed: () {
            // لما المستخدم يضغط الزر، يظهر دايلوج فيه حقول الإدخال
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return Dialog(
                  child: Container(
                    padding: EdgeInsets.all(22),
                    height: 250,
                    width: double.infinity,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // حقل إدخال عنوان الاقتباس
                        TextField(
                          controller: myTitle,
                          decoration: InputDecoration(hintText: "Title"),
                        ),
                        SizedBox(height: 15),
                        // حقل إدخال اسم المؤلف
                        TextField(
                          controller: myAuthor,
                          decoration: InputDecoration(hintText: "Author"),
                        ),
                        SizedBox(height: 22),
                        // زر الإضافة داخل الديالوج
                        TextButton(
                          onPressed: () {
                            addnewQuotes(); // استدعاء دالة الإضافة
                            Navigator.pop(context); // إغلاق الديالوج بعد الإضافة
                          },
                          child: Text("ADD", style: TextStyle(fontSize: 25)),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
          backgroundColor: Colors.blueAccent, // لون الزر
          elevation: 6,
          child: const Icon(Icons.add, size: 30, color: Colors.white),
        ),

        // شريط العنوان (AppBar)
        appBar: AppBar(
          shadowColor: Colors.black,
          elevation: 6,
          centerTitle: true,
          backgroundColor: Colors.blueAccent,
          title: const Text(
            'Bast Quotes', // عنوان التطبيق
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        // جسم الصفحة
        body: SingleChildScrollView(
          // عشان لو الاقتباسات كتيرة تكون قابلة للتمرير
          child: Column(
            children: [
              // هنا بيتم تحويل كل عنصر من AllQuotes إلى ويدجت باستخدام CardWidget
              ...AllQuotes.map(
                (item) => CardWidget(item: item, delete: delete),
              ).toList(),
            ],
          ),
        ),
      ),
    );
  }
}
