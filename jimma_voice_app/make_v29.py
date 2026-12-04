code = r'''
// 3. Recharge Page (User ID Confirm, Country/Region, ShegerPay/Telebirr/CBE/USDT/Binance)
class JimmaRechargePage extends StatefulWidget {
  final String defaultUserId;
  const JimmaRechargePage({super.key, this.defaultUserId = '3712956'});
  @override
  State<JimmaRechargePage> createState() => _JimmaRechargePageState();
}

class _JimmaRechargePageState extends State<JimmaRechargePage> {
  late final TextEditingController _uidCtrl = TextEditingController(text: widget.defaultUserId);
  String country = 'Ethiopia';
  String method = 'ShegerPay';
  int selectedPack = 0;
  bool confirmed = true;

  @override
  Widget build(BuildContext context) {
    final countries = ['Ethiopia', 'All country', 'United Arab Emirates', 'Saudi Arabia', 'Qatar', 'Kuwait', 'Bahrain', 'Oman', 'Kenya', 'India'];
    final methods = country == 'Ethiopia'
        ? ['ShegerPay', 'Telebirr', 'CBE Birr', 'USDT (TRC20)']
        : ['ShegerPay', 'Binance', 'USDT', 'PayerMax'];
    if (!methods.contains(method)) method = methods.first;
    final packs = [
      {'coins': '96,000', 'price': '\$10 / 1,350 ETB'},
      {'coins': '288,000', 'price': '\$30 / 4,050 ETB'},
      {'coins': '480,000', 'price': '\$50 / 6,750 ETB'},
      {'coins': '960,000', 'price': '\$100 / 13,500 ETB'},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F9),
      appBar: AppBar(title: const Text('Recharge'), backgroundColor: Colors.white, foregroundColor: Colors.black87, elevation: 0.5),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('User ID', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
            child: Row(children: [
              Expanded(child: TextField(controller: _uidCtrl, decoration: const InputDecoration(border: InputBorder.none))),
              TextButton(
                onPressed: () => setState(() => confirmed = true),
                child: Text(confirmed ? 'Confirmed' : 'Confirm', style: const TextStyle(color: Color(0xFF00BFA5), fontWeight: FontWeight.bold)),
              ),
            ]),
          ),
          const SizedBox(height: 16),
          const Text('Country/Region', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: country,
                isExpanded: true,
                items: countries.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                onChanged: (v) => setState(() => country = v ?? 'Ethiopia'),
              ),
            ),
          ),
          const SizedBox(height: 12),
          InkWell(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const JimmaCoinSellerPage())),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(color: const Color(0xFFFFF3CD), borderRadius: BorderRadius.circular(10)),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Official Agency Recharge', style: TextStyle(color: Color(0xFF8D5B00), fontWeight: FontWeight.bold)),
                  Text('More >', style: TextStyle(color: Color(0xFF8D5B00), fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text('Recharge Method', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 8),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 3.1,
            children: methods.map((m) {
              final sel = method == m;
              return InkWell(
                onTap: () => setState(() => method = m),
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: sel ? const Color(0xFF00BFA5) : Colors.transparent, width: 1.8),
                  ),
                  child: Text(m, style: TextStyle(fontWeight: FontWeight.bold, color: sel ? const Color(0xFF00BFA5) : Colors.black87)),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            itemCount: packs.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 2.1),
            itemBuilder: (_, i) {
              final sel = selectedPack == i;
              return InkWell(
                onTap: () => setState(() => selectedPack = i),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: sel ? const Color(0xFF00BFA5) : Colors.transparent, width: 1.8),
                  ),
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Text('${packs[i]['coins']} Coins', style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(packs[i]['price']!, style: const TextStyle(color: Colors.deepOrange, fontSize: 12)),
                  ]),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF00BFA5), foregroundColor: Colors.white, minimumSize: const Size.fromHeight(48)),
            onPressed: () {
              final copyVal = method.contains('USDT') ? 'TYdr3JdbDzhxjfsGeU3yazNAmTbkHBuNcE' : '+251919108311';
              Clipboard.setData(ClipboardData(text: copyVal));
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$method account ($copyVal) copied! Complete payment for ID ${_uidCtrl.text}.')));
            },
            child: Text('Pay with $method', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}

// 4. Points Center (Cash out: ShegerPay, Ethiopia ETB, USDT, BINANCE-USDT + Multiple of 100000)
class JimmaPointsCenterPage extends StatefulWidget {
  final VoidCallback? onUpdate;
  const JimmaPointsCenterPage({super.key, this.onUpdate});
  @override
  State<JimmaPointsCenterPage> createState() => _JimmaPointsCenterPageState();
}

class _JimmaPointsCenterPageState extends State<JimmaPointsCenterPage> with SingleTickerProviderStateMixin {
  late TabController _tab;
  String currency = 'Ethiopia ETB';
  String payMethod = 'ShegerPay';
  final _qtyCtrl = TextEditingController();
  final _walletCtrl = TextEditingController();
  final _toIdCtrl = TextEditingController();

  @override
  void initState() { super.initState(); _tab = TabController(length: 3, vsync: this); }

  @override
  Widget build(BuildContext context) {
    final currencies = ['Ethiopia ETB', 'ShegerPay-USD', 'USDT', 'BINANCE-USDT', 'Kenya KES', 'Nigeria NGN', 'India INR'];
    final payMethods = (currency == 'Ethiopia ETB' || currency == 'ShegerPay-USD')
        ? ['ShegerPay', 'Telebirr', 'CBE Birr', 'Bank of Abyssinia', 'Awash Bank']
        : ['USDT-TRC20', 'Binance Pay ID', 'ShegerPay Global'];
    if (!payMethods.contains(payMethod)) payMethod = payMethods.first;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F9),
      appBar: AppBar(title: const Text('Points'), backgroundColor: Colors.white, foregroundColor: Colors.black87, elevation: 0.5),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(14),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF80CBC4), Color(0xFFB2DFDB)]),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Points Balance', style: TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  Text(JimmaWalletState.points.toStringAsFixed(3), style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                  const Text('Frozen Points: 0', style: TextStyle(fontSize: 12, color: Colors.black54)),
                ]),
                Chip(label: const Text('Details'), backgroundColor: Colors.white.withOpacity(0.8)),
              ],
            ),
          ),
          TabBar(
            controller: _tab,
            labelColor: const Color(0xFF00BFA5),
            unselectedLabelColor: Colors.black54,
            indicatorColor: const Color(0xFF00BFA5),
cd ~/Jimma-voice-app/jimma_voice_app && cat << 'EOF' >> lib/jimma_pro_panels.dart

class JimmaRechargePage extends StatefulWidget {
  final String defaultUserId;
  const JimmaRechargePage({super.key, this.defaultUserId = '3712956'});
  @override
  State<JimmaRechargePage> createState() => _JimmaRechargePageState();
}

class _JimmaRechargePageState extends State<JimmaRechargePage> {
  late final TextEditingController _uidCtrl = TextEditingController(text: widget.defaultUserId);
  String country = 'Ethiopia';
  String method = 'ShegerPay';
  int selectedPack = 0;

  @override
  Widget build(BuildContext context) {
    final countries = ['Ethiopia', 'All country', 'UAE', 'Saudi Arabia', 'Qatar', 'Kuwait', 'Kenya'];
    final methods = country == 'Ethiopia' ? ['ShegerPay', 'Telebirr', 'CBE Birr', 'USDT (TRC20)'] : ['ShegerPay', 'Binance', 'USDT', 'PayerMax'];
    if (!methods.contains(method)) method = methods.first;
    final packs = [{'c': '96,000', 'p': '\$10 / 1,350 ETB'}, {'c': '288,000', 'p': '\$30 / 4,050 ETB'}, {'c': '480,000', 'p': '\$50 / 6,750 ETB'}, {'c': '960,000', 'p': '\$100 / 13,500 ETB'}];

    return Scaffold(
      appBar: AppBar(title: const Text('Recharge'), backgroundColor: Colors.white, foregroundColor: Colors.black87),
      body: ListView(padding: const EdgeInsets.all(14), children: [
        TextField(controller: _uidCtrl, decoration: const InputDecoration(labelText: 'User ID (Confirmed)', border: OutlineInputBorder())),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(value: country, decoration: const InputDecoration(labelText: 'Country/Region', border: OutlineInputBorder()), items: countries.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(), onChanged: (v) => setState(() => country = v ?? 'Ethiopia')),
        const SizedBox(height: 10),
        Wrap(spacing: 8, children: methods.map((m) => ChoiceChip(label: Text(m), selected: method == m, onSelected: (_) => setState(() => method = m))).toList()),
        const SizedBox(height: 10),
        ...List.generate(packs.length, (i) => Card(child: RadioListTile<int>(value: i, groupValue: selectedPack, onChanged: (v) => setState(() => selectedPack = v ?? 0), title: Text('${packs[i]['c']} Coins'), subtitle: Text(packs[i]['p']!)))),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF00BFA5), foregroundColor: Colors.white, minimumSize: const Size.fromHeight(46)),
          onPressed: () {
            final acc = method.contains('USDT') ? 'TYdr3JdbDzhxjfsGeU3yazNAmTbkHBuNcE' : '+251919108311';
            Clipboard.setData(ClipboardData(text: acc));
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$method ($acc) copied for ID ${_uidCtrl.text}!')));
          },
          child: Text('Pay with $method'),
        ),
      ]),
    );
  }
}
