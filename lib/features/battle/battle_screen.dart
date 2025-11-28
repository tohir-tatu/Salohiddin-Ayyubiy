import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BattleScreen extends StatelessWidget {
  const BattleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Salohiddin Ayyubiy Jangları',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.red.shade700,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeroSection(),
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                children: [
                  _buildBattleCard(
                    context,
                    'Hittin Jangı (1187)',
                    'Hal qiluvchi gʻalaba',
                    'Salibchilar qoʻshinini tor-mor qildi',
                    Icons.military_tech,
                    Colors.red,
                    'assets/images/battle1.jpg',
                    '''
• Sana: 1187-yil 4-iyul
• Joy: Hittin yaqinida, Falastin
• Qoʻmondon: Salohiddin Ayyubiy
• Raqib: Guy de Lusignan
• Natija: Hal qiluvchi musulmon gʻalabasi
• Ahamiyati: Quddus yoʻli ochildi
                    ''',
                  ),
                  SizedBox(height: 16.h),
                  _buildBattleCard(
                    context,
                    'Quddus Qamali (1187)',
                    'Shahar ozod qilindi',
                    '88 yillik salibchi hukmronligi tugadi',
                    Icons.flag,
                    Colors.green,
                    'assets/images/battle3.jpg',
                    '''
• Sana: 1187-yil 20-sentyabr - 2-oktyabr
• Joy: Quddus
• Natija: Musulmon gʻalabasi
• Xususiyat: Shahar tinch yoʻl bilan taslim boʻldi
• Aholi: Barcha din vakillari himoya qilindi
                    ''',
                  ),
                  SizedBox(height: 16.h),
                  _buildBattleCard(
                    context,
                    'Arsuf Jangı (1191)',
                    'Strategik mudofaa',
                    'Richard Lionheartga qarshi',
                    Icons.shield,
                    Colors.orange,
                    'assets/images/battle4.jpg',
                    '''
• Sana: 1191-yil 7-sentyabr
• Joy: Arsuf, Falastin
• Raqib: Richard I (Arslon Yurak)
• Natija: Taktik musulmon magʻlubiyati
• Natija: Salibchilar yoʻlida toʻsiq boʻldi
                    ''',
                  ),
                  SizedBox(height: 16.h),
                  _buildBattleCard(
                    context,
                    'Montgisard Jangı (1177)',
                    'Birinchi katta jang',
                    'Yosh sultonning jasorati',
                    Icons.emoji_events,
                    Colors.purple,
                    'assets/images/battle5.jpg',
                    '''
• Sana: 1177-yil 25-noyabr
• Joy: Montgisard, Falastin
• Raqib: Baldwin IV
• Natija: Salohiddin gʻalabasi
• Ahamiyat: Birinchi yirik harbiy muvaffaqiyat
                    ''',
                  ),
                  SizedBox(height: 16.h),
                  _buildBattleCard(
                    context,
                    'Acre Qamali (1189-1191)',
                    'Uzoq muddatli qamal',
                    'Ikki yillik qarshilik',
                    Icons.fort,
                    Colors.brown,
                    'assets/images/battle6.jpg',
                    '''
• Sana: 1189-1191 yillar
• Joy: Acre, Falastin
• Davomiylik: 2 yil
• Raqib: Uchinchi salib yurishi qoʻshinlari
• Natija: Shahar qoʻldan chiqdi
• Ahamiyat: Eng uzoq qamallardan biri
                    ''',
                  ),
                ],
              ),
            ),
            SizedBox(height: 30.h),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroSection() {
    return Container(
      height: 200.h,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.red.shade700,
            Colors.red.shade900,
          ],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30.r),
          bottomRight: Radius.circular(30.r),
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: 20.w,
            top: 20.h,
            child: Icon(
              Icons.military_tech,
              size: 120.sp,
              color: Colors.white.withOpacity(0.1),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.military_tech,
                  size: 50.sp,
                  color: Colors.white,
                ),
                SizedBox(height: 10.h),
                Text(
                  'Buyuk Janglar',
                  style: TextStyle(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  'Salohiddin Ayyubiyning eng muhim janglari',
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: Colors.white.withOpacity(0.9),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBattleCard(
    BuildContext context,
    String title,
    String subtitle,
    String description,
    IconData icon,
    Color color,
    String imagePath,
    String details,
  ) {
    return Card(
      elevation: 8,
      shadowColor: color.withOpacity(0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              color.withOpacity(0.1),
              color.withOpacity(0.05),
            ],
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(15.sp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(8.w),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, color: color, size: 24.sp),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey.shade800,
                          ),
                        ),
                        Text(
                          subtitle,
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: color,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              Text(
                description,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey.shade700,
                  height: 1.4,
                ),
              ),
              SizedBox(height: 12.h),
              Container(
                height: 150.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: color.withOpacity(0.1),
                  image: DecorationImage(
                    image: AssetImage(imagePath),
                    fit: BoxFit.cover,
                    colorFilter: ColorFilter.mode(
                      Colors.black.withOpacity(0.2),
                      BlendMode.darken,
                    ),
                  ),
                ),
                child: Center(
                  child: Icon(
                    Icons.image,
                    size: 40.sp,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(height: 12.h),
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Text(
                  details,
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: Colors.grey.shade800,
                    height: 1.5,
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: () {
                    _showBattleDetails(context, title, details);
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: color,
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 8.h,
                    ),
                  ),
                  icon: Icon(Icons.info_outline, size: 18.sp),
                  label: Text(
                    'Batafsil ma\'lumot',
                    style: TextStyle(fontSize: 13.sp),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showBattleDetails(BuildContext context, String title, String details) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(details),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Yopish'),
          ),
        ],
      ),
    );
  }
}
