// ignore_for_file: prefer_typing_uninitialized_variables

import 'package:flutter/material.dart';
import 'package:flutter_application_2/main.dart';

// الودجت دي مسؤولة عن شكل كل كرت (Card) خاص بالاقتباس في الشاشة الرئيسية
class CardWidget extends StatelessWidget {
  // تعريف المتغيرات اللي بتجيلها من الشاشة الرئيسية
  final Function delete; // دالة الحذف اللي بتيجي من Quotes
  final BestQuotes item; // العنصر الحالي (الاقتباس) اللي الكرت بيعرضه

  // الكونستركتور بيستقبل الدالة والعنصر
  const CardWidget({super.key, required this.delete, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      shadowColor: Colors.black, // لون ظل الكرت
      elevation: 4, // ارتفاع الظل (قوة بروز الكرت)
      color: const Color.fromARGB(255, 57, 66, 151), // لون خلفية الكرت
      margin: EdgeInsets.all(11), // المسافة الخارجية حوالين الكرت
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15), // جعل الحواف دائرية
      ),
      child: Container(
        padding: EdgeInsets.all(11), // مسافة داخلية جوه الكرت
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.stretch, // تمديد العناصر بعرض الكرت
          children: [
            // نص الاقتباس نفسه (العنوان)
            Text(
              item.title, // النص المأخوذ من العنصر الحالي
              style: TextStyle(fontSize: 24, color: Colors.white), // تنسيق الخط
              textDirection: TextDirection.rtl, // الاتجاه من اليمين لليسار
            ),

            // صف فيه زر الحذف واسم المؤلف
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween, // تباعد بين الزر والاسم
              children: [
                // زر الحذف
                IconButton(
                  onPressed: () {
                    delete(item); // استدعاء دالة الحذف وإرسال العنصر الحالي
                  },
                  icon: Icon(
                    Icons.delete_rounded, // أيقونة سلة المهملات
                    color: Colors.white,
                    size: 30,
                  ),
                ),

                // اسم المؤلف
                Text(
                  item.author,
                  style: TextStyle(fontSize: 15, color: Colors.white),
                  textDirection: TextDirection.rtl,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
