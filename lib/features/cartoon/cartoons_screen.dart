import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:webview_flutter/webview_flutter.dart';

class CartoonsScreen extends StatelessWidget {
  const CartoonsScreen({super.key});

  final List<Map<String, String>> videos = const [
    {
      'title': 'Salohiddin Ayyubiy Multfilm 1-qism',
      'author': 'Bolajon Multfilm',
      'description': 'Salohiddin Ayyubiy hayotining birinchi qismi',
      'url': 'https://youtu.be/myl0ImSokaY?si=bBJwrCKE8tNbX30u',
      'emoji': '🦄',
      'duration': '15:30',
    },
    {
      'title': 'Salohiddin Ayyubiy Multfilm 2-qism',
      'author': 'Bolajon Multfilm',
      'description': 'Yoshligi va ta\'lim olish davri',
      'url': 'https://youtu.be/e96wWOouITw?si=16LmzGjzybyTqfks',
      'emoji': '🦄',
      'duration': '14:45',
    },
    {
      'title': 'Salohiddin Ayyubiy Multfilm 3-qism',
      'author': 'Bolajon Multfilm',
      'description': 'Birinchi harbiy yutuqlari',
      'url': 'https://youtu.be/o8irwIcdnpI?si=jH5RVOVo6uLzpuC6',
      'emoji': '🦄',
      'duration': '16:20',
    },
    {
      'title': 'Salohiddin Ayyubiy Multfilm 4-qism',
      'author': 'Bolajon Multfilm',
      'description': 'Misrda hokimiyat tepasiga kelishi',
      'url': 'https://youtu.be/VSrUg2mO7K4?si=wC9oSpYfR_qpLocz',
      'emoji': '🦄',
      'duration': '17:10',
    },
    {
      'title': 'Salohiddin Ayyubiy Multfilm 5-qism',
      'author': 'Bolajon Multfilm',
      'description': 'Hittin jangiga tayyorgarlik',
      'url': 'https://youtu.be/-pa5Ga5wBMI?si=MUKEMqEEFG3j8xZ2',
      'emoji': '🦄',
      'duration': '15:55',
    },
    {
      'title': 'Salohiddin Ayyubiy Multfilm 6-qism',
      'author': 'Bolajon Multfilm',
      'description': 'Hittin jangi - hal qiluvchi g\'alaba',
      'url': 'https://youtu.be/-pa5Ga5wBMI?si=fn3jCBlgI_aCtbdM',
      'emoji': '🦄',
      'duration': '18:30',
    },
    {
      'title': 'Salohiddin Ayyubiy Multfilm 7-qism',
      'author': 'Bolajon Multfilm',
      'description': 'Quddus yo\'lida',
      'url': 'https://youtu.be/16a-APXC6cY?si=o7xREEgviqJtGraX',
      'emoji': '🦄',
      'duration': '16:45',
    },
    {
      'title': 'Salohiddin Ayyubiy Multfilm 8-qism',
      'author': 'Bolajon Multfilm',
      'description': 'Quddusni ozod qilish',
      'url': 'https://youtu.be/Trxs-KYdeTc?si=a6WTSY-FfvhUKWFv',
      'emoji': '🦄',
      'duration': '17:25',
    },
    {
      'title': 'Salohiddin Ayyubiy Multfilm 9-qism',
      'author': 'Bolajon Multfilm',
      'description': 'Richard Lionheart bilan kurash',
      'url': 'https://youtu.be/PuaaFoJDWfI?si=8vH5Sihl1l10NLR2',
      'emoji': '🦄',
      'duration': '19:10',
    },
    {
      'title': 'Salohiddin Ayyubiy Multfilm 10-qism',
      'author': 'Bolajon Multfilm',
      'description': 'Merosi va tarixiy ahamiyati',
      'url': 'https://youtu.be/PuaaFoJDWfI?si=8vH5Sihl1l10NLR2',
      'emoji': '🦄',
      'duration': '20:15',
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
          'Multfilmlar',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 22.sp,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.purple.shade700,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        itemCount: videos.length,
        itemBuilder: (context, index) {
          final video = videos[index];
          final colors = [
            Colors.purple,
            Colors.blue,
            Colors.green,
            Colors.orange,
            Colors.red,
            Colors.pink,
            Colors.teal,
            Colors.indigo,
            Colors.amber,
            Colors.cyan,
          ];
          final color = colors[index % colors.length];

          return Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: Card(
              elevation: 6,
              shadowColor: color.withOpacity(0.3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      color.withOpacity(0.1),
                      color.withOpacity(0.05),
                      Colors.white,
                    ],
                  ),
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(20.r),
                  onTap: () =>
                      _openVideo(context, video['url']!, video['title']!),
                  child: Padding(
                    padding: EdgeInsets.all(16.r),
                    child: Row(
                      children: [
                        // Number and emoji
                        Container(
                          width: 70.w,
                          height: 70.h,
                          decoration: BoxDecoration(
                            color: color.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(16.r),
                            border: Border.all(
                              color: color.withOpacity(0.3),
                              width: 2,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                video['emoji']!,
                                style: TextStyle(fontSize: 20.sp),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                '${index + 1}',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.bold,
                                  color: color,
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(width: 16.w),

                        // Content
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Title
                              Text(
                                video['title']!,
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16.sp,
                                  color: Colors.grey[800],
                                  height: 1.3,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),

                              SizedBox(height: 6.h),

                              // Author and duration
                              Row(
                                children: [
                                  Icon(
                                    Icons.person,
                                    size: 14.sp,
                                    color: Colors.grey.shade600,
                                  ),
                                  SizedBox(width: 4.w),
                                  Text(
                                    video['author']!,
                                    style: TextStyle(
                                      fontSize: 13.sp,
                                      color: Colors.grey.shade600,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(width: 12.w),
                                  Icon(
                                    Icons.timer,
                                    size: 14.sp,
                                    color: Colors.grey.shade600,
                                  ),
                                  SizedBox(width: 4.w),
                                  Text(
                                    video['duration']!,
                                    style: TextStyle(
                                      fontSize: 13.sp,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: 8.h),

                              // Description
                              Text(
                                video['description']!,
                                style: TextStyle(
                                  fontSize: 13.sp,
                                  color: Colors.grey[700],
                                  height: 1.4,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),

                              SizedBox(height: 10.h),

                              // Play button
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16.w,
                                  vertical: 6.h,
                                ),
                                decoration: BoxDecoration(
                                  color: color,
                                  borderRadius: BorderRadius.circular(12.r),
                                  boxShadow: [
                                    BoxShadow(
                                      color: color.withOpacity(0.3),
                                      blurRadius: 8,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.play_arrow_rounded,
                                      size: 16.sp,
                                      color: Colors.white,
                                    ),
                                    SizedBox(width: 6.w),
                                    Text(
                                      'Ko\'rish',
                                      style: TextStyle(
                                        fontSize: 13.sp,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(width: 8.w),

                        // Chevron icon
                        Icon(
                          Icons.chevron_right_rounded,
                          color: color.withOpacity(0.7),
                          size: 24.sp,
                        ),
                      ],
                    ),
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
      ..setBackgroundColor(const Color(0x00000000))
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
        backgroundColor: Colors.purple.shade700,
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
              valueColor: AlwaysStoppedAnimation<Color>(Colors.purple.shade700),
            ),
          Expanded(
            child: WebViewWidget(controller: controller),
          ),
        ],
      ),
    );
  }
}
