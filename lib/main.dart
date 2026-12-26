import 'package:flutter/material.dart';

void main() => runApp(const WaselniGasApp());

const Color brandGreen = Color(0xFF159447);
const Color darkGreen = Color(0xFF087238);
const Color pageBg = Color(0xFFF4F8F5);
const Color ink = Color(0xFF203329);

class WaselniGasApp extends StatelessWidget {
  const WaselniGasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'وصلني غاز',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: pageBg,
        colorScheme: ColorScheme.fromSeed(seedColor: brandGreen),
        fontFamily: 'Arial',
        appBarTheme: const AppBarTheme(
          backgroundColor: pageBg, foregroundColor: ink, elevation: 0,
          centerTitle: false,
        ),
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: MainShell(),
      ),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int tab = 0;
  final Map<String, int> cart = {'جرة غاز': 0, 'أسطوانة غاز': 0, 'عبوة مياه': 0};
  String phone = '';
  String address = 'حدد موقع التوصيل';
  bool hasOrder = false;
  String orderStatus = 'بانتظار التأكيد';

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  void placeOrder() {
    if (phone.trim().length < 8) {
      showMessage('أدخل رقم هاتف صحيح أولاً');
      return;
    }
    if (cart.values.every((q) => q == 0)) {
      showMessage('أضف منتجاً واحداً على الأقل إلى السلة');
      return;
    }
    if (address == 'حدد موقع التوصيل') {
      showMessage('حدد عنوان التوصيل أولاً');
      return;
    }
    setState(() {
      hasOrder = true;
      orderStatus = 'تم استلام الطلب التجريبي';
      tab = 1;
    });
    showMessage('تم تسجيل طلب تجريبي بنجاح');
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
        phone: phone,
        address: address,
        cart: cart,
        onCart: (name, count) => setState(() => cart[name] = count),
        onPhone: (v) => setState(() => phone = v),
        onAddress: (v) => setState(() => address = v),
        onService: (v) => setState(() => service = v),
        onQuantity: (v) => setState(() => quantity = v),
        onOrder: placeOrder,
      ),
      OrdersPage(hasOrder: hasOrder, cart: Map<String, int>.from(cart), status: orderStatus),
      MapPage(address: address, onAddress: (v) => setState(() => address = v)),
      AccountPage(phone: phone, onPhone: (v) => setState(() => phone = v)),
      const SettingsPage(),
    ];
    return Scaffold(
      body: SafeArea(child: IndexedStack(index: tab, children: pages)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFDDF3E4),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'الرئيسية'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), selectedIcon: Icon(Icons.receipt_long), label: 'طلباتي'),
          NavigationDestination(icon: Icon(Icons.map_outlined), selectedIcon: Icon(Icons.map), label: 'الخريطة'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'حسابي'),
          NavigationDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings), label: 'الإعدادات'),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final String phone, address;
  final Map<String, int> cart;
  final ValueChanged<String> onPhone, onAddress;
  final void Function(String, int) onCart;
  final VoidCallback onOrder;

  const HomePage({
    super.key, required this.phone, required this.address, required this.cart,
    required this.onPhone, required this.onAddress, required this.onCart, required this.onOrder,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 28),
      children: [
        Row(children: [
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(color: brandGreen, borderRadius: BorderRadius.circular(16)),
            child: const Icon(Icons.local_fire_department_rounded, color: Colors.white, size: 29),
          ),
          const SizedBox(width: 11),
          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('وصلني غاز', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900, color: darkGreen)),
            Text('خدمتك لباب البيت', style: TextStyle(color: Colors.black54, fontSize: 12)),
          ])),
          IconButton(
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SettingsPage())),
            icon: const Icon(Icons.tune_rounded, color: darkGreen),
            tooltip: 'الإعدادات',
          ),
        ]),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(21),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF19A653), darkGreen], begin: Alignment.topRight, end: Alignment.bottomLeft),
            borderRadius: BorderRadius.circular(25),
            boxShadow: [BoxShadow(color: brandGreen.withOpacity(.18), blurRadius: 18, offset: const Offset(0, 8))],
          ),
          child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('أهلاً بك 👋', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 7),
            Text('اطلب احتياجات بيتك بسهولة، ونحن نساعدك في توصيلها.', style: TextStyle(color: Colors.white, fontSize: 14, height: 1.5)),
            SizedBox(height: 17),
            Row(children: [
              Icon(Icons.verified_user_outlined, color: Colors.white, size: 19),
              SizedBox(width: 7),
              Text('طلب سهل • خدمة قريبة منك', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
            ]),
          ]),
        ),
        const SizedBox(height: 23),
        const SectionTitle('سلة المنتجات', subtitle: 'أضف أكثر من نوع وكمية في نفس الطلب'),
        const SizedBox(height: 12),
        ProductQuantityTile(
          title: 'جرة غاز', subtitle: 'جرة غاز منزلية', icon: Icons.propane_tank_rounded,
          quantity: cart['جرة غاز'] ?? 0,
          onChanged: (v) => onCart('جرة غاز', v),
        ),
        const SizedBox(height: 9),
        ProductQuantityTile(
          title: 'أسطوانة غاز', subtitle: 'أسطوانة غاز إضافية', icon: Icons.local_gas_station_rounded,
          quantity: cart['أسطوانة غاز'] ?? 0,
          onChanged: (v) => onCart('أسطوانة غاز', v),
        ),
        const SizedBox(height: 9),
        ProductQuantityTile(
          title: 'عبوة مياه', subtitle: 'مياه للشرب', icon: Icons.water_drop_rounded,
          quantity: cart['عبوة مياه'] ?? 0,
          onChanged: (v) => onCart('عبوة مياه', v),
        ),
        const SizedBox(height: 12),
        CartSummary(cart: cart),
        const SizedBox(height: 23),
        const SectionTitle('تفاصيل الطلب', subtitle: 'أدخل بيانات التوصيل'),
        const SizedBox(height: 11),
        InputCard(
          icon: Icons.phone_android_rounded,
          title: 'رقم الهاتف',
          child: TextFormField(
            initialValue: phone,
            keyboardType: TextInputType.phone,
            textDirection: TextDirection.ltr,
            onChanged: onPhone,
            decoration: const InputDecoration(hintText: '07XXXXXXXX', border: InputBorder.none, isDense: true),
          ),
        ),
        const SizedBox(height: 10),
        InkWell(
          onTap: () => showAddressDialog(context, address, onAddress),
          borderRadius: BorderRadius.circular(17),
          child: InputCard(
            icon: Icons.location_on_rounded,
            title: 'عنوان التوصيل',
            trailing: const Icon(Icons.chevron_left_rounded, color: brandGreen),
            child: Text(address, style: TextStyle(color: address.startsWith('حدد') ? Colors.black45 : ink, fontSize: 14)),
          ),
        ),
        const SizedBox(height: 13),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(17), border: Border.all(color: const Color(0xFFE4ECE6))),
          child: Row(children: [
            const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('الكمية', style: TextStyle(fontWeight: FontWeight.bold, color: ink)),
              Text('حدد عدد الوحدات المطلوبة', style: TextStyle(fontSize: 11, color: Colors.black45)),
            ])),
            IconButton(onPressed: quantity > 1 ? () => onQuantity(quantity - 1) : null, icon: const Icon(Icons.remove_circle_outline, color: brandGreen)),
            Text('$quantity', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            IconButton(onPressed: () => onQuantity(quantity + 1), icon: const Icon(Icons.add_circle, color: brandGreen)),
          ]),
        ),
        const SizedBox(height: 18),
        SizedBox(
          height: 56,
          child: FilledButton.icon(
            onPressed: onOrder,
            icon: const Icon(Icons.local_shipping_rounded),
            label: const Text('تأكيد طلب التوصيل', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
            style: FilledButton.styleFrom(backgroundColor: brandGreen, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
          ),
        ),
        const SizedBox(height: 13),
        const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(Icons.lock_outline, size: 14, color: Colors.black38),
          SizedBox(width: 5),
          Text('بياناتك تستخدم لتجهيز طلبك فقط', style: TextStyle(fontSize: 11, color: Colors.black45)),
        ]),
        const SizedBox(height: 22),
        const Row(children: [
          Expanded(child: InfoMini(icon: Icons.support_agent, title: 'دعم ومساعدة', subtitle: 'نحن هنا لمساعدتك')),
          SizedBox(width: 10),
          Expanded(child: InfoMini(icon: Icons.speed_rounded, title: 'طلب سريع', subtitle: 'خطوات بسيطة')),
        ]),
      ],
    );
  }
}

class ProductQuantityTile extends StatelessWidget {
  final String title, subtitle;
  final IconData icon;
  final int quantity;
  final ValueChanged<int> onChanged;
  const ProductQuantityTile({super.key, required this.title, required this.subtitle, required this.icon, required this.quantity, required this.onChanged});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(17), border: Border.all(color: quantity > 0 ? brandGreen : const Color(0xFFE3ECE5), width: quantity > 0 ? 1.6 : 1)),
    child: Row(children: [
      Container(width: 43, height: 43, decoration: BoxDecoration(color: const Color(0xFFEAF6ED), borderRadius: BorderRadius.circular(13)), child: Icon(icon, color: darkGreen, size: 25)),
      const SizedBox(width: 11),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: ink)),
        Text(subtitle, style: const TextStyle(fontSize: 11, color: Colors.black45)),
      ])),
      IconButton(
        visualDensity: VisualDensity.compact,
        onPressed: quantity > 0 ? () => onChanged(quantity - 1) : null,
        icon: const Icon(Icons.remove_circle_outline, color: brandGreen),
      ),
      SizedBox(width: 22, child: Text('$quantity', textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
      IconButton(
        visualDensity: VisualDensity.compact,
        onPressed: () => onChanged(quantity + 1),
        icon: const Icon(Icons.add_circle, color: brandGreen),
      ),
    ]),
  );
}

class CartSummary extends StatelessWidget {
  final Map<String, int> cart;
  const CartSummary({super.key, required this.cart});
  @override
  Widget build(BuildContext context) {
    final count = cart.values.fold<int>(0, (sum, value) => sum + value);
    final selected = cart.entries.where((e) => e.value > 0).length;
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: const Color(0xFFEAF6ED), borderRadius: BorderRadius.circular(16)),
      child: Row(children: [
        const Icon(Icons.shopping_basket_outlined, color: darkGreen, size: 25),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('ملخص السلة', style: TextStyle(fontWeight: FontWeight.bold, color: darkGreen)),
          Text('$selected أنواع منتجات • $count قطعة بالمجموع', style: const TextStyle(fontSize: 12, color: Colors.black54)),
        ])),
        const Icon(Icons.check_circle, color: brandGreen),
      ]),
    );
  }
}

class OrdersPage extends StatelessWidget {
  final bool hasOrder;
  final Map<String, int> cart;
  final String status;
  const OrdersPage({super.key, required this.hasOrder, required this.cart, required this.status});

  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
    const PageHeading(title: 'طلباتي', subtitle: 'تابع طلبات التوصيل الخاصة بك'),
    const SizedBox(height: 20),
    if (!hasOrder)
      const EmptyState(icon: Icons.receipt_long_outlined, title: 'لا توجد طلبات حتى الآن', message: 'عندما تطلب الغاز أو المياه ستظهر تفاصيل طلبك هنا.')
    else
      Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFE2ECE5))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            const CircleAvatar(backgroundColor: Color(0xFFE2F5E8), child: Icon(Icons.local_shipping, color: darkGreen)),
            const SizedBox(width: 10),
            const Expanded(child: Text('طلب توصيل جديد', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
            Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6), decoration: BoxDecoration(color: const Color(0xFFFFF2D8), borderRadius: BorderRadius.circular(20)), child: Text(status, style: const TextStyle(fontSize: 10, color: Color(0xFF946000)))),
          ]),
          const Divider(height: 28),
          ...cart.entries.where((e) => e.value > 0).map((e) => DetailRow(label: e.key, value: 'الكمية: ${e.value}')),
          const DetailRow(label: 'حالة الطلب', value: 'طلب تجريبي - لا يوجد سائق مرتبط'),
          const SizedBox(height: 10),
          const Text('سيتم تفعيل ربط الطلبات بالسائقين وتتبع التوصيل عند إضافة الخادم ونظام السائقين.', style: TextStyle(color: Colors.black54, fontSize: 12, height: 1.5)),
        ]),
      ),
  ]);
}

class MapPage extends StatelessWidget {
  final String address;
  final ValueChanged<String> onAddress;
  const MapPage({super.key, required this.address, required this.onAddress});

  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
    const PageHeading(title: 'موقع التوصيل', subtitle: 'حدد المكان الذي تريد استلام طلبك فيه'),
    const SizedBox(height: 18),
    Container(
      height: 300,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(color: const Color(0xFFE5EFE7), borderRadius: BorderRadius.circular(23)),
      child: Stack(children: [
        Positioned.fill(child: CustomPaint(painter: MapPreviewPainter())),
        const Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.location_on_rounded, color: darkGreen, size: 48),
          Text('موقع التوصيل', style: TextStyle(color: darkGreen, fontWeight: FontWeight.bold)),
        ])),
        Positioned(right: 12, top: 12, child: Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)), child: const Text('معاينة تصميم الخريطة', style: TextStyle(fontSize: 11, color: ink)))),
        Positioned(left: 12, bottom: 12, child: FloatingActionButton.small(heroTag: 'maploc', backgroundColor: Colors.white, foregroundColor: darkGreen, onPressed: () => showAddressDialog(context, address, onAddress), child: const Icon(Icons.my_location_rounded))),
      ]),
    ),
    const SizedBox(height: 16),
    Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(17), border: Border.all(color: const Color(0xFFE3ECE5))),
      child: Row(children: [
        const Icon(Icons.place_rounded, color: brandGreen, size: 26),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('العنوان المحدد', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(address, style: const TextStyle(color: Colors.black54, fontSize: 13)),
        ])),
        TextButton(onPressed: () => showAddressDialog(context, address, onAddress), child: const Text('تعديل')),
      ]),
    ),
    const SizedBox(height: 12),
    const Text('ملاحظة: هذه خريطة شكلية للواجهة فقط. تحديد GPS والخريطة الحقيقية يحتاجان إلى تفعيل خدمات الموقع وربط خرائط Google.', style: TextStyle(color: Colors.black54, fontSize: 12, height: 1.5)),
  ]);
}

class AccountPage extends StatelessWidget {
  final String phone;
  final ValueChanged<String> onPhone;
  const AccountPage({super.key, required this.phone, required this.onPhone});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
    const PageHeading(title: 'حسابي', subtitle: 'إدارة بيانات حسابك'),
    const SizedBox(height: 24),
    Center(child: Column(children: [
      Container(width: 82, height: 82, decoration: BoxDecoration(color: const Color(0xFFDFF2E4), borderRadius: BorderRadius.circular(28)), child: const Icon(Icons.person_rounded, color: darkGreen, size: 45)),
      const SizedBox(height: 10),
      const Text('مرحباً بك في وصلني غاز', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
      const Text('حساب العميل', style: TextStyle(color: Colors.black45, fontSize: 12)),
    ])),
    const SizedBox(height: 25),
    InputCard(icon: Icons.phone_android, title: 'رقم الهاتف', child: TextFormField(initialValue: phone, keyboardType: TextInputType.phone, textDirection: TextDirection.ltr, onChanged: onPhone, decoration: const InputDecoration(hintText: '07XXXXXXXX', border: InputBorder.none, isDense: true))),
    const SizedBox(height: 12),
    const MenuRow(icon: Icons.history_rounded, title: 'سجل الطلبات', subtitle: 'عرض طلباتك السابقة'),
    const SizedBox(height: 9),
    const MenuRow(icon: Icons.help_outline_rounded, title: 'المساعدة والدعم', subtitle: 'قريباً'),
  ]);
}

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}
class _SettingsPageState extends State<SettingsPage> {
  bool notifications = true;
  bool location = true;
  bool offers = false;
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
    const PageHeading(title: 'الإعدادات', subtitle: 'تحكم بتفضيلات التطبيق'),
    const SizedBox(height: 18),
    const SettingsGroupTitle('التفضيلات'),
    SwitchTile(icon: Icons.notifications_active_outlined, title: 'إشعارات الطلبات', subtitle: 'تنبيهات عند تحديث حالة الطلب', value: notifications, onChanged: (v) => setState(() => notifications = v)),
    SwitchTile(icon: Icons.location_on_outlined, title: 'خدمات الموقع', subtitle: 'السماح بتحديد موقع التوصيل', value: location, onChanged: (v) => setState(() => location = v)),
    SwitchTile(icon: Icons.local_offer_outlined, title: 'العروض والتنبيهات', subtitle: 'إشعارات العروض الجديدة', value: offers, onChanged: (v) => setState(() => offers = v)),
    const SizedBox(height: 15),
    const SettingsGroupTitle('حول التطبيق'),
    const MenuRow(icon: Icons.language_rounded, title: 'اللغة', subtitle: 'العربية'),
    const SizedBox(height: 9),
    const MenuRow(icon: Icons.privacy_tip_outlined, title: 'سياسة الخصوصية', subtitle: 'سيتم إضافتها قبل الإطلاق'),
    const SizedBox(height: 9),
    const MenuRow(icon: Icons.info_outline_rounded, title: 'عن وصلني غاز', subtitle: 'الإصدار التجريبي 1.1'),
    const SizedBox(height: 15),
    const SettingsGroupTitle('المساعدة'),
    const MenuRow(icon: Icons.support_agent_rounded, title: 'تواصل مع الدعم', subtitle: 'سيتم تفعيل وسيلة التواصل لاحقاً'),
    const SizedBox(height: 22),
    const Center(child: Text('وصلني غاز • الأردن', style: TextStyle(color: Colors.black38, fontSize: 12))),
  ]);
}

class SectionTitle extends StatelessWidget {
  final String title;
  final String subtitle;
  const SectionTitle(this.title, {super.key, required this.subtitle});
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: ink)),
    const SizedBox(height: 3),
    Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.black45)),
  ]);
}
class PageHeading extends StatelessWidget {
  final String title, subtitle;
  const PageHeading({super.key, required this.title, required this.subtitle});
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(title, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900, color: darkGreen)),
    const SizedBox(height: 5),
    Text(subtitle, style: const TextStyle(color: Colors.black54, fontSize: 13)),
  ]);
}
class ServiceTile extends StatelessWidget {
  final String title, subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;
  const ServiceTile({super.key, required this.title, required this.subtitle, required this.icon, required this.selected, required this.onTap});
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap, borderRadius: BorderRadius.circular(18),
    child: Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: selected ? brandGreen : const Color(0xFFE3ECE5), width: selected ? 2 : 1)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, color: selected ? brandGreen : Colors.black45, size: 30),
        const SizedBox(height: 12),
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
        Text(subtitle, style: const TextStyle(color: Colors.black45, fontSize: 11)),
        if (selected) const Align(alignment: Alignment.centerLeft, child: Icon(Icons.check_circle, color: brandGreen, size: 18)),
      ]),
    ),
  );
}
class InputCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget child;
  final Widget? trailing;
  const InputCard({super.key, required this.icon, required this.title, required this.child, this.trailing});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE3ECE5))),
    child: Row(children: [
      Icon(icon, color: brandGreen, size: 23), const SizedBox(width: 11),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: ink)),
        const SizedBox(height: 3), child,
      ])),
      if (trailing != null) trailing!,
    ]),
  );
}
class InfoMini extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  const InfoMini({super.key, required this.icon, required this.title, required this.subtitle});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(13),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
    child: Row(children: [
      Icon(icon, color: brandGreen, size: 23), const SizedBox(width: 8),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
        Text(subtitle, style: const TextStyle(color: Colors.black45, fontSize: 10)),
      ])),
    ]),
  );
}
class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title, message;
  const EmptyState({super.key, required this.icon, required this.title, required this.message});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
    child: Column(children: [
      Icon(icon, size: 58, color: const Color(0xFF9DBBA5)),
      const SizedBox(height: 15),
      Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
      const SizedBox(height: 7),
      Text(message, textAlign: TextAlign.center, style: const TextStyle(color: Colors.black54, height: 1.5)),
    ]),
  );
}
class DetailRow extends StatelessWidget {
  final String label, value;
  const DetailRow({super.key, required this.label, required this.value});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(children: [
      Expanded(child: Text(label, style: const TextStyle(color: Colors.black54))),
      Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
    ]),
  );
}
class SettingsGroupTitle extends StatelessWidget {
  final String title;
  const SettingsGroupTitle(this.title, {super.key});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 9),
    child: Text(title, style: const TextStyle(color: darkGreen, fontWeight: FontWeight.bold, fontSize: 14)),
  );
}
class SwitchTile extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  const SwitchTile({super.key, required this.icon, required this.title, required this.subtitle, required this.value, required this.onChanged});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 8),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
    child: SwitchListTile(
      value: value, onChanged: onChanged, activeColor: brandGreen,
      secondary: Icon(icon, color: brandGreen),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 11, color: Colors.black45)),
    ),
  );
}
class MenuRow extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  const MenuRow({super.key, required this.icon, required this.title, required this.subtitle});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
    child: Row(children: [
      Icon(icon, color: brandGreen, size: 23), const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
        Text(subtitle, style: const TextStyle(color: Colors.black45, fontSize: 11)),
      ])),
      const Icon(Icons.chevron_left, color: Colors.black38),
    ]),
  );
}
void showAddressDialog(BuildContext context, String current, ValueChanged<String> onSave) {
  final controller = TextEditingController(text: current == 'حدد موقع التوصيل' ? '' : current);
  showDialog(context: context, builder: (ctx) => AlertDialog(
    title: const Text('عنوان التوصيل'),
    content: TextField(controller: controller, autofocus: true, decoration: const InputDecoration(hintText: 'مثال: إربد - الحي الشرقي')),
    actions: [
      TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('إلغاء')),
      FilledButton(onPressed: () {
        if (controller.text.trim().isNotEmpty) onSave(controller.text.trim());
        Navigator.pop(ctx);
      }, child: const Text('حفظ')),
    ],
  ));
}
class MapPreviewPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final road = Paint()..color = Colors.white..strokeWidth = 17..style = PaintingStyle.stroke..strokeCap = StrokeCap.round;
    final minor = Paint()..color = const Color(0xFFD1E1D4)..strokeWidth = 2;
    for (var i = 0; i < 7; i++) {
      final x = size.width * (i + 1) / 8;
      canvas.drawLine(Offset(x, 0), Offset(x + 25, size.height), minor);
    }
    for (var i = 0; i < 6; i++) {
      final y = size.height * (i + 1) / 7;
      canvas.drawLine(Offset(0, y), Offset(size.width, y - 18), minor);
    }
    final p1 = Path()..moveTo(-10, size.height * .72)..cubicTo(size.width * .25, size.height * .55, size.width * .48, size.height * .9, size.width + 10, size.height * .38);
    canvas.drawPath(p1, road);
    final p2 = Path()..moveTo(size.width * .2, -10)..cubicTo(size.width * .35, size.height * .3, size.width * .55, size.height * .45, size.width * .75, size.height + 10);
    canvas.drawPath(p2, road);
    final park = Paint()..color = const Color(0xFFCDE5D0);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(size.width * .68, size.height * .08, 65, 48), const Radius.circular(12)), park);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(size.width * .08, size.height * .12, 54, 37), const Radius.circular(10)), park);
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
