import 'package:flutter/material.dart';

/// Màu dùng chung
const _bgDark = Color(0xFF000000);
const _cardDark = Color(0xFF111111);
const _accentYellow = Color(0xFFFACC15);
const _textBody = Color(0xFFD1D5DB);

////////////////////////////////////////////////////
/// BASE CARD – giống vision-container / terms-container
////////////////////////////////////////////////////

class _DarkCardScaffold extends StatelessWidget {
  final String title;
  final Widget child;

  const _DarkCardScaffold({
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgDark,
      appBar: AppBar(
        backgroundColor: _bgDark,
        foregroundColor: Colors.white,
        title: Text(title),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Container(
            width: MediaQuery.of(context).size.width * 0.9,
            constraints: const BoxConstraints(maxWidth: 1200),
            padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
            decoration: BoxDecoration(
              color: _cardDark,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: _accentYellow,
      ),
    );
  }
}

class _SectionText extends StatelessWidget {
  final String text;
  const _SectionText(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.justify,
      style: const TextStyle(
        fontSize: 14.5,
        height: 1.7,
        color: _textBody,
      ),
    );
  }
}

////////////////////////////////////////////////////
/// 1. TẦM NHÌN & SỨ MỆNH – theo Vision.css
////////////////////////////////////////////////////

class VisionMissionScreen extends StatelessWidget {
  const VisionMissionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _DarkCardScaffold(
      title: "Tầm nhìn & Sứ mệnh",
      child: _VisionMissionBody(),
    );
  }
}

class _VisionMissionBody extends StatelessWidget {
  const _VisionMissionBody();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // .vision-title
        const Center(
          child: Text(
            "Tầm nhìn & Sứ mệnh",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              // giống Playfair Display – nếu chưa khai báo font thì Flutter dùng default
              fontFamily: 'PlayfairDisplay',
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 24),

        // .vision-content (2 block: Vision + Mission)
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            _VisionSection(),
            SizedBox(height: 32),
            _MissionSection(),
          ],
        ),
      ],
    );
  }
}

class _VisionSection extends StatelessWidget {
  const _VisionSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        _SectionTitle("Tầm nhìn"),
        SizedBox(height: 12),
        _SectionText(
          "ViePropChain hướng tới việc trở thành lớp hạ tầng dữ liệu và xác thực "
              "cho bất động sản số, nơi mọi thông tin về thửa đất, hồ sơ pháp lý, kết quả "
              "đấu thầu đều minh bạch, có thể kiểm chứng và sẵn sàng cho AI.\n\n"
              "Chúng tôi muốn giúp các cơ quan nhà nước, nhà đầu tư, tổ chức tài chính "
              "và doanh nghiệp bất động sản có cùng một “nguồn sự thật duy nhất”, giảm "
              "thiểu sai lệch thông tin, giảm rủi ro và nâng cao niềm tin trên thị trường.",
        ),
      ],
    );
  }
}

class _MissionSection extends StatelessWidget {
  const _MissionSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        _SectionTitle("Sứ mệnh"),
        SizedBox(height: 12),
        _SectionText(
          "Sứ mệnh của ViePropChain là số hóa và chuẩn hóa toàn bộ vòng đời "
              "bất động sản – từ dữ liệu quy hoạch, hồ sơ pháp lý, định giá, cho đến "
              "đấu thầu, giao dịch và quản lý vận hành.\n",
        ),
        SizedBox(height: 8),
        _SectionText(
          "Thông qua việc kết hợp:\n"
              "• Chuẩn hóa dữ liệu bất động sản trên nhiều nguồn khác nhau.\n"
              "• Ứng dụng blockchain để xác thực và tạo vết kiểm toán cho dữ liệu quan trọng.\n"
              "• Xây dựng các module chuyên biệt cho đấu thầu đất, định giá, phân tích rủi ro,\n"
              "  và hỗ trợ ra quyết định.\n\n"
              "ViePropChain mong muốn trở thành nền tảng lõi cho thế hệ ứng dụng GovTech, "
              "PropTech và FinTech trong lĩnh vực bất động sản.",
        ),
      ],
    );
  }
}

////////////////////////////////////////////////////
/// 2. CÔNG NGHỆ – theo Technology.css
////////////////////////////////////////////////////

class TechnologyScreen extends StatelessWidget {
  const TechnologyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final techItems = [
      {
        "icon": Icons.cloud_outlined,
        "name": "Cloud & Microservices",
        "desc":
        "Kiến trúc backend .NET / Node, triển khai dạng dịch vụ nhỏ, linh hoạt mở rộng.",
      },
      {
        "icon": Icons.storage_outlined,
        "name": "Chuẩn hóa dữ liệu",
        "desc":
        "Chuẩn hóa schema dữ liệu thửa đất, hồ sơ pháp lý, lịch sử giao dịch để sẵn sàng cho AI.",
      },
      {
        "icon": Icons.link_outlined,
        "name": "Blockchain & Smart Contract",
        "desc":
        "Ghi lại các sự kiện quan trọng (đấu thầu, kết quả trúng thầu, giao dịch) lên blockchain.",
      },
      {
        "icon": Icons.analytics_outlined,
        "name": "Phân tích & AI",
        "desc":
        "Mô-đun phân tích thị trường, đánh giá rủi ro, dự đoán nhu cầu dựa trên dữ liệu lịch sử.",
      },
      {
        "icon": Icons.security_outlined,
        "name": "Bảo mật & Phân quyền",
        "desc":
        "Xác thực nhiều lớp, phân quyền theo vai trò (nhà nước, doanh nghiệp, nhà đầu tư).",
      },
      {
        "icon": Icons.api_outlined,
        "name": "API mở rộng",
        "desc":
        "Cung cấp API để tích hợp với hệ thống hiện hữu: cổng thông tin đất đai, core banking, ...",
      },
    ];

    return Scaffold(
      backgroundColor: _bgDark,
      appBar: AppBar(
        backgroundColor: _bgDark,
        foregroundColor: Colors.white,
        title: const Text("Công nghệ"),
      ),
      body: Stack(
        children: [
          // Nền kiểu tech-container + overlay
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF020617), Color(0xFF020617), Color(0xFF111827)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          Container(
            color: Colors.black.withOpacity(0.4), // tech-overlay
          ),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
              child: Column(
                children: [
                  const Text(
                    "Kiến trúc & Công nghệ Nền tảng",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'PlayfairDisplay',
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          blurRadius: 4,
                          color: Colors.black54,
                          offset: Offset(1, 2),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final isWide = constraints.maxWidth > 700;
                      final crossAxisCount = isWide ? 3 : 2;
                      return Center(
                        child: SizedBox(
                          width: 900,
                          child: GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: techItems.length,
                            gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: crossAxisCount,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                              childAspectRatio: 0.95,
                            ),
                            itemBuilder: (context, index) {
                              final item = techItems[index];
                              return _TechCard(
                                icon: item["icon"] as IconData,
                                name: item["name"] as String,
                                desc: item["desc"] as String,
                              );
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TechCard extends StatelessWidget {
  final IconData icon;
  final String name;
  final String desc;

  const _TechCard({
    required this.icon,
    required this.name,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // giống .tech-card
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0x99111111),
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 15,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 36, color: _accentYellow),
          const SizedBox(height: 14),
          Text(
            name,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: _accentYellow,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            desc,
            style: const TextStyle(
              fontSize: 13,
              height: 1.6,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////
/// 3. SẢN PHẨM & GIẢI PHÁP – theo ProductSolution.css
////////////////////////////////////////////////////

class ProductsSolutionsScreen extends StatelessWidget {
  const ProductsSolutionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final solutions = [
      {
        "name": "Nền tảng đấu thầu đất đai",
        "desc":
        "Tổ chức, công bố và ghi nhận toàn bộ phiên đấu thầu đất trên blockchain, "
            "minh bạch kết quả và lịch sử đấu giá.",
        "icon": Icons.gavel_outlined,
      },
      {
        "name": "Hồ sơ bất động sản số",
        "desc":
        "Số hóa và chuẩn hóa dữ liệu thửa đất, quy hoạch, pháp lý, định giá – tạo hồ sơ số thống nhất.",
        "icon": Icons.description_outlined,
      },
      {
        "name": "Bảng điều khiển cho cơ quan Nhà nước",
        "desc":
        "Dashboard tổng quan về các dự án đấu thầu, tiến độ, nguồn thu, tình trạng sử dụng đất.",
        "icon": Icons.apartment_outlined,
      },
      {
        "name": "Cổng thông tin nhà đầu tư",
        "desc":
        "Cho phép nhà đầu tư tra cứu thông tin, xem lịch sử đấu giá, đăng ký tham gia đấu thầu trực tuyến.",
        "icon": Icons.account_balance_wallet_outlined,
      },
      {
        "name": "API kết nối tài chính",
        "desc":
        "Kết nối dữ liệu đấu thầu đất với ngân hàng, tổ chức tín dụng để hỗ trợ cấp tín dụng, bảo lãnh.",
        "icon": Icons.sync_alt_outlined,
      },
      {
        "name": "Bộ công cụ phân tích",
        "desc":
        "Cung cấp chỉ số thị trường, so sánh lượt đấu giá, mức giá trúng thầu, xu hướng theo khu vực.",
        "icon": Icons.query_stats_outlined,
      },
    ];

    return _DarkCardScaffold(
      title: "Sản phẩm & Giải pháp",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            "Danh mục Sản phẩm & Giải pháp",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              fontFamily: 'PlayfairDisplay',
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 24),
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 800;
              final crossAxisCount = isWide ? 3 : 2;
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: solutions.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 18,
                  mainAxisSpacing: 18,
                  childAspectRatio: 0.95,
                ),
                itemBuilder: (context, index) {
                  final s = solutions[index];
                  return _SolutionCard(
                    icon: s["icon"] as IconData,
                    name: s["name"] as String,
                    desc: s["desc"] as String,
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SolutionCard extends StatelessWidget {
  final IconData icon;
  final String name;
  final String desc;

  const _SolutionCard({
    required this.icon,
    required this.name,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // solution-card
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _cardDark,
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [
          BoxShadow(
            color: Colors.black38,
            blurRadius: 12,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 32, color: Colors.white),
          const SizedBox(height: 12),
          Text(
            name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: _accentYellow,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            desc,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              height: 1.6,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////
/// 4. ĐỐI TÁC – theo Partner.css
////////////////////////////////////////////////////

class PartnersScreen extends StatelessWidget {
  const PartnersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final partners = [
      {
        "title": "Cơ quan quản lý Nhà nước",
        "desc":
        "Sở tài nguyên môi trường, phòng quản lý đất đai, đơn vị tổ chức đấu thầu và ban quản lý dự án.",
      },
      {
        "title": "Ngân hàng & Tổ chức tài chính",
        "desc":
        "Khai thác dữ liệu đấu thầu, giá trúng thầu để định giá tài sản, cho vay, bảo lãnh và quản trị rủi ro.",
      },
      {
        "title": "Nhà phát triển & Doanh nghiệp BĐS",
        "desc":
        "Cập nhật thông tin đấu thầu, phân tích khu vực tiềm năng, minh bạch hóa lịch sử dự án.",
      },
      {
        "title": "Nhà đầu tư cá nhân & tổ chức",
        "desc":
        "Truy cập thông tin đấu thầu, tham gia đấu giá công khai, giảm bất cân xứng thông tin.",
      },
      {
        "title": "Đối tác PropTech / GovTech",
        "desc":
        "Tích hợp dữ liệu, xây dựng các ứng dụng bổ trợ như bản đồ, phân tích thị trường và báo cáo.",
      },
      {
        "title": "Đơn vị tư vấn & kiểm toán",
        "desc":
        "Khai thác dữ liệu lịch sử, hồ sơ pháp lý đã được xác thực để tư vấn và kiểm toán minh bạch.",
      },
    ];

    return _DarkCardScaffold(
      title: "Đối tác",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            "Mạng lưới Đối tác ViePropChain",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              fontFamily: 'PlayfairDisplay',
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          const SizedBox(
            width: 650,
            child: Text(
              "ViePropChain được thiết kế như một hạ tầng mở, có thể mở rộng cho nhiều đối tác "
                  "trong chuỗi giá trị bất động sản và tài chính.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                height: 1.7,
                color: _textBody,
              ),
            ),
          ),
          const SizedBox(height: 28),
          LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              int crossAxisCount = 1;
              if (width > 900) {
                crossAxisCount = 3;
              } else if (width > 600) {
                crossAxisCount = 2;
              }
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: partners.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 18,
                  mainAxisSpacing: 18,
                  childAspectRatio: 0.9,
                ),
                itemBuilder: (context, index) {
                  final p = partners[index];
                  return _PartnerCard(
                    title: p["title"]!,
                    desc: p["desc"]!,
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class _PartnerCard extends StatelessWidget {
  final String title;
  final String desc;

  const _PartnerCard({
    required this.title,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // partner-card: gradient nhẹ + border + hover
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1C1C1C), Color(0xFF0D0D0D)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
        boxShadow: const [
          BoxShadow(
            color: Colors.black54,
            blurRadius: 18,
            offset: Offset(0, 10),
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // giả lập glow border bằng Container con
          Container(
            width: 38,
            height: 4,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF00D4FF), Color(0xFF7A5CFF), Color(0xFFFF00FF)],
              ),
              borderRadius: BorderRadius.all(Radius.circular(999)),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            desc,
            style: const TextStyle(
              fontSize: 13,
              height: 1.6,
              color: _textBody,
            ),
          ),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////
/// 5. ĐIỀU KHOẢN & ĐIỀU KIỆN – theo Terms.css
////////////////////////////////////////////////////

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _DarkCardScaffold(
      title: "Điều khoản & Điều kiện",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Center(
            child: Text(
              "Điều khoản & Điều kiện sử dụng",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                fontFamily: 'PlayfairDisplay',
                color: Colors.white,
                shadows: [
                  Shadow(
                    blurRadius: 3,
                    color: Colors.black45,
                    offset: Offset(1, 2),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 24),
          _TermsSection(
            title: "1. Phạm vi áp dụng",
            body:
            "Các điều khoản này áp dụng cho việc sử dụng nền tảng ViePropChain, bao gồm "
                "ứng dụng web, ứng dụng di động và các API liên quan đến dữ liệu bất động sản "
                "và hoạt động đấu thầu đất đai.",
          ),
          _TermsSection(
            title: "2. Đối tượng sử dụng",
            body:
            "Nền tảng được thiết kế cho cơ quan quản lý nhà nước, tổ chức tài chính, doanh nghiệp, "
                "nhà đầu tư và các đối tác công nghệ có nhu cầu khai thác dữ liệu bất động sản.\n\n"
                "Người dùng có trách nhiệm đảm bảo thông tin tài khoản, khóa truy cập và thiết bị truy cập được bảo mật.",
          ),
          _TermsSection(
            title: "3. Trách nhiệm về dữ liệu",
            body:
            "ViePropChain cung cấp hạ tầng kỹ thuật và các công cụ để lưu trữ, chuẩn hóa, xác thực và "
                "truy xuất dữ liệu. Trách nhiệm về tính chính xác của dữ liệu nguồn thuộc về đơn vị cung cấp.\n\n"
                "Các bản ghi được neo lên blockchain nhằm tăng tính minh bạch và khả năng kiểm chứng, "
                "nhưng không thay thế giá trị pháp lý của văn bản do cơ quan có thẩm quyền ban hành.",
          ),
          _TermsSection(
            title: "4. Quyền hạn & giới hạn sử dụng",
            body:
            "Người dùng không được phép:\n"
                "• Can thiệp trái phép vào hệ thống, cơ sở dữ liệu hoặc hợp đồng thông minh.\n"
                "• Sao chép, bán lại hoặc khai thác thương mại dữ liệu trái với thỏa thuận với chủ sở hữu dữ liệu.\n"
                "• Sử dụng nền tảng vì mục đích gian lận, che giấu thông tin hoặc rửa tiền.\n\n"
                "ViePropChain có quyền tạm ngưng hoặc chấm dứt quyền truy cập nếu phát hiện hành vi có dấu hiệu vi phạm.",
          ),
          _TermsSection(
            title: "5. Miễn trừ trách nhiệm",
            body:
            "ViePropChain không chịu trách nhiệm với các thiệt hại gián tiếp, mất lợi nhuận hoặc rủi ro phát sinh "
                "từ việc diễn giải hoặc sử dụng dữ liệu bởi bên thứ ba. Người dùng cần tham khảo ý kiến pháp lý, "
                "tài chính độc lập trước khi đưa ra quyết định.",
          ),
          _TermsSection(
            title: "6. Thay đổi điều khoản",
            body:
            "Các điều khoản có thể được cập nhật theo từng giai đoạn nhằm phù hợp với quy định pháp luật hiện hành "
                "và nhu cầu vận hành. Mọi thay đổi quan trọng sẽ được thông báo qua kênh chính thức của nền tảng.",
          ),
          SizedBox(height: 16),
          Center(
            child: Text(
              "Bằng việc tiếp tục sử dụng hệ thống, bạn đồng ý với các điều khoản trên.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: _textBody,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TermsSection extends StatelessWidget {
  final String title;
  final String body;

  const _TermsSection({
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionTitle(title),
          const SizedBox(height: 8),
          _SectionText(body),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////
/// 6. CHÍNH SÁCH BẢO MẬT – dựa trên Security.css
////////////////////////////////////////////////////

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _DarkCardScaffold(
      title: "Chính sách Bảo mật",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Center(
            child: Text(
              "Chính sách Bảo mật & An toàn dữ liệu",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                fontFamily: 'PlayfairDisplay',
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(height: 24),
          _TermsSection(
            title: "1. Thu thập và sử dụng dữ liệu",
            body:
            "ViePropChain thu thập các dữ liệu cần thiết để vận hành hệ thống đấu thầu đất đai và "
                "các dịch vụ liên quan – bao gồm thông tin tài khoản, lịch sử tương tác, dữ liệu kỹ thuật "
                "và các bản ghi bất động sản được cung cấp bởi đối tác hoặc cơ quan nhà nước.",
          ),
          _TermsSection(
            title: "2. Lưu trữ & mã hóa",
            body:
            "Dữ liệu được lưu trữ trên hạ tầng máy chủ và cơ sở dữ liệu được bảo vệ, kết hợp với việc "
                "neo một phần thông tin băm (hash) lên blockchain để đảm bảo tính toàn vẹn.\n\n"
                "Thông tin nhạy cảm được mã hóa trong quá trình truyền và lưu trữ, tuân thủ các chuẩn bảo mật "
                "hiện hành (HTTPS, TLS, v.v.).",
          ),
          _TermsSection(
            title: "3. Chia sẻ dữ liệu",
            body:
            "ViePropChain chỉ chia sẻ dữ liệu với:\n"
                "• Cơ quan có thẩm quyền theo quy định pháp luật.\n"
                "• Đối tác đã ký thỏa thuận, hợp đồng dữ liệu phù hợp.\n\n"
                "Mọi hoạt động truy xuất dữ liệu đều được ghi log để phục vụ kiểm tra, giám sát.",
          ),
          _TermsSection(
            title: "4. Quyền của người dùng",
            body:
            "Tùy theo vai trò và thỏa thuận với đơn vị quản lý dữ liệu, người dùng có thể:\n"
                "• Yêu cầu cập nhật, chỉnh sửa thông tin chưa chính xác.\n"
                "• Đề nghị hạn chế hoặc dừng chia sẻ dữ liệu cho một số mục đích nhất định (nếu phù hợp pháp luật).\n"
                "• Xem lại lịch sử truy cập, sử dụng dữ liệu liên quan đến tài khoản của mình.",
          ),
          _TermsSection(
            title: "5. An toàn tài khoản",
            body:
            "Người dùng có trách nhiệm bảo mật thông tin đăng nhập, khóa truy cập và thiết bị sử dụng hệ thống. "
                "Nếu phát hiện dấu hiệu truy cập trái phép, cần thông báo ngay cho đơn vị vận hành để xử lý.",
          ),
          _TermsSection(
            title: "6. Cập nhật chính sách bảo mật",
            body:
            "Chính sách bảo mật có thể được điều chỉnh theo yêu cầu pháp lý mới hoặc nhu cầu kỹ thuật. "
                "Phiên bản cập nhật sẽ được công bố trên nền tảng và/hoặc gửi thông báo tới các bên liên quan.",
          ),
        ],
      ),
    );
  }
}
