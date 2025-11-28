import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:webview_flutter/webview_flutter.dart';

class VideoScreen extends StatelessWidget {
  const VideoScreen({super.key});

  final List<Map<String, String>> videos = const [
    {
      'title': 'Salohiddin Ayyubiy - Buyuk Sulton',
      'author': 'Tarixiy Film',
      'description':
          'Salohiddin Ayyubiy hayoti va janglari haqida to\'liq film',
      'url': 'https://youtu.be/incj6qEDiiw?si=BaJFv-YT0ErQEuDm',
      'thumbnail': '🎬',
    },
    {
      'title': 'Hittin Jangı - Hal Qiluvchi G\'alaba',
      'author': 'Harbiy Taktika',
      'description': 'Salohiddin Ayyubiyning eng muhim jangi',
      'url': 'https://youtu.be/VEAyfxbOoAU?si=aavAJxK8JhlxzEtM',
      'thumbnail': '⚔️',
    },
    {
      'title': 'Quddusni Ozod Qilish',
      'author': 'Tarixiy Hujjatli Film',
      'description': '1187-yilda Quddusni ozod qilish jarayoni',
      'url': 'https://youtu.be/WZ-WHuV6Oyo?si=8tXMi1CDmIyRzfaT',
      'thumbnail': '🏰',
    },
    {
      'title': 'Salohiddin Ayyubiy Quddus Afsonasi',
      'author': 'Quddus Afsonasi',
      'description': 'Salohiddin Ayyubiy Quddus Afsonasi',
      'url': 'https://youtu.be/isf80UDhJf8?si=esopZXW0wxnxU43T',
      'thumbnail': '📜',
    },
  ];

  void _openVideo(BuildContext context, String url, String title) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => WebViewScreen(
          url: url,
          title: title,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Tarixiy Filmlar',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 25.sp,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.red.shade700,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
        itemCount: videos.length,
        itemBuilder: (context, index) {
          final video = videos[index];
          return Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(16.r),
                onTap: () =>
                    _openVideo(context, video['url']!, video['title']!),
                child: Padding(
                  padding: EdgeInsets.all(16.r),
                  child: Row(
                    children: [
                      Container(
                        width: 70.w,
                        height: 70.h,
                        decoration: BoxDecoration(
                          color: Colors.red.shade100,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Center(
                          child: Text(
                            video['thumbnail']!,
                            style: TextStyle(fontSize: 24.sp),
                          ),
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              video['title']!,
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 16.sp,
                                color: Colors.grey[800],
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 6.h),
                            Text(
                              video['author']!,
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: Colors.red.shade600,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 6.h),
                            Text(
                              video['description']!,
                              style: TextStyle(
                                fontSize: 13.sp,
                                color: Colors.grey[600],
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 8.h),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.w,
                                vertical: 4.h,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.red.shade50,
                                borderRadius: BorderRadius.circular(8.r),
                                border: Border.all(
                                  color: Colors.red.shade200,
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.play_arrow,
                                    size: 14.sp,
                                    color: Colors.red.shade700,
                                  ),
                                  SizedBox(width: 4.w),
                                  Text(
                                    'Ko\'rish',
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      color: Colors.red.shade700,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Icon(
                        Icons.chevron_right,
                        color: Colors.grey[400],
                        size: 24.sp,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class WebViewScreen extends StatefulWidget {
  final String url;
  final String title;

  const WebViewScreen({
    super.key,
    required this.url,
    required this.title,
  });

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  late final WebViewController controller;
  var isLoading = true;
  var progress = 0;

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            setState(() {
              this.progress = progress;
            });
          },
          onPageStarted: (String url) {
            setState(() {
              isLoading = true;
            });
          },
          onPageFinished: (String url) {
            setState(() {
              isLoading = false;
            });
          },
          onWebResourceError: (WebResourceError error) {
            setState(() {
              isLoading = false;
            });
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.title,
          style: TextStyle(fontSize: 18.sp),
        ),
        backgroundColor: Colors.red.shade700,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(Icons.refresh, size: 24.sp),
            onPressed: () => controller.reload(),
          ),
        ],
      ),
      body: Column(
        children: [
          if (isLoading && progress < 100)
            LinearProgressIndicator(
              value: progress / 100,
              backgroundColor: Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.red.shade700),
            ),
          Expanded(
            child: WebViewWidget(controller: controller),
          ),
        ],
      ),
    );
  }
}
