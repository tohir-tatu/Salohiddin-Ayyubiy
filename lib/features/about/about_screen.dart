import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Ilova Haqida',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 24.sp,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.teal.shade700,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 15.w),
        child: Column(
          spacing: 10,
          children: [
            Container(
              padding: EdgeInsets.all(20.sp),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.teal.shade700,
                    Colors.teal.shade500,
                  ],
                ),
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Column(
                children: [
                  Text(
                    'Salohiddin Ayyubiy',
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'Tarixiy Ilova',
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: Colors.white.withOpacity(0.9),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    'Buyuk sulton Salohiddin Ayyubiy hayoti, '
                    'janglari va merosi haqida to\'liq ma\'lumot',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.white.withOpacity(0.8),
                      height: 1.4,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            Card(
              elevation: 6,
              color: Colors.teal.shade500,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Padding(
                padding: EdgeInsets.all(16.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ilova Ma\'lumotlari',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    _buildInfoRow('Versiya', '0.1.0'),
                    _buildInfoRow('Yangilangan', '28.11.2025'),
                    _buildInfoRow('Dasturchi', 'Qarshiyev Tohir'),
                    _buildInfoRow('Kategoriya', 'Tarix & Ta\'lim'),
                  ],
                ),
              ),
            ),
            _buildModernActionButton(
              context,
              'Ilovani Baholang',
              'Play Store da baho qoldiring',
              Icons.star_rate_rounded,
              Colors.amber.shade600,
              () => _launchUrlWithContext(context,
                  'https://play.google.com/store/apps/details?id=com.example.salahuddin'),
            ),
            _buildModernActionButton(
              context,
              'Do\'stlarga Ulashish',
              'Ilovani yaqinlaringizga ulashing',
              Icons.share_rounded,
              Colors.green.shade600,
              () => Share.share(
                  'Salohiddin Ayyubiy ilovasini yuklab oling! Tarixni o\'rganing!\n\n'
                  'https://play.google.com/store/apps/details?id=com.example.salahuddin'),
            ),
            _buildModernActionButton(
              context,
              'Telegram Bog\'lanish',
              'Savollaringiz bo\'lsa murojaat qiling',
              Icons.telegram_rounded,
              Colors.blue.shade500,
              () => _launchTelegram(context, 'Tohir_0804'),
            ),
            _buildModernActionButton(
              context,
              'Taklif va Shikoyatlar',
              'Fikrlaringizni bildiring',
              Icons.feedback_rounded,
              Colors.purple.shade600,
              () {},
            ),
            Container(
              padding: EdgeInsets.all(16.r),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Column(
                children: [
                  Text(
                    'Salohiddin Ayyubiy - Adolat va Jasorat Timsoli',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.teal.shade700,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'Bu ilova tarixni o\'rganish va buyuk shaxslarning '
                    'merosini saqlash maqsadida yaratilgan',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.grey.shade600,
                      height: 1.4,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String title, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: Row(
        children: [
          Text(
            '$title: ',
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade700,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.grey.shade800,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernActionButton(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 4,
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
        child: ListTile(
          leading: Container(
            width: 50.w,
            height: 50.h,
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: color,
              size: 24.sp,
            ),
          ),
          title: Text(
            title,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade800,
            ),
          ),
          subtitle: Text(
            subtitle,
            style: TextStyle(
              fontSize: 12.sp,
              color: Colors.grey.shade600,
            ),
          ),
          trailing: Container(
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.arrow_forward_rounded,
              size: 16.sp,
              color: Colors.white,
            ),
          ),
          onTap: onTap,
          contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        ),
      ),
    );
  }

  Future<void> _launchUrlWithContext(BuildContext context, String url) async {
    try {
      if (await canLaunch(url)) {
        await launch(url, forceSafariVC: false);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(Icons.error_outline, size: 20.sp, color: Colors.white),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    'URL ni ochib bo\'lmadi',
                  ),
                ),
              ],
            ),
            backgroundColor: Colors.red.shade700,
            duration: Duration(seconds: 3),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.r),
            ),
          ),
        );
      }
    } catch (e) {
      print('URL launch error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.error_outline, size: 20.sp, color: Colors.white),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  'Xatolik yuz berdi: $e',
                  style: TextStyle(fontSize: 14.sp),
                  maxLines: 2,
                ),
              ),
            ],
          ),
          backgroundColor: Colors.red.shade700,
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  Future<void> _launchTelegram(BuildContext context, String username) async {
    try {
      String cleanUsername = username.replaceAll('@', '');
      String universalUrl = 'https://t.me/$cleanUsername';
      String nativeUrl = 'tg://resolve?domain=$cleanUsername';

      if (await canLaunch(nativeUrl)) {
        await launch(nativeUrl);
      } else if (await canLaunch(universalUrl)) {
        await launch(
          universalUrl,
          forceSafariVC: false,
          forceWebView: false,
        );
      } else {
        await launch(
          'https://web.telegram.org/',
          forceSafariVC: false,
          forceWebView: false,
        );
      }
    } catch (e) {
      print('Telegram launch error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Telegram ni ochib bo\'lmadi'),
          backgroundColor: Colors.red.shade700,
          duration: Duration(seconds: 3),
        ),
      );
    }
  }
}
