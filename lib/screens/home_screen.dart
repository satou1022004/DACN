import 'package:flutter/material.dart';
import 'about_screen.dart';
import 'info_screens.dart';
import 'dart:ui';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            const _HeaderSection(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: const [
                    _HeroSection(),
                    _FoundationsSection(),
                    _PlatformLayersSection(),
                    _StakeholdersSection(),
                    _StatsSection(),
                    _CtaSection(),
                    _FooterSection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////
/// HEADER – có login logic, menu kéo ngang, chỉ 1 control bên phải
////////////////////////////////////////////////////

class _HeaderSection extends StatelessWidget {
  /// Sau này bạn có thể truyền true sau khi đăng nhập xong
  final bool isLoggedIn;

  const _HeaderSection({this.isLoggedIn = false});

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.78),
            border: const Border(
              bottom: BorderSide(color: Colors.white10),
            ),
          ),
          child: Row(
            children: [
              // LOGO + TÊN
              Row(
                children: const [
                  Icon(Icons.hexagon, color: Colors.cyanAccent, size: 26),
                  SizedBox(width: 8),
                  Text(
                    "",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(width: 16),

              // MENU KÉO NGANG GIỐNG CŨ
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      const _MenuItem("Trang chủ", isActive: true),
                      const SizedBox(width: 24),
                      const _MenuItem("Bất động sản"),
                      const SizedBox(width: 24),
                      const _MenuItem("Thị trường"),
                      const SizedBox(width: 24),
                      const _MenuItem("Phân tích"),
                      const SizedBox(width: 24),
                      _MenuItem(
                        "Giới thiệu",
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const AboutScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // 🔥 CHỈ HIỂN THỊ 1 TRONG 2:
              //  - CHƯA LOGIN  -> nút Đăng nhập / Bắt đầu giao dịch
              //  - ĐÃ LOGIN    -> icon user
              isLoggedIn ? const _UserAvatarButton() : const _LoginButton(),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final String text;
  final bool isActive;
  final VoidCallback? onTap;

  const _MenuItem(
      this.text, {
        this.onTap,
        this.isActive = false,
      });

  @override
  Widget build(BuildContext context) {
    final color = isActive ? Colors.white : Colors.white70;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 6),
        decoration: isActive
            ? const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: Colors.blueAccent, width: 2),
          ),
        )
            : null,
        child: Text(
          text,
          style: TextStyle(
            color: color,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

/// 🔹 NÚT TRẠNG THÁI CHƯA ĐĂNG NHẬP
///  - Bạn muốn nó là "Đăng nhập" hay "Bắt đầu giao dịch" chỉ cần đổi text.
class _LoginButton extends StatelessWidget {
  const _LoginButton();

  @override
  Widget build(BuildContext context) {
    const String buttonText = "Bắt đầu giao dịch"; // đổi thành "Đăng nhập" nếu thích

    return Container(
      height: 36,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        gradient: const LinearGradient(
          colors: [Color(0xFF2563EB), Color(0xFF3B82F6)],
        ),
        boxShadow: const [
          BoxShadow(
            color: Colors.black45,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(999),
          onTap: () {
            // TODO: mở màn đăng nhập hoặc flow giao dịch
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: const [
                Icon(Icons.rocket_launch_outlined, size: 18, color: Colors.white),
                SizedBox(width: 6),
                Text(
                  buttonText,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// 🔹 ICON USER – TRẠNG THÁI ĐÃ ĐĂNG NHẬP
class _UserAvatarButton extends StatelessWidget {
  const _UserAvatarButton();

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // TODO: mở menu tài khoản / profile
      },
      borderRadius: BorderRadius.circular(999),
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white10,
          border: Border.all(color: Colors.white24, width: 1),
        ),
        child: const Icon(
          Icons.person,
          size: 20,
          color: Colors.white,
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////
/// HERO – theo translations.hero (VI)
////////////////////////////////////////////////////

class _HeroSection extends StatelessWidget {
  const _HeroSection();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 460,
      width: double.infinity,
      child: Stack(
        children: [
          // GIF nền
          Positioned.fill(
            child: Image.asset(
              "assets/images/hong_kong_night.gif",
              fit: BoxFit.cover,
            ),
          ),
          Container(
            color: Colors.black.withOpacity(0.55),
          ),
          Positioned(
            left: 30,
            right: 16,
            bottom: 40,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Xây dựng Hạ tầng",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                  ),
                ),
                const Text(
                  "Bất động sản",
                  style: TextStyle(
                    color: Colors.blueAccent,
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 16),
                const SizedBox(
                  width: 380,
                  child: Text(
                    "ViePropChain thống nhất dữ liệu bất động sản, khả năng AI và xác thực blockchain "
                        "thành một nền tảng tương tác, giúp các tổ chức, ngân hàng, quản lý tài sản, nhà "
                        "phát triển và proptech xây dựng thế hệ giải pháp bất động sản tiếp theo.",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      height: 1.6,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        // TODO: tới marketplace
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 10,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      child: const Text("Bắt đầu khám phá"),
                    ),
                    const SizedBox(width: 12),
                    OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.white38),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 10,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      child: const Text(
                        "Xem marketplace",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 16,
                  runSpacing: 8,
                  children: const [
                    _HeroBullet("Dữ liệu BĐS chuẩn hoá"),
                    _HeroBullet("Chuẩn bị cho AI & phân tích"),
                    _HeroBullet("Xác thực blockchain minh bạch"),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroBullet extends StatelessWidget {
  final String text;
  const _HeroBullet(this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 6,
          height: 6,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.lightBlueAccent,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}

////////////////////////////////////////////////////
/// FOUNDATIONS – theo translations.foundations
////////////////////////////////////////////////////

class _FoundationsSection extends StatelessWidget {
  const _FoundationsSection();

  @override
  Widget build(BuildContext context) {
    final items = [
      {
        'title': "Nền tảng dữ liệu thống nhất",
        'desc':
        "Bộ dữ liệu toàn cầu có cấu trúc chuyển đổi các bản ghi phân mảnh "
            "thành trí tuệ sẵn sàng AI, cấp độ quyết định.",
      },
      {
        'title': "Tin cậy theo thiết kế",
        'desc':
        "Xác minh chống giả mạo và khả năng kiểm toán, được bảo mật bởi blockchain.",
      },
      {
        'title': "Giải pháp hành động",
        'desc':
        "Báo cáo thời gian thực, phân tích và công cụ vận hành được xây dựng "
            "trực tiếp trên các lớp cốt lõi.",
      },
      {
        'title': "Hệ sinh thái cộng tác",
        'desc':
        "Hợp tác và đầu tư với các bên liên quan trong chuỗi giá trị để "
            "thúc đẩy đổi mới và mở rộng quy mô.",
      },
    ];

    return Container(
      color: const Color(0xFF000000),
      padding: const EdgeInsets.fromLTRB(20, 40, 20, 40),
      child: Column(
        children: [
          const Text(
            "Nền tảng thúc đẩy\nhệ sinh thái của chúng tôi",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 12),
          const SizedBox(
            width: 320,
            child: Text(
              "Bốn trụ cột dữ liệu & hạ tầng giúp ViePropChain trở thành nền "
                  "tảng cho các giải pháp bất động sản thế hệ mới.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white60,
                fontSize: 13,
                height: 1.6,
              ),
            ),
          ),
          const SizedBox(height: 28),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1,
              childAspectRatio: 2.6,
              mainAxisSpacing: 18,
            ),
            itemBuilder: (context, index) {
              final e = items[index];
              return Container(
                padding: const EdgeInsets.only(left: 16),
                decoration: const BoxDecoration(
                  border: Border(
                    left: BorderSide(color: Colors.blueAccent, width: 2),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      e['title'] as String,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      e['desc'] as String,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12.5,
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////
/// PLATFORM LAYERS – theo translations.platformLayers
////////////////////////////////////////////////////

class _PlatformLayersSection extends StatelessWidget {
  const _PlatformLayersSection();

  @override
  Widget build(BuildContext context) {
    final layers = [
      {
        'badge': "Lớp 1",
        'title': "Propchain Cloud",
        'subtitle': "Thu thập & Chuẩn hóa",
        'features': [
          {
            'name': "Chuẩn hóa Dữ liệu",
            'desc':
            "Chuẩn hóa và sắp xếp các bộ dữ liệu phân mảnh trên các thị trường, "
                "loại tài sản và định dạng. Tạo sự sẵn sàng và cấu trúc cho AI.",
          },
          {
            'name': "Làm giàu Dữ liệu",
            'desc':
            "Kết hợp dữ liệu giao dịch, vận hành, không gian địa lý, vĩ mô "
                "và dữ liệu bên thứ ba để nâng cao chất lượng thông tin.",
          },
          {
            'name': "Chia sẻ Dữ liệu An toàn",
            'desc':
            "Truy cập dựa trên vai trò, phòng sạch dữ liệu và khung thương mại "
                "để trao đổi dữ liệu giữa các bên liên quan.",
          },
          {
            'name': "APIs & Quản trị",
            'desc':
            "Truy cập cấp doanh nghiệp, quản lý phiên bản, quyền, nguồn gốc dữ liệu "
                "và tuân thủ chính sách.",
          },
        ],
      },
      {
        'badge': "Lớp 2",
        'title': "Xác thực Blockchain",
        'subtitle': "",
        'features': [
          {
            'name': "Nguồn gốc & Toàn vẹn",
            'desc':
            "Neo mã hóa các bản ghi quan trọng và các đầu vào dữ liệu then chốt.",
          },
          {
            'name': "Hợp đồng Tuân thủ",
            'desc':
            "Mẫu hợp đồng thông minh cho dấu vết kiểm toán, quyền và kiểm soát quy trình.",
          },
          {
            'name': "Khả năng Tương tác",
            'desc':
            "Được thiết kế để tích hợp với hệ thống tổ chức và các blockchain bên ngoài khi thích hợp.",
          },
          {
            'name': "Sẵn sàng Token hóa",
            'desc':
            "Được xây dựng để tích hợp với các giải pháp token hóa hiện đại thông qua cầu dữ liệu on-chain.",
          },
        ],
      },
      {
        'badge': "Lớp 3",
        'title': "Giải pháp Chuyên biệt",
        'subtitle': "",
        'features': [
          {
            'name': "Sản phẩm Dữ liệu",
            'desc':
            "AVM, thông tin thị trường, phân tích danh mục đầu tư và các sản phẩm dữ liệu khác.",
          },
          {
            'name': "Công cụ Vận hành & AI",
            'desc':
            "Bảo lãnh, báo cáo, tối ưu hoá quản lý, tự động hóa quy trình và giám sát tuân thủ.",
          },
          {
            'name': "Mô-đun Chuyên biệt",
            'desc':
            "Điểm số rủi ro, tuân thủ ESG, mô-đun ngành dọc như dịch vụ cho vay và phát triển dự án.",
          },
          {
            'name': "APIs & Bộ dữ liệu",
            'desc':
            "Làm giàu dữ liệu, bộ dữ liệu tuỳ chỉnh, cầu nối dữ liệu on-chain cho các giải pháp token hóa.",
          },
        ],
      },
    ];

    return Container(
      color: const Color(0xFF050816),
      padding: const EdgeInsets.fromLTRB(20, 40, 20, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: Text(
              "Kiến trúc Nền tảng",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Column(
            children: layers.map((layer) {
              final features = layer['features'] as List<Map<String, String>>;
              return Container(
                margin: const EdgeInsets.only(bottom: 20),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFF0B1120),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blueAccent,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        layer['badge'] as String,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      layer['title'] as String,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if ((layer['subtitle'] as String).isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        layer['subtitle'] as String,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                    ],
                    const SizedBox(height: 14),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: features.length,
                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 1,
                        childAspectRatio: 3,
                        mainAxisSpacing: 10,
                      ),
                      itemBuilder: (context, index) {
                        final f = features[index];
                        return Container(
                          padding: const EdgeInsets.only(top: 10),
                          decoration: const BoxDecoration(
                            border: Border(
                              top: BorderSide(color: Colors.white12),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                f['name']!,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                f['desc']!,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////
/// STAKEHOLDERS – theo translations.stakeholders
////////////////////////////////////////////////////

class _StakeholdersSection extends StatelessWidget {
  const _StakeholdersSection();

  @override
  Widget build(BuildContext context) {
    final items = [
      {
        'title': "Nhà đầu tư & Quản lý Tổ chức",
        'desc':
        "Phân tích danh mục, lớp phủ rủi ro/ESG, thông tin thị trường, báo cáo tiêu chuẩn và tự động.",
      },
      {
        'title': "Nhà phát triển & Quản lý BĐS",
        'desc':
        "Bảng điều khiển vận hành, KPI hiệu suất, bảo trì dự đoán và tối ưu/ tự động hóa công suất.",
      },
      {
        'title': "Ngân hàng & Cho vay",
        'desc':
        "Tăng tốc thẩm định, độ tin cậy định giá, minh bạch tài sản thế chấp và khung quản trị rủi ro.",
      },
      {
        'title': "Đối tác PropTech",
        'desc':
        "API, enrichment và xác minh blockchain để nâng cao độ chính xác và uy tín sản phẩm.",
      },
      {
        'title': "Chính phủ & Thành phố",
        'desc':
        "Báo cáo ESG được xác minh, thông tin quy hoạch, giám sát phân vùng & tuân thủ, đánh giá thuế, chính sách nhà ở.",
      },
    ];

    return Container(
      color: const Color(0xFF000000),
      padding: const EdgeInsets.fromLTRB(20, 40, 20, 40),
      child: Column(
        children: [
          const Text(
            "Xây dựng cho Mọi Bên liên quan",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          const SizedBox(
            width: 360,
            child: Text(
              "Từ nhà đầu tư đến cơ quan chính phủ, ViePropChain hỗ trợ quyết định thông minh hơn, "
                  "giao dịch nhanh hơn, chi phí thấp hơn và dữ liệu đáng tin cậy hơn.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white60,
                fontSize: 13,
                height: 1.6,
              ),
            ),
          ),
          const SizedBox(height: 24),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1,
              childAspectRatio: 2.2,
              mainAxisSpacing: 14,
            ),
            itemBuilder: (context, index) {
              final e = items[index];
              return Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF0B1120),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.white10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      e['title']!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      e['desc']!,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////
/// STATS – theo translations.stats
////////////////////////////////////////////////////

class _StatsSection extends StatelessWidget {
  const _StatsSection();

  @override
  Widget build(BuildContext context) {
    final stats = [
      {'value': "120M+", 'label': "Hồ sơ BĐS"},
      {'value': "18+", 'label': "Thị trường Toàn cầu"},
      {'value': "<200ms", 'label': "Tốc độ Truy vấn"},
      {'value': "99.9%", 'label': "Thời gian Hoạt động"},
    ];

    return Container(
      color: const Color(0xFF050816),
      padding: const EdgeInsets.fromLTRB(20, 36, 20, 36),
      child: Column(
        children: [
          const Text(
            "Tác động Toàn cầu",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 20),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: stats.length,
            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1.6,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
            ),
            itemBuilder: (context, index) {
              final e = stats[index];
              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF0B1120),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.white10),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      e['value']!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      e['label']!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////
/// CTA – theo translations.cta
////////////////////////////////////////////////////

class _CtaSection extends StatelessWidget {
  const _CtaSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      padding: const EdgeInsets.fromLTRB(20, 40, 20, 40),
      child: Column(
        children: [
          const SizedBox(
            width: 360,
            child: Text(
              "Sẵn sàng chuyển đổi hạ tầng dữ liệu bất động sản của bạn?",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 19,
                fontWeight: FontWeight.w700,
                height: 1.4,
              ),
            ),
          ),
          const SizedBox(height: 22),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 10,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                child: const Text("Bắt đầu"),
              ),
              const SizedBox(width: 12),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.white38),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 10,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                child: const Text(
                  "Liên hệ",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////
/// FOOTER – Propchain Style (giống 95% web)
////////////////////////////////////////////////////

class _FooterSection extends StatelessWidget {
  const _FooterSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF000000), Color(0xFF0A0A0A)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        border: Border(
          top: BorderSide(color: Color(0x0DFFFFFF), width: 1),
        ),
      ),
      padding: const EdgeInsets.only(top: 60, left: 20, right: 20, bottom: 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ///////////////////////////////////////////////////
          /// 1 — GRID 4 CỘT + BRAND (stack theo mobile)
          ///////////////////////////////////////////////////
          LayoutBuilder(
            builder: (context, constraints) {
              bool isMobile = constraints.maxWidth < 640;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (isMobile)
                    _FooterBrand()
                  else
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Expanded(flex: 15, child: _FooterBrand()),
                        SizedBox(width: 30),
                        Expanded(flex: 10, child: _FooterColumnEcosystem()),
                        Expanded(flex: 10, child: _FooterColumnQuickLinks()),
                        Expanded(flex: 10, child: _FooterColumnLegal()),
                        Expanded(flex: 12, child: _FooterNewsletter()),
                      ],
                    ),

                  if (isMobile) ...[
                    const SizedBox(height: 40),
                    const _FooterColumnEcosystem(),
                    const SizedBox(height: 40),
                    const _FooterColumnQuickLinks(),
                    const SizedBox(height: 40),
                    const _FooterColumnLegal(),
                    const SizedBox(height: 40),
                    const _FooterNewsletter(),
                  ],
                ],
              );
            },
          ),

          const SizedBox(height: 40),
          const Divider(color: Color(0x14FFFFFF)),
          const SizedBox(height: 20),

          ///////////////////////////////////////////////////
          /// 2 — FOOTER BOTTOM
          ///////////////////////////////////////////////////
          LayoutBuilder(
            builder: (context, constraints) {
              bool isMobile = constraints.maxWidth < 640;

              return Column(
                children: [
                  if (!isMobile)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        _FooterBottomLogo(),
                        _FooterCopyright(),
                      ],
                    )
                  else
                    Column(
                      children: const [
                        _FooterBottomLogo(),
                        SizedBox(height: 12),
                        _FooterCopyright(),
                      ],
                    )
                ],
              );
            },
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////
///  FOOTER BRAND SECTION
////////////////////////////////////////////////////

class _FooterBrand extends StatelessWidget {
  const _FooterBrand();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: const TextSpan(
            children: [
              TextSpan(
                text: "ViePropChain - ",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.w400,
                ),
              ),
              TextSpan(
                text: "Tương lai ",
                style: TextStyle(
                  color: Color(0xFFF59E0B),
                  fontSize: 26,
                  fontWeight: FontWeight.w600,
                ),
              ),
              TextSpan(
                text: "Bất động sản.",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),

        /// Social Icons
        Row(
          children: const [
            _FooterSocialButton(Icons.close),
            SizedBox(width: 16),
            _FooterSocialButton(Icons.camera_alt_outlined),
            SizedBox(width: 16),
            _FooterSocialButton(Icons.send_outlined),
            SizedBox(width: 16),
            _FooterSocialButton(Icons.link),
          ],
        ),
      ],
    );
  }
}

class _FooterSocialButton extends StatelessWidget {
  final IconData icon;
  const _FooterSocialButton(this.icon);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: Colors.white24, width: 1),
      ),
      child: Icon(icon, color: Colors.white70, size: 20),
    );
  }
}
class _FooterLink extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;

  const _FooterLink(this.text, {this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: onTap,
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white60,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////
///  FOOTER 3 COLUMN LINK SECTIONS
////////////////////////////////////////////////////

class _FooterColumnEcosystem extends StatelessWidget {
  const _FooterColumnEcosystem();

  @override
  Widget build(BuildContext context) {
    return const _FooterColumn(
      title: "HỆ SINH THÁI",
      links: [
        "Prop.com ↗",
        "Documentation ↗",
      ],
    );
  }
}

class _FooterColumnQuickLinks extends StatelessWidget {
  const _FooterColumnQuickLinks();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "LIÊN KẾT NHANH",
          style: TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 14),
        _FooterLink(
          "Về ViePropChain",
          onTap: () {
            // sau này nếu muốn có màn riêng thì push ở đây
          },
        ),
        _FooterLink(
          "Tầm nhìn & Sứ mệnh",
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const VisionMissionScreen(),
              ),
            );
          },
        ),
        _FooterLink(
          "Công nghệ",
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const TechnologyScreen(),
              ),
            );
          },
        ),
        _FooterLink(
          "Sản phẩm & Giải pháp",
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const ProductsSolutionsScreen(),
              ),
            );
          },
        ),
        _FooterLink(
          "Đối tác",
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const PartnersScreen(),
              ),
            );
          },
        ),
      ],
    );
  }
}


class _FooterColumnLegal extends StatelessWidget {
  const _FooterColumnLegal();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "PHÁP LÝ",
          style: TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 14),
        _FooterLink(
          "Điều khoản & Điều kiện",
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const TermsScreen(),
              ),
            );
          },
        ),
        _FooterLink(
          "Chính sách Bảo mật",
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const PrivacyScreen(),
              ),
            );
          },
        ),
      ],
    );
  }
}


class _FooterColumn extends StatelessWidget {
  final String title;
  final List<String> links;

  const _FooterColumn({required this.title, required this.links});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 14),
        ...links.map(
              (e) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              e,
              style: const TextStyle(
                color: Colors.white60,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

////////////////////////////////////////////////////
///  NEWSLETTER
////////////////////////////////////////////////////

class _FooterNewsletter extends StatelessWidget {
  const _FooterNewsletter();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "ĐĂNG KÝ NHẬN TIN",
          style: TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: "Email",
            hintStyle: const TextStyle(color: Colors.white38),
            filled: true,
            fillColor: const Color(0x10FFFFFF),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.white24),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.white12),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          height: 44,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF3B82F6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text("Đăng ký →"),
          ),
        ),
      ],
    );
  }
}

////////////////////////////////////////////////////
/// BOTTOM LOGO + COPYRIGHT
////////////////////////////////////////////////////

class _FooterBottomLogo extends StatelessWidget {
  const _FooterBottomLogo();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Icon(Icons.hexagon, color: Colors.cyanAccent, size: 30),
      ],
    );
  }
}

class _FooterCopyright extends StatelessWidget {
  const _FooterCopyright();

  @override
  Widget build(BuildContext context) {
    return const Text(
      "© ViePropChain. Bảo lưu mọi quyền",
      style: TextStyle(
        color: Colors.white38,
        fontSize: 13,
      ),
    );
  }
}
