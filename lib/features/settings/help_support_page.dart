import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/locale_provider.dart';
import '../../core/theme.dart';

class HelpSupportPage extends StatelessWidget {
  static const route = '/help';
  const HelpSupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isSinhala = context.watch<LocaleProvider>().isSinhala;
    final title = isSinhala ? 'උදව් සහ සහාය' : 'Help & Support';

    final faqs = isSinhala
        ? [
            ('ගිණුමේ මුරපදය අමතකද?', 'ලොගින් පිටුවේ "මුරපදය අමතකද?" ක්ලික් කර ඔබේ ඊමේල් ලිපිනය ඇතුළු කරන්න.'),
            ('භාෂාව වෙනස් කරන්නේ කෙසේද?', 'සැකසීම් → භාෂාව → English/සිංහල යන්නෙන් ක්ෂණිකව වෙනස් කළ හැකිය.'),
            ('බෝග දත්ත යාවත්කාලීන කරන්නේ කෙසේද?', 'ඔබේ පැතිකඩ → "මගේ බෝග" හරහා බෝග ලැයිස්තුව යාවත්කාලීන කරන්න.'),
            ('AgriBot සමඟ කතා කරන්නේ කෙසේද?', 'පහළ නාවිගේෂන් තීරයේ "කතාබහ" ටැබ් ක්ලික් කර ඔබේ ප්‍රශ්නය ටයිප් කරන්න.'),
            ('වෙළඳපල මිල ගණන් කොතරම් නිවැරදිද?', 'මිල ගණන් දේශීය තොග වෙළඳපල ලේකම් කාර්යාල දත්ත මත පදනම්ව සාප්තාහිකව යාවත්කාලීන කෙරේ.'),
          ]
        : [
            ('Forgot account password?', 'Click "Forgot Password?" on the login page and enter your registered email address.'),
            ('How to change language?', 'Go to Settings → Language → tap to toggle between English and Sinhala instantly.'),
            ('How to update crop data?', 'Navigate to Profile → My Crops to add, edit or remove crops from your list.'),
            ('How to chat with AgriBot?', 'Tap the Chat tab in the bottom navigation and type your question in the input field.'),
            ('How accurate are market prices?', 'Prices are updated weekly based on local wholesale market data.'),
          ];

    final contacts = isSinhala
        ? [
            (Icons.email_outlined, 'ඊමේල්', 'support@agrismart.lk'),
            (Icons.phone_outlined, 'දුරකථනය', '+94 11 234 5678'),
            (Icons.access_time_outlined, 'සේවා වේලාව', 'සඳු-සිකු: 8am – 6pm'),
          ]
        : [
            (Icons.email_outlined, 'Email', 'support@agrismart.lk'),
            (Icons.phone_outlined, 'Phone', '+94 11 234 5678'),
            (Icons.access_time_outlined, 'Working Hours', 'Mon–Fri: 8am – 6pm'),
          ];

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(isSinhala ? 'නිතර අසන ප්‍රශ්න' : 'Frequently Asked Questions',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.text)),
          const SizedBox(height: 12),
          for (final faq in faqs)
            _FaqCard(question: faq.$1, answer: faq.$2),
          const SizedBox(height: 20),
          Text(isSinhala ? 'අපව සම්බන්ධ කරගන්න' : 'Contact Us',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.text)),
          const SizedBox(height: 12),
          for (final c in contacts)
            Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color.fromRGBO(149, 183, 136, 0.15)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 42, height: 42,
                    decoration: const BoxDecoration(
                        color: Color.fromRGBO(149, 183, 136, 0.12), shape: BoxShape.circle),
                    child: Icon(c.$1, color: AppColors.primary, size: 20),
                  ),
                  const SizedBox(width: 14),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(c.$2,
                          style: TextStyle(fontSize: 12, color: AppColors.text.withOpacity(0.55))),
                      const SizedBox(height: 2),
                      Text(c.$3,
                          style: const TextStyle(
                              fontWeight: FontWeight.w900, color: AppColors.text)),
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

class _FaqCard extends StatefulWidget {
  final String question;
  final String answer;
  const _FaqCard({required this.question, required this.answer});

  @override
  State<_FaqCard> createState() => _FaqCardState();
}

class _FaqCardState extends State<_FaqCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color.fromRGBO(149, 183, 136, 0.15)),
      ),
      child: ExpansionTile(
        onExpansionChanged: (v) => setState(() => _expanded = v),
        title: Text(widget.question,
            style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.text, fontSize: 14)),
        trailing: Icon(
          _expanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
          color: AppColors.primary,
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(widget.answer,
                style: TextStyle(color: AppColors.text.withOpacity(0.75), height: 1.5)),
          ),
        ],
      ),
    );
  }
}
