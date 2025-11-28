import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BiographyScreen extends StatelessWidget {
  const BiographyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Salohiddin Ayyubiy Tarixi',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 24.sp),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(15.sp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 80.r,
                backgroundImage: AssetImage('assets/images/image2.jpg'),
              ),
            ),
            SizedBox(
              height: 30.h,
            ),
            Text(
              'Salohiddin Ayyubiy (1137-1193)',
              style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold),
            ),
            Text(
              'Salohiddin Yusuf ibn Ayyub (arabcha: صلاح الدين يوسف بن أيوب), '
              'Salohiddin Ayyubiy nomi bilan mashhur, 12-asrda yashab ijod etgan '
              'buyuk musulmon sarkarda va davlat arbobi. U Misr, Suriya, Yaman, '
              'Falastin va Hijozning birinchi sultoni bo‘lgan.',
              style: TextStyle(fontSize: 15.sp, height: 1.5.h),
            ),
            SizedBox(
              height: 20.h,
            ),
            _buildInfoItem('Tavallud sanasi', '1137-yil, Tikrit'),
            _buildInfoItem('Vafot sanasi', '1193-yil, Damashq'),
            _buildInfoItem('Dafn etilgan joy', 'Umaviylar masjidi, Damashq'),
            _buildInfoItem('Mashhur jangi', 'Hittin jangi (1187)'),
            _buildInfoItem('Qayta qoʻlga kiritgan shahar', 'Quddus (1187)'),
          ],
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
}
