import 'package:flutter/material.dart';

void main() => runApp(const TeleChatApp());

const navy = Color(0xFF101B35);
const blue = Color(0xFF2878F0);

class TeleChatApp extends StatelessWidget {
  const TeleChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tele Chat',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: blue),
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
        fontFamily: 'Arial',
      ),
      home: const Directionality(textDirection: TextDirection.rtl, child: LoginScreen()),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final phone = TextEditingController();
  @override
  void dispose() { phone.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 430),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 34),
                  Container(
                    height: 92, width: 92,
                    decoration: BoxDecoration(color: blue, borderRadius: BorderRadius.circular(28), boxShadow: const [BoxShadow(color: Color(0x332878F0), blurRadius: 24, offset: Offset(0, 10))]),
                    child: const Icon(Icons.send_rounded, color: Colors.white, size: 46),
                  ),
                  const SizedBox(height: 28),
                  const Text('Tele Chat', textAlign: TextAlign.center, style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: navy)),
                  const SizedBox(height: 8),
                  const Text('سریع، ساده و همیشه در ارتباط', textAlign: TextAlign.center, style: TextStyle(fontSize: 15, color: Color(0xFF778198))),
                  const SizedBox(height: 42),
                  const Text('ورود به حساب', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: navy)),
                  const SizedBox(height: 9),
                  const Text('برای شروع، شماره تلفن خود را وارد کنید.', style: TextStyle(color: Color(0xFF778198))),
                  const SizedBox(height: 22),
                  TextField(
                    controller: phone,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      labelText: 'شماره تلفن', hintText: '09xxxxxxxxx',
                      prefixIcon: const Icon(Icons.phone_android_rounded),
                      filled: true, fillColor: Colors.white,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 18),
                  FilledButton(
                    style: FilledButton.styleFrom(backgroundColor: blue, minimumSize: const Size.fromHeight(54), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                    onPressed: () {
                      if (phone.text.trim().isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('شماره تلفن را وارد کنید')));
                        return;
                      }
                      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ChatHomeScreen()));
                    },
                    child: const Text('ادامه', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 18),
                  const Text('نسخه آزمایشی رابط کاربری — ورود واقعی در مرحله اتصال به سرور فعال می‌شود.', textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: Color(0xFF929BAD))),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ChatHomeScreen extends StatelessWidget {
  const ChatHomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final chats = [
      ('پشتیبانی Tele Chat', 'به Tele Chat خوش آمدید', '09:41', Icons.support_agent_rounded),
      ('گفتگوی شخصی', 'اینجا پیش‌نمایش پیام‌هاست', 'دیروز', Icons.person_rounded),
      ('گروه دوستان', 'گروه شما بعداً به سرور متصل می‌شود', 'دوشنبه', Icons.groups_rounded),
    ];
    return Scaffold(
      appBar: AppBar(backgroundColor: navy, foregroundColor: Colors.white, title: const Text('Tele Chat', style: TextStyle(fontWeight: FontWeight.bold)), actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.search_rounded)), IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert))]),
      body: ListView.separated(
        itemCount: chats.length,
        separatorBuilder: (_, __) => const Divider(height: 1, indent: 82),
        itemBuilder: (context, index) {
          final c = chats[index];
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: CircleAvatar(radius: 27, backgroundColor: const Color(0xFFE4EEFF), child: Icon(c.$4, color: blue)),
            title: Text(c.$1, style: const TextStyle(fontWeight: FontWeight.bold, color: navy)),
            subtitle: Text(c.$2, maxLines: 1, overflow: TextOverflow.ellipsis),
            trailing: Text(c.$3, style: const TextStyle(fontSize: 11, color: Color(0xFF8993A7))),
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => ConversationScreen(title: c.$1))),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(backgroundColor: blue, foregroundColor: Colors.white, onPressed: () {}, child: const Icon(Icons.edit_rounded)),
      bottomNavigationBar: NavigationBar(selectedIndex: 0, destinations: const [NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'گفتگوها'), NavigationDestination(icon: Icon(Icons.people_outline), label: 'مخاطبین'), NavigationDestination(icon: Icon(Icons.settings_outlined), label: 'تنظیمات')]),
    );
  }
}

class ConversationScreen extends StatelessWidget {
  final String title;
  const ConversationScreen({super.key, required this.title});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title), backgroundColor: navy, foregroundColor: Colors.white),
    body: Column(children: [
      const Expanded(child: Center(child: Text('نمایش پیام‌ها پس از اتصال به سرور فعال می‌شود.', style: TextStyle(color: Color(0xFF778198)))),),
      SafeArea(top: false, child: Padding(padding: const EdgeInsets.all(12), child: Row(children: [Expanded(child: TextField(decoration: InputDecoration(hintText: 'پیام بنویسید...', filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none)))), const SizedBox(width: 8), CircleAvatar(backgroundColor: blue, child: IconButton(onPressed: () {}, icon: const Icon(Icons.send_rounded, color: Colors.white))) ]))),
    ]),
  );
}
