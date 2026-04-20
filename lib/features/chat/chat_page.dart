import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';
import '../../core/locale_provider.dart';
import '../../core/theme.dart';
import '../../core/widgets/top_nav.dart';
import '../notifications/notifications_page.dart';
import '../profile/profile_page.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<(String, String, bool)> _messages = [
    ('AgriBot', 'Hi! Ask me about crops, weather, or market prices.', true),
    ('You', 'How to control pests in tomatoes?', false),
    ('AgriBot', 'Use neem spray weekly and remove infected leaves. Monitor regularly.', true),
  ];

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(('You', text, false));
      _controller.clear();
    });
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isSinhala = context.watch<LocaleProvider>().isSinhala;

    return Scaffold(
      backgroundColor: AppColors.bg,
      // Use Scaffold's resizeToAvoidBottomInset so keyboard pushes the input up
      resizeToAvoidBottomInset: true,
      body: Column(
        children: [
          TopNav(
            onNotificationTap: () =>
                Navigator.of(context).pushNamed(NotificationsPage.route),
            onProfileTap: () =>
                Navigator.of(context).pushNamed(ProfilePage.route),
            showSearch: false,
            title: l10n.chatTitle,
            subtitle: l10n.chatSubtitle,
          ),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              itemCount: _messages.length,
              itemBuilder: (context, i) {
                final m = _messages[i];
                final fromBot = m.$3;
                final name = fromBot
                    ? 'AgriBot'
                    : (isSinhala ? 'ඔබ' : 'You');
                return Align(
                  alignment:
                      fromBot ? Alignment.centerLeft : Alignment.centerRight,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(12),
                    constraints: BoxConstraints(
                        maxWidth: MediaQuery.of(context).size.width * 0.72),
                    decoration: BoxDecoration(
                      color: fromBot ? Colors.white : AppColors.primary,
                      borderRadius: BorderRadius.circular(18),
                      border: fromBot
                          ? Border.all(
                              color: const Color.fromRGBO(149, 183, 136, 0.15))
                          : null,
                      boxShadow: fromBot
                          ? [
                              const BoxShadow(
                                  color: Color.fromRGBO(0, 0, 0, 0.04),
                                  blurRadius: 8,
                                  offset: Offset(0, 2))
                            ]
                          : null,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            color: fromBot ? AppColors.primary : Colors.white70,
                            fontSize: 11,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          m.$2,
                          style: TextStyle(
                            color: fromBot
                                ? AppColors.text.withOpacity(0.85)
                                : Colors.white,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          // Input bar — sits naturally at the bottom of the Column.
          // Because AppShell uses Scaffold.bottomNavigationBar (not a Stack),
          // this widget is never hidden behind the nav bar.
          Container(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(149, 183, 136, 0.15),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                          color: const Color.fromRGBO(67, 148, 17, 0.12)),
                    ),
                    child: TextField(
                      controller: _controller,
                      onSubmitted: (_) => _sendMessage(),
                      decoration: InputDecoration(
                        hintText: l10n.chatHint,
                        hintStyle:
                            TextStyle(color: AppColors.text.withOpacity(0.45)),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 10),
                      ),
                      style: const TextStyle(color: AppColors.text),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Material(
                  color: AppColors.primary,
                  shape: const CircleBorder(),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: _sendMessage,
                    child: const Padding(
                      padding: EdgeInsets.all(12),
                      child: Icon(Icons.send_rounded,
                          color: Colors.white, size: 20),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
