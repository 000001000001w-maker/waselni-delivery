import 'package:flutter/material.dart';

void main() {
  runApp(const WaselniGasApp());
}

const Color brandGreen = Color(0xFF159447);
const Color darkGreen = Color(0xFF087238);

class WaselniGasApp extends StatelessWidget {
  const WaselniGasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'وصلني غاز',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: brandGreen),
        scaffoldBackgroundColor: const Color(0xFFF6FAF7),
        fontFamily: 'Arial',
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: HomeScreen(),
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final phoneController = TextEditingController();
  bool requested = false;

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  void placeRequest() {
    final phone = phoneController.text.trim();
    if (phone.length < 8) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('أدخل رقم هاتف صحيح للمتابعة')),
      );
      return;
    }
    setState(() => requested = true);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم تسجيل طلب تجريبي. سنضيف ربط السائقين لاحقاً.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(22, 18, 22, 28),
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: brandGreen,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Icon(Icons.local_fire_department_rounded,
                      color: Colors.white, size: 30),
                ),
                const SizedBox(width: 12),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('وصلني غاز', style: TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold, color: darkGreen)),
                    Text('الغاز لباب بيتك', style: TextStyle(
                      fontSize: 12, color: Colors.black54)),
                  ],
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('الإعدادات ستتوفر قريباً')),
                  ),
                  icon: const Icon(Icons.menu_rounded, color: darkGreen),
                ),
              ],
            ),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [brandGreen, darkGreen],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
                borderRadius: BorderRadius.circular(26),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('أهلاً وسهلاً 👋', style: TextStyle(
                    color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('اطلب جرة الغاز بسهولة، وخليها توصلك لعند باب البيت.',
                    style: TextStyle(color: Colors.white, fontSize: 15, height: 1.5)),
                  SizedBox(height: 18),
                  Row(children: [
                    Icon(Icons.flash_on_rounded, color: Colors.white),
                    SizedBox(width: 6),
                    Text('طلب سريع وبسيط', style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.w600)),
                  ]),
                ],
              ),
            ),
            const SizedBox(height: 26),
            const Text('رقم هاتفك', style: TextStyle(
              fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF26352B))),
            const SizedBox(height: 9),
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              textDirection: TextDirection.ltr,
              decoration: InputDecoration(
                hintText: '07XXXXXXXX',
                prefixIcon: const Icon(Icons.phone_android_rounded, color: brandGreen),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: const BorderSide(color: Color(0xFFDCE9DF))),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: const BorderSide(color: Color(0xFFDCE9DF))),
              ),
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE2ECE5)),
              ),
              child: const Row(children: [
                Icon(Icons.location_on_rounded, color: brandGreen, size: 27),
                SizedBox(width: 10),
                Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('موقع التوصيل', style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(height: 3),
                    Text('سيتم تفعيل تحديد موقعك تلقائياً لاحقاً',
                      style: TextStyle(color: Colors.black54, fontSize: 12)),
                  ],
                )),
                Icon(Icons.my_location_rounded, color: brandGreen),
              ]),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 58,
              child: ElevatedButton.icon(
                onPressed: placeRequest,
                icon: const Icon(Icons.local_shipping_rounded),
                label: const Text('اطلب جرة غاز', style: TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: brandGreen,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(17)),
                ),
              ),
            ),
            if (requested) ...[
              const SizedBox(height: 14),
              const Text('طلبك التجريبي جاهز — ربط الطلبات بالسائقين قيد التطوير.',
                textAlign: TextAlign.center,
                style: TextStyle(color: darkGreen, fontWeight: FontWeight.w600)),
            ],
            const SizedBox(height: 28),
            const Center(child: Text('خدمة توصيل الغاز في الأردن',
              style: TextStyle(color: Colors.black45, fontSize: 12))),
          ],
        ),
      ),
    );
  }
}
