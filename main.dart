import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        fontFamily: 'Roboto',
      ),
      home: const ProfilePage(),
    );
  }
}

// ─── Colour palette ───────────────────────────────────────────────────────────
const Color kBg = Color(0xFFF4F5F7);
const Color kTitleColor = Color(0xFF0D1B2A);
const Color kSubColor = Color(0xFF6B7280);
const Color kCardBg = Colors.white;
const Color kBorderColor = Color(0xFFE5E7EB);
const Color kBlue = Color(0xFF2563EB);
const Color kGreen = Color(0xFF16A34A);
const Color kPink = Color(0xFFE11D48);
const Color kPurple = Color(0xFF7C3AED);
const Color kOrange = Color(0xFFD97706);
const Color kTickGreen = Color(0xFF22C55E);

// ─── Main Page ────────────────────────────────────────────────────────────────
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 390),
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: const [
                  _TopBar(),
                  SizedBox(height: 24),
                  _Header(),
                  SizedBox(height: 20),
                  _StatsCard(),
                  SizedBox(height: 20),
                  _AboutMe(),
                  SizedBox(height: 20),
                  _SkillsSection(),
                  SizedBox(height: 20),
                  _FeaturedProjects(),
                  SizedBox(height: 20),
                  _ContactCard(),
                  SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─── 1. TopBar ────────────────────────────────────────────────────────────────
class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const _IconBtn(icon: Icons.arrow_back_ios_new_rounded),
        const Expanded(
          child: Center(
            child: Text(
              'Profile',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: kTitleColor,
                letterSpacing: 0.2,
              ),
            ),
          ),
        ),
        const _IconBtn(icon: Icons.ios_share_rounded),
      ],
    );
  }
}

class _IconBtn extends StatelessWidget {
  const _IconBtn({required this.icon});
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: kCardBg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: kBorderColor, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: IconButton(
        padding: EdgeInsets.zero,
        onPressed: () {},
        icon: Icon(icon, size: 18, color: kTitleColor),
      ),
    );
  }
}

// ─── 2. Header ────────────────────────────────────────────────────────────────
class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Avatar + verified tick
        Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: kBlue, width: 3),
                boxShadow: [
                  BoxShadow(
                    color: kBlue.withValues(alpha: 0.18),
                    blurRadius: 14,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.asset(
                  'images/avatar.png',
                  fit: BoxFit.cover,
                  errorBuilder: (ctx, err, st) => Container(
                    color: const Color(0xFFCBD5E1),
                    child: const Icon(Icons.person, size: 48, color: Colors.white),
                  ),                ),
              ),
            ),
            Positioned(
              bottom: 2,
              right: -4,
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: kTickGreen,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: const Icon(Icons.check, size: 13, color: Colors.white),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        const Text(
          'Alex Rivers',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: kTitleColor,
            letterSpacing: 0.1,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Lead Mobile Engineer',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: kSubColor,
          ),
        ),
        const SizedBox(height: 10),
        // Location chip
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: const Color(0xFFEFF6FF),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFBFDBFE), width: 1),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.location_on_rounded, size: 13, color: kBlue),
              SizedBox(width: 4),
              Text(
                'Tokyo, Japan',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: kBlue,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─── 3. Stats card ────────────────────────────────────────────────────────────
class _StatsCard extends StatelessWidget {
  const _StatsCard();

  @override
  Widget build(BuildContext context) {
    return _card(
      child: const IntrinsicHeight(
        child: Row(
          children: [
            _StatItem(value: '148', label: 'Projects'),
            _VDivider(),
            _StatItem(value: '9 Yrs', label: 'Experience'),
            _VDivider(),
            _StatItem(value: '4.9', label: 'Rating', star: true),
          ],
        ),
      ),
    );
  }
}

class _VDivider extends StatelessWidget {
  const _VDivider();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      margin: const EdgeInsets.symmetric(vertical: 10),
      color: kBorderColor,
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({required this.value, required this.label, this.star = false});
  final String value;
  final String label;
  final bool star;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (star)
                  const Padding(
                    padding: EdgeInsets.only(right: 3),
                    child: Icon(Icons.star_rounded, size: 16, color: Color(0xFFFBBF24)),
                  ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: kTitleColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                color: kSubColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── 4. About Me ─────────────────────────────────────────────────────────────
class _AboutMe extends StatelessWidget {
  const _AboutMe();

  @override
  Widget build(BuildContext context) {
    return _card(
      child: const Padding(
        padding: EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SectionTitle(text: 'About Me'),
            SizedBox(height: 10),
            Text(
              'Passionate Lead Mobile Engineer specialized in Flutter, Dart, and building high-performance cross-platform applications. Focused on elegant architecture, intuitive UX, and design systems.',
              style: TextStyle(
                fontSize: 13.5,
                height: 1.6,
                color: kSubColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── 5. Skills & Expertise ───────────────────────────────────────────────────
class _SkillsSection extends StatelessWidget {
  const _SkillsSection();

  static const List<_SkillData> skills = [
    _SkillData('Flutter', Icons.phone_android_rounded, kBlue, Color(0xFFEFF6FF), Color(0xFFBFDBFE)),
    _SkillData('Dart', Icons.code_rounded, kGreen, Color(0xFFF0FDF4), Color(0xFFBBF7D0)),
    _SkillData('Clean Arch', Icons.layers_rounded, kPink, Color(0xFFFFF1F2), Color(0xFFFFCDD5)),
    _SkillData('UI/UX', Icons.palette_rounded, kPurple, Color(0xFFF5F3FF), Color(0xFFDDD6FE)),
    _SkillData('Firebase', Icons.local_fire_department_rounded, kOrange, Color(0xFFFFFBEB), Color(0xFFFDE68A)),
  ];

  @override
  Widget build(BuildContext context) {
    return _card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _SectionTitle(text: 'Skills & Expertise'),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: skills.map((s) => _SkillChip(data: s)).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _SkillData {
  const _SkillData(this.label, this.icon, this.color, this.bg, this.border);
  final String label;
  final IconData icon;
  final Color color;
  final Color bg;
  final Color border;
}

class _SkillChip extends StatelessWidget {
  const _SkillChip({required this.data});
  final _SkillData data;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: data.bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: data.border, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(data.icon, size: 14, color: data.color),
          const SizedBox(width: 5),
          Text(
            data.label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: data.color,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── 6. Featured Projects ────────────────────────────────────────────────────
class _FeaturedProjects extends StatelessWidget {
  const _FeaturedProjects();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: 12),
          child: _SectionTitle(text: 'Featured Projects'),
        ),
        Row(
          children: [
            Expanded(
              child: _ProjectCard(
                imagePath: 'images/project_eshop.png',
                title: 'E-Shop Flutter',
                subtitle: 'Mobile App • 2026',
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _ProjectCard(
                imagePath: 'images/project.png',
                title: 'Crypto Vault',
                subtitle: 'Finance • Clean Arch',
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({
    required this.imagePath,
    required this.title,
    required this.subtitle,
  });
  final String imagePath;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: kCardBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kBorderColor, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Image.asset(
              imagePath,
              fit: BoxFit.cover,
              errorBuilder: (ctx, err, st) => Container(
                color: const Color(0xFFE2E8F0),
                child: const Center(
                  child: Icon(Icons.image_rounded, size: 32, color: Color(0xFFCBD5E1)),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: kTitleColor,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 11,
                    color: kSubColor,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── 7. Contact card ─────────────────────────────────────────────────────────
class _ContactCard extends StatelessWidget {
  const _ContactCard();

  @override
  Widget build(BuildContext context) {
    return _card(
      child: const Column(
        children: [
          _ContactRow(
            icon: Icons.alternate_email_rounded,
            iconColor: kBlue,
            iconBg: Color(0xFFEFF6FF),
            label: 'Contact Information',
            bold: true,
            isLast: false,
          ),
          _ContactRow(
            icon: Icons.mail_outline_rounded,
            iconColor: kPurple,
            iconBg: Color(0xFFF5F3FF),
            label: 'alex.rivers@email.com',
            bold: false,
            isLast: false,
          ),
          _ContactRow(
            icon: Icons.phone_outlined,
            iconColor: kGreen,
            iconBg: Color(0xFFF0FDF4),
            label: '+81 (90) 1234-5678',
            bold: false,
            isLast: true,
          ),
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.label,
    required this.bold,
    required this.isLast,
  });

  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String label;
  final bool bold;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 18, color: iconColor),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
                    color: bold ? kTitleColor : kSubColor,
                  ),
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: kSubColor.withValues(alpha: 0.6),
              ),
            ],
          ),
        ),
        if (!isLast)
          const Divider(
            height: 1,
            thickness: 1,
            color: kBorderColor,
            indent: 16,
            endIndent: 16,
          ),
      ],
    );
  }
}

// ─── Shared helpers ───────────────────────────────────────────────────────────
Widget _card({required Widget child}) {
  return Container(
    decoration: BoxDecoration(
      color: kCardBg,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: kBorderColor, width: 1),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.05),
          blurRadius: 10,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: child,
  );
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w800,
        color: kTitleColor,
        letterSpacing: 0.1,
      ),
    );
  }
}

