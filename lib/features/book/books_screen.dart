import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:webview_flutter/webview_flutter.dart';

class BooksScreen extends StatelessWidget {
  const BooksScreen({super.key});

  final List<Map<String, String>> audioBooks = const [
    {
      'title': 'Salohiddin Ayyubiy Hayoti',
      'author': 'Tarixchi Alim',
      'description':
          'Buyuk sultonning hayoti va jasoratlari haqida audio kitob',
      'url': 'https://youtu.be/hctcV-sgmcA?si=6oeHviv14kddjTv5',
      'duration': '6:02:35',
      'category': 'Tarixiy Biografiya',
    },
    {
      'title': 'Salohiddin Ayyubiy 1-qism',
      'author': 'Harbiy Tarixchi',
      'description': 'Sulton Salohiddin',
      'url': 'https://youtu.be/Nv2LWfIexps?si=udoKu3P0lRRybXjO',
      'duration': '1:52:45',
      'category': 'Harbiy Tarix',
    },
    {
      'title': 'Salohiddin Ayyubiy 2-qism',
      'author': 'Islom Tarixchisi',
      'description': 'Quddusni ozod qilishning dramatik voqealari',
      'url': 'https://youtu.be/ljt1BrS9wmY?si=EpOb9HAlXLyW3efC',
      'duration': '1:07:39',
      'category': 'Tarixiy Drama',
    },
    {
      'title': 'Salohiddin Ayyubiy 3-qism',
      'author': 'Sulola Tarixchisi',
      'description': 'Ayyubiylar sulolasining tarixi va merosi',
      'url': 'https://youtu.be/U3HVgJs0_-g?si=jPppuAmc_xMOZ3k4',
      'duration': '1:04:48',
      'category': 'Sulola Tarixi',
    },
    {
      'title': 'Salohiddin Ayyubiy 4-qism',
      'author': 'G\'arb Tarixchisi',
      'description': 'Ikki buyuk qo\'mondonning kurashi',
      'url': 'https://youtu.be/w-F0G-M2nPU?si=2f2aYmFk6ISfYPji',
      'duration': '1:41:53',
      'category': 'Tarixiy Taqqoslash',
    },
  ];

  void _openAudioBook(BuildContext context, String url, String title) {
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
          'Audio Kitoblar',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 24.sp,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.brown.shade700,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.brown.shade700,
                  Colors.brown.shade900,
                ],
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30.r),
                bottomRight: Radius.circular(30.r),
              ),
            ),
            child: Column(
              children: [
                Icon(
                  Icons.audio_file_rounded,
                  size: 50.sp,
                  color: Colors.white,
                ),
                SizedBox(height: 10.h),
                Text(
                  'Salohiddin Ayyubiy Audio Kitoblari',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 5.h),
                Text(
                  'Tarixni tinglang - Bilimingizni oshiring',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.white.withOpacity(0.8),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
              itemCount: audioBooks.length,
              itemBuilder: (context, index) {
                final book = audioBooks[index];
                final colors = [
                  Colors.brown,
                  Colors.amber.shade700,
                  Colors.deepOrange,
                  Colors.teal,
                  Colors.indigo,
                  Colors.purple,
                ];
                final color = colors[index % colors.length];

                return Padding(
                  padding: EdgeInsets.only(bottom: 10.h),
                  child: Card(
                    elevation: 8,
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
                        onTap: () => _openAudioBook(
                            context, book['url']!, book['title']!),
                        child: Padding(
                          padding: EdgeInsets.all(15.sp),
                          child: Row(
                            children: [
                              Container(
                                width: 80.w,
                                height: 80.h,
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
                                    Icon(
                                      Icons.headphones_rounded,
                                      size: 30.sp,
                                      color: color,
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      'Audio',
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.bold,
                                        color: color,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 15.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8.w,
                                        vertical: 4.h,
                                      ),
                                      decoration: BoxDecoration(
                                        color: color.withOpacity(0.1),
                                        borderRadius:
                                            BorderRadius.circular(8.r),
                                        border: Border.all(
                                          color: color.withOpacity(0.3),
                                        ),
                                      ),
                                      child: Text(
                                        book['category']!,
                                        style: TextStyle(
                                          fontSize: 11.sp,
                                          color: color,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 5.h),
                                    Text(
                                      book['title']!,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 16.sp,
                                        color: Colors.grey[800],
                                        height: 1.3,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    SizedBox(height: 5.h),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.person_outline_rounded,
                                          size: 14.sp,
                                          color: Colors.grey.shade600,
                                        ),
                                        SizedBox(width: 4.w),
                                        Text(
                                          book['author']!,
                                          style: TextStyle(
                                            fontSize: 13.sp,
                                            color: Colors.grey.shade600,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 5.h),
                                    Text(
                                      book['description']!,
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: Colors.grey[700],
                                        height: 1.4,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Row(
                                      children: [
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.timer_outlined,
                                              size: 14.sp,
                                              color: Colors.grey.shade600,
                                            ),
                                            SizedBox(width: 4.w),
                                            Text(
                                              book['duration']!,
                                              style: TextStyle(
                                                fontSize: 12.sp,
                                                color: Colors.grey.shade600,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Spacer(),
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 16.w,
                                            vertical: 8.h,
                                          ),
                                          decoration: BoxDecoration(
                                            color: color,
                                            borderRadius:
                                                BorderRadius.circular(12.r),
                                            boxShadow: [
                                              BoxShadow(
                                                color: color.withOpacity(0.3),
                                                blurRadius: 8,
                                                offset: Offset(0, 3),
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
                                                'Tinglash',
                                                style: TextStyle(
                                                  fontSize: 12.sp,
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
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
          ),
        ],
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
        backgroundColor: Colors.brown.shade700,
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
              valueColor: AlwaysStoppedAnimation<Color>(Colors.brown.shade700),
            ),
          Expanded(
            child: WebViewWidget(controller: controller),
          ),
        ],
      ),
    );
  }
}
