import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:salohiddin_ayubiy/core/provider/theme_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Salohiddin Ayyubiy',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 25.sp,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: Colors.white,
        actions: [
          Consumer<ThemeProvider>(
            builder: (context, themeProvider, child) {
              return IconButton(
                icon: Icon(
                  themeProvider.isDarkMode
                      ? Icons.light_mode_outlined
                      : Icons.dark_mode_outlined,
                  color: Colors.white,
                  size: 24.sp,
                ),
                onPressed: () {
                  themeProvider.toggleTheme();
                },
              );
            },
          ),
          SizedBox(
            width: 10.w,
          )
        ],
      ),
      drawer: _buildDrawer(context),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: CircleAvatar(
                  radius: 80.r,
                  backgroundImage: AssetImage('assets/images/image2.jpg'),
                ),
              ),
              SizedBox(height: 30.h),
              Text(
                'Salohiddin Ayyubiy (1137-1193)',
                style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10.h),
              Text(
                'Salohiddin Yusuf ibn Ayyub (arabcha: صلاح الدين يوسف بن أيوب), '
                'Salohiddin Ayyubiy nomi bilan mashhur, 12-asrda yashab ijod etgan '
                'buyuk musulmon sarkarda va davlat arbobi. U Misr, Suriya, Yaman, '
                'Falastin va Hijozning birinchi sultoni bo‘lgan.',
                style: TextStyle(fontSize: 15.sp, height: 1.5),
              ),
              SizedBox(height: 20.h),
              _buildInfoItem('Tavallud sanasi', '1137-yil, Tikrit'),
              _buildInfoItem('Vafot sanasi', '1193-yil, Damashq'),
              _buildInfoItem('Dafn etilgan joy', 'Umaviylar masjidi, Damashq'),
              _buildInfoItem('Mashhur jangi', 'Hittin jangi (1187)'),
              _buildInfoItem('Qayta qoʻlga kiritgan shahar', 'Quddus (1187)'),
              SizedBox(height: 30.h),
              Text(
                'Oilasi va Kelib Chiqishi',
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10.h),
              Text(
                "Salohiddin Ayyubiy qadimgi kurd qabilasidan chiqqan. Otasi - Najmiddin Ayyub, akasi - Shamsuddavla Turonshoh. Oilasi dastlab Bag'dodda, keyin Mosulda yashagan.",
                style: TextStyle(fontSize: 15.sp, height: 1.5),
              ),
              SizedBox(height: 30.h),
              Text(
                'Harbiy Faoliyati',
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10.h),
              Text(
                'Misrni Bosib Olish (1169-1174)',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8.h),
              Text(
                '• 1169-yilda Fatimiylar xalifaligiga qarshi yurish boshladi\n'
                '• 1171-yilda Fatimiylar xalifaligini tugatdi\n'
                '• Misrda Sunniy Islomni tiklash',
                style: TextStyle(fontSize: 15.sp, height: 1.5),
              ),
              SizedBox(height: 15.h),
              Text(
                'Suriya va Falastinni Birlashtirish (1174-1187)',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8.h),
              Text(
                '• 1174-yilda Damashqni egalladi\n'
                '• 1175-yilda Halabni bosib oldi\n'
                '• 1183-yilda Mosulni o\'ziga bo\'ysundirdi',
                style: TextStyle(fontSize: 15.sp, height: 1.5),
              ),
              SizedBox(height: 15.h),
              Text(
                'Xittin Jangi (1187)',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8.h),
              Text(
                '• 1187-yil 4-iyulda Salibchilar ustidan hal qiluvchi g\'alaba\n'
                '• Qirol Gay de Lusignanni asir oldi\n'
                '• Quddus yo\'lini ochdi',
                style: TextStyle(fontSize: 15.sp, height: 1.5),
              ),
              SizedBox(height: 15.h),
              Text(
                'Quddusni Ozod Qilish (1187)',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8.h),
              Text(
                '• 1187-yil 2-oktabrda Quddusni ozod qildi\n'
                '• Shaharni tinch holda egalladi\n'
                '• Aholiga amn berdi',
                style: TextStyle(fontSize: 15.sp, height: 1.5),
              ),
              SizedBox(height: 30.h),
              Text(
                'Shaxsiy Fazilatlari',
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10.h),
              Text(
                '• Adolatli: Barcha din vakillariga adolat bilan munosabatda bo\'lgan\n'
                '• Bag\'rikeng: G\'olib bo\'lgach ham raqiblariga mehribon munosabatda bo\'lgan\n'
                '• Diyonatli: Diniy e\'tiqodi mustahkam bo\'lgan\n'
                '• Fidoyi: Islom dunyosi uchun kurashgan',
                style: TextStyle(fontSize: 15.sp, height: 1.5),
              ),
              SizedBox(height: 30.h),
              Text(
                'Ilmiy Merosi',
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10.h),
              Text(
                'Salohiddin Ayyubiy nafaqat sarkarda, balki ilm-fan homiysi ham bo\'lgan:\n'
                '• Madinalar qurdirgan\n'
                '• Madrasalar bunyod etgan\n'
                '• Olimlarni qo\'llab-quvvatlagan',
                style: TextStyle(fontSize: 15.sp, height: 1.5),
              ),
              SizedBox(height: 30.h),
              Text(
                'Vafoti va Merosi',
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10.h),
              Text(
                '1193-yil 4-mart kuni Damashqda vafot etdi. Uning vafotidan keyin:\n'
                '• Imperiya o\'g\'il bolalari o\'rtasida taqsimlandi\n'
                '• Ayyubiylar sulolasi 1250-yilgacha hukmronlik qildi\n'
                '• Islom dunyosida milliy qahramon sifatida e\'tirof etildi',
                style: TextStyle(fontSize: 15.sp, height: 1.5),
              ),
              SizedBox(height: 30.h),
              Text(
                'Tarixiy Ahamiyati',
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10.h),
              Text(
                '1. Salibchilarga qarshi kurash - Islom dunyosini birlashtirdi\n'
                '2. Madaniy rivojlanish - Ilm-fan va madaniyatni rivojlantirdi\n'
                '3. Adolat namunasi - G\'olib sifatida bag\'rikenglik ko\'rsatdi',
                style: TextStyle(fontSize: 15.sp, height: 1.5),
              ),
              SizedBox(height: 30.h),
              Text(
                'Manbalar',
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10.h),
              Text(
                '• Ibn al-Asir, "al-Komil fit-tarix"\n'
                '• Boha al-Din ibn Shaddad, "Salohiddin tarixi"\n'
                '• Imad ad-Din al-Isfahoniy, "al-Fath al-Qussiy"',
                style: TextStyle(fontSize: 15.sp, height: 1.5),
              ),
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoItem(String title, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$title: ',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18.sp),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.green.shade600,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipOval(
                  child: Image.asset(
                    'assets/images/image2.jpg',
                    width: 80.w,
                    height: 80.h,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 10.h),
                Text(
                  'Salohiddin Ayyubiy',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          _buildDrawerItem(
            context,
            Icons.account_box_outlined,
            'Ma\'lumoti',
            Colors.blue,
            '/biography',
          ),
          _buildDrawerItem(
            context,
            Icons.book,
            'Saytlar',
            Colors.orange,
            '/web',
          ),
          _buildDrawerItem(
            context,
            Icons.security_rounded,
            'Janglar haqida',
            Colors.red,
            '/battle',
          ),
          _buildDrawerItem(
            context,
            Icons.photo_library,
            'Rasmlar',
            Colors.purple,
            '/gallery',
          ),
          _buildDrawerItem(
            context,
            Icons.video_collection_outlined,
            'Multfilmlar',
            Colors.green,
            '/cartoon',
          ),
          _buildDrawerItem(
            context,
            Icons.video_collection,
            'Filmlar',
            Colors.red,
            '/video',
          ),
          _buildDrawerItem(
            context,
            Icons.menu_book,
            'Audio Kitoblar',
            Colors.blue.shade700,
            '/book',
          ),
          _buildDrawerItem(
            context,
            Icons.info,
            'Ma\'lumot',
            Colors.green,
            '/about',
          ),
          Divider(height: 20.h),
          ListTile(
            leading: Icon(Icons.settings, color: Colors.grey.shade600),
            title: Text('Sozlamalar'),
            onTap: () {},
          ),
          ListTile(
            leading: Icon(Icons.exit_to_app, color: Colors.grey.shade600),
            title: Text('Chiqish'),
            onTap: () {},
          ),
          SizedBox(
            height: 30.h,
          ),
          ListTile(
            title: Text(
              'Qarshiyev Tohir Vahobovich',
              style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildDrawerItem(
    BuildContext context,
    IconData icon,
    String title,
    Color color,
    String route,
  ) {
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(8.sp),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8.sp),
        ),
        child: Icon(icon, color: color, size: 24.sp),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: 16.sp,
        color: Colors.grey.shade400,
      ),
      onTap: () {
        Navigator.pop(context);
        context.push(route);
      },
    );
  }
}
