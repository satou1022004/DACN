import 'dart:ui';
import 'package:flutter/material.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<_AboutSlide> _slides = const [
    _AboutSlide(
      image: "assets/images/about1.jpg",
      title: "Tầm nhìn ViePropChain",
      description:
      "Xây dựng hạ tầng dữ liệu và xác thực cho bất động sản số, nơi mọi giao dịch, "
          "đấu thầu và quản trị tài sản đều minh bạch, có thể kiểm chứng và sẵn sàng cho AI.",
    ),
    _AboutSlide(
      image: "assets/images/about2.jpg",
      title: "Hạ tầng bất động sản tương lai",
      description:
      "Chuẩn hoá dữ liệu thửa đất, chuẩn hoá quy trình đấu thầu, lưu vết quyết định trên "
          "blockchain và mở đường cho token hoá quyền sử dụng đất.",
    ),
    _AboutSlide(
      image: "assets/images/about3.jpg",
      title: "Kết nối hệ sinh thái",
      description:
      "Kết nối chính phủ, ngân hàng, nhà đầu tư, nhà phát triển và đối tác PropTech trên một "
          "nguồn dữ liệu thống nhất, có quản trị.",
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: const Text("Giới thiệu"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildSliderSection(context),
            _buildBlogSection(context),
          ],
        ),
      ),
    );
  }

  ////////////////////////////////////////////////////
  /// SLIDER – vuốt trái/phải, KHÔNG còn số 1-2-3
  ////////////////////////////////////////////////////
  Widget _buildSliderSection(BuildContext context) {
    final slide = _slides[_currentIndex];

    return AspectRatio(
      aspectRatio: 9 / 16,
      child: GestureDetector(
        // bắt vuốt ngang trên toàn bộ vùng slider
        onHorizontalDragEnd: (details) {
          final velocity = details.velocity.pixelsPerSecond.dx;

          if (velocity < -100 && _currentIndex < _slides.length - 1) {
            // vuốt sang trái -> next
            _pageController.nextPage(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
            );
          } else if (velocity > 100 && _currentIndex > 0) {
            // vuốt sang phải -> previous
            _pageController.previousPage(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
            );
          }
        },
        child: Stack(
          children: [
            // NỀN PAGEVIEW (không tự nhận gesture nữa)
            Positioned.fill(
              child: PageView.builder(
                controller: _pageController,
                physics:
                const NeverScrollableScrollPhysics(), // gesture do mình xử lý
                itemCount: _slides.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  final s = _slides[index];
                  return Image.asset(
                    s.image,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(color: Colors.black),
                  );
                },
              ),
            ),

            // overlay tối
            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.55),
              ),
            ),

            // CARD TRÁI (hiện slide đang chọn)
            Positioned(
              left: 24,
              top: 80,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                  child: Container(
                    width: 240,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.35),
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          slide.title,
                          style: const TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          slide.description,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.white70,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // TEXT VIEPROPCHAIN GÓC PHẢI DƯỚI
            const Positioned(
              right: 24,
              bottom: 28,
              child: Text(
                "VIEPROPCHAIN",
                style: TextStyle(
                  color: Color(0xFFFDF5E6),
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  ////////////////////////////////////////////////////
  /// PHẦN BLOG / GIẢI THÍCH DƯỚI
  ////////////////////////////////////////////////////
  Widget _buildBlogSection(BuildContext context) {
    final blogItems = const [
      _BlogItem(
        title: "Tại sao cần hạ tầng dữ liệu mới cho BĐS?",
        content:
        "Dữ liệu bất động sản hiện nay rời rạc giữa nhiều cơ quan, nhiều hệ thống và định dạng khác nhau. "
            "Điều này làm tăng thời gian thẩm định, chi phí giao dịch và rủi ro thông tin.\n\n"
            "ViePropChain chuẩn hoá dữ liệu, gắn ngữ cảnh và đưa tất cả lên một hạ tầng chung.",
      ),
      _BlogItem(
        title: "Vai trò của blockchain trong đấu thầu đất đai",
        content:
        "Blockchain giúp lưu vết toàn bộ quy trình đấu thầu – từ công bố gói thầu, nhận hồ sơ, đặt giá, "
            "mở thầu cho tới phê duyệt – theo cách không thể chỉnh sửa âm thầm.\n\n"
            "Điều này tạo niềm tin cho nhà đầu tư, đồng thời hỗ trợ kiểm toán và giám sát.",
      ),
      _BlogItem(
        title: "AI & phân tích trên nền dữ liệu chuẩn",
        content:
        "Khi dữ liệu được chuẩn hoá và xác thực, các mô hình AI có thể được áp dụng để định giá, "
            "dự báo dòng tiền, phát hiện bất thường và hỗ trợ ra quyết định ở cấp danh mục cũng như từng thửa đất.",
      ),
    ];

    return Container(
      color: const Color(0xFFFFF9F1),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final item in blogItems) ...[
            const SizedBox(height: 20),
            Text(
              item.title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                fontFamily: "PlayfairDisplay",
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 5,
                  height: 80,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFACC15),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    item.content,
                    textAlign: TextAlign.justify,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.6,
                      color: Color(0xFF4B5563),
                    ),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _AboutSlide {
  final String image;
  final String title;
  final String description;

  const _AboutSlide({
    required this.image,
    required this.title,
    required this.description,
  });
}

class _BlogItem {
  final String title;
  final String content;

  const _BlogItem({
    required this.title,
    required this.content,
  });
}
