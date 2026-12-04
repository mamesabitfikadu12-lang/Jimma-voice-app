import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class JimmaWalletState {
  static int coins = 0;
  static double points = 0.0;
  static List<Map<String, String>> agencies = [
    {'name': 'Mame Family (Official)', 'id': '3712956', 'owner': 'Mohammedsabit', 'phone': '+251919108311', 'status': 'Approved (Payroll Active)'},
  ];
  static List<Map<String, String>> payoutQueue = [
    {'user': 'Host_1008821', 'points': '100,000', 'method': 'USDT TRC20 / ETB', 'status': 'Pending Payroll'},
  ];
}

// 1. Coin Seller (Transfer min 100,000, Recharge, Exchange)
class JimmaCoinSellerPage extends StatefulWidget {
  final VoidCallback? onUpdate;
  const JimmaCoinSellerPage({super.key, this.onUpdate});
  @override
  State<JimmaCoinSellerPage> createState() => _JimmaCoinSellerPageState();
}

class _JimmaCoinSellerPageState extends State<JimmaCoinSellerPage> with SingleTickerProviderStateMixin {
  late TabController _tab;
  bool isUser = true;
  final _idCtrl = TextEditingController();
  final _amtCtrl = TextEditingController();
  String verified = '';

  @override
  void initState() { super.initState(); _tab = TabController(length: 3, vsync: this); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Coin Seller'),
        backgroundColor: const Color(0xFF00BFA5),
        foregroundColor: Colors.white,
        bottom: TabBar(controller: _tab, labelColor: Colors.white, tabs: const [Tab(text: 'Transfer'), Tab(text: 'Recharge'), Tab(text: 'Exchange')]),
      ),
      body: TabBarView(controller: _tab, children: [_transfer(), _recharge(), _exchange()]),
    );
  }

  Widget _transfer() => ListView(padding: const EdgeInsets.all(14), children: [
    Text('My Balance: ${JimmaWalletState.coins} Coins', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    const SizedBox(height: 10),
    Row(children: [
      ChoiceChip(label: const Text('User'), selected: isUser, onSelected: (_) => setState(() => isUser = true)),
      const SizedBox(width: 8),
      ChoiceChip(label: const Text('Coinseller'), selected: !isUser, onSelected: (_) => setState(() => isUser = false)),
    ]),
    const SizedBox(height: 10),
    Row(children: [
      Expanded(child: TextField(controller: _idCtrl, decoration: const InputDecoration(labelText: 'User / Seller ID', border: OutlineInputBorder()))),
      const SizedBox(width: 8),
      ElevatedButton(onPressed: () => setState(() => verified = 'Verified: ID ${_idCtrl.text}'), child: const Text('Check')),
    ]),
    if (verified.isNotEmpty) Text(verified, style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
    const SizedBox(height: 10),
    TextField(controller: _amtCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Amount (Min 100,000 Coins/Points)', border: OutlineInputBorder())),
    const SizedBox(height: 12),
    ElevatedButton(
      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF00BFA5), foregroundColor: Colors.white),
      onPressed: () {
        final amt = int.tryParse(_amtCtrl.text) ?? 0;
        if (amt < 100000) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Minimum transfer is 100,000!')));
          return;
        }
        if (JimmaWalletState.coins >= amt) {
          setState(() => JimmaWalletState.coins -= amt);
          widget.onUpdate?.call();
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Transferred $amt to ${_idCtrl.text}')));
        }
      },
      child: const Text('Transfer (Min 100,000)'),
    ),
  ]);

  Widget _recharge() => ListView(padding: const EdgeInsets.all(14), children: [
    const Text('Coin Seller Bulk Recharge (Binance USDT TRC20 / ETB)', style: TextStyle(fontWeight: FontWeight.bold)),
    const SizedBox(height: 8),
    ListTile(title: const Text('990,000 Coins = \$100'), trailing: const Text('Standard'), onTap: () => Clipboard.setData(const ClipboardData(text: 'TYdr3JdbDzhxjfsGeU3yazNAmTbkHBuNcE'))),
    ListTile(title: const Text('1,980,000 Coins = \$200'), trailing: const Text('Standard'), onTap: () => Clipboard.setData(const ClipboardData(text: 'TYdr3JdbDzhxjfsGeU3yazNAmTbkHBuNcE'))),
    ListTile(title: const Text('30,000,000 Coins = \$3000'), trailing: const Text('Senior'), onTap: () => Clipboard.setData(const ClipboardData(text: 'TYdr3JdbDzhxjfsGeU3yazNAmTbkHBuNcE'))),
    const Text('Rules: Beginner 1\$=9.8K | Standard 1\$=9.9K | Senior 1\$=10K'),
  ]);

  Widget _exchange() => ListView(padding: const EdgeInsets.all(14), children: [
    Text('Points: ${JimmaWalletState.points.toStringAsFixed(0)} (Min Exchange: 100,000 Points)'),
    const SizedBox(height: 10),
    ElevatedButton(
      onPressed: () {
        if (JimmaWalletState.points >= 100000) {
          setState(() { JimmaWalletState.points -= 100000; JimmaWalletState.coins += 90000; });
          widget.onUpdate?.call();
        } else {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Minimum 100,000 Points required!')));
        }
      },
      child: const Text('Exchange 100,000 Points -> 90,000 Coins'),
    ),
  ]);
}

// 2. Big Agency Registration & Payroll Payout Center
class JimmaAgencyPayrollPage extends StatefulWidget {
  const JimmaAgencyPayrollPage({super.key});
  @override
  State<JimmaAgencyPayrollPage> createState() => _JimmaAgencyPayrollPageState();
}

class _JimmaAgencyPayrollPageState extends State<JimmaAgencyPayrollPage> with SingleTickerProviderStateMixin {
  late TabController _tab;
  final _agName = TextEditingController();
  final _ownerName = TextEditingController();
  final _tgPhone = TextEditingController();
  final _payoutAddr = TextEditingController();

  @override
  void initState() { super.initState(); _tab = TabController(length: 2, vsync: this); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agency & Payroll Center'),
        backgroundColor: const Color(0xFF00BFA5),
        foregroundColor: Colors.white,
        bottom: TabBar(controller: _tab, labelColor: Colors.white, tabs: const [Tab(text: 'Register Agency'), Tab(text: 'Payroll & Cashout')]),
      ),
      body: TabBarView(controller: _tab, children: [_registerTab(), _payrollTab()]),
    );
  }

  Widget _registerTab() => ListView(padding: const EdgeInsets.all(14), children: [
    const Card(
      color: Color(0xFFE0F2F1),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Text('Ulaagaalee Galmee Agency Gurguddaa:\n1. Maqaa Agency & App ID sirrii\n2. Lakkoofsa WhatsApp / Telegram hojjetu\n3. Teessoo Payout (USDT TRC20 ykn Baankii Itoophiyaa)\n4. Yoo xiqqaate Host 5+ galmeessuu', style: TextStyle(fontWeight: FontWeight.w600)),
      ),
    ),
    const SizedBox(height: 10),
    TextField(controller: _agName, decoration: const InputDecoration(labelText: 'Maqaa Agency (Agency Name)', border: OutlineInputBorder())),
    const SizedBox(height: 8),
    TextField(controller: _ownerName, decoration: const InputDecoration(labelText: 'Maqaa Abbaa Agency & App ID', border: OutlineInputBorder())),
    const SizedBox(height: 8),
    TextField(controller: _tgPhone, decoration: const InputDecoration(labelText: 'WhatsApp / Telegram Number', border: OutlineInputBorder())),
    const SizedBox(height: 8),
    TextField(controller: _payoutAddr, decoration: const InputDecoration(labelText: 'Payout Wallet (USDT TRC20 / Bank)', border: OutlineInputBorder())),
    const SizedBox(height: 12),
    ElevatedButton(
      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF00BFA5), foregroundColor: Colors.white),
      onPressed: () {
        if (_agName.text.isNotEmpty && _tgPhone.text.isNotEmpty) {
          setState(() => JimmaWalletState.agencies.add({'name': _agName.text, 'id': 'NEW', 'owner': _ownerName.text, 'phone': _tgPhone.text, 'status': 'Submitted for Payroll'}));
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Galmeen Agency keessanii gara Payroll Admin ergameera!')));
        }
      },
      child: const Text('Submit Big Agency Registration'),
    ),
    const Divider(),
    const Text('Registered Agencies:', style: TextStyle(fontWeight: FontWeight.bold)),
    ...JimmaWalletState.agencies.map((a) => ListTile(title: Text(a['name']!), subtitle: Text('${a['owner']} | ${a['phone']}'), trailing: Text(a['status']!, style: const TextStyle(color: Colors.green)))),
  ]);

  Widget _payrollTab() => ListView(padding: const EdgeInsets.all(14), children: [
    const Text('Payroll Cashout Requests (Min 100,000 Points):', style: TextStyle(fontWeight: FontWeight.bold)),
    const SizedBox(height: 8),
    ...JimmaWalletState.payoutQueue.map((p) => Card(
      child: ListTile(
        title: Text('${p['user']} - ${p['points']} Points'),
        subtitle: Text('Method: ${p['method']} | ${p['status']}'),
        trailing: ElevatedButton(
          onPressed: () => setState(() => p['status'] = 'Paid by Agency Payroll'),
          child: const Text('Approve Payout'),
        ),
      ),
    )),
  ]);
}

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
    final currencies = ['Ethiopia ETB', 'ShegerPay-USD', 'USDT', 'BINANCE-USDT', 'Kenya KES', 'Nigeria NGN'];
    final methods = (currency == 'Ethiopia ETB' || currency == 'ShegerPay-USD') ? ['ShegerPay', 'Telebirr', 'CBE Birr', 'Bank of Abyssinia'] : ['USDT-TRC20', 'Binance Pay ID', 'ShegerPay Global'];
    if (!methods.contains(payMethod)) payMethod = methods.first;

    return Scaffold(
      appBar: AppBar(title: const Text('Points'), backgroundColor: const Color(0xFF00BFA5), foregroundColor: Colors.white, bottom: TabBar(controller: _tab, labelColor: Colors.white, tabs: const [Tab(text: 'Cash out'), Tab(text: 'Exchange'), Tab(text: 'Transfer')])),
      body: TabBarView(controller: _tab, children: [
        ListView(padding: const EdgeInsets.all(14), children: [
          Text('Points Balance: ${JimmaWalletState.points.toStringAsFixed(2)}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          DropdownButtonFormField<String>(value: currency, decoration: const InputDecoration(labelText: 'Currency Type', border: OutlineInputBorder()), items: currencies.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(), onChanged: (v) => setState(() => currency = v ?? 'Ethiopia ETB')),
          const SizedBox(height: 10),
          DropdownButtonFormField<String>(value: payMethod, decoration: const InputDecoration(labelText: 'Payment Method', border: OutlineInputBorder()), items: methods.map((m) => DropdownMenuItem(value: m, child: Text(m))).toList(), onChanged: (v) => setState(() => payMethod = v ?? methods.first)),
          const SizedBox(height: 10),
          TextField(controller: _walletCtrl, decoration: InputDecoration(labelText: '$payMethod Account / Phone / Wallet', border: const OutlineInputBorder())),
          const SizedBox(height: 10),
          TextField(controller: _qtyCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Amount (Multiple of 100000)', border: OutlineInputBorder())),
          const SizedBox(height: 12),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF00BFA5), foregroundColor: Colors.white),
            onPressed: () {
              final amt = int.tryParse(_qtyCtrl.text) ?? 0;
              if (amt <= 0 || amt % 100000 != 0) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('The amount must be a multiple of 100000'))); return; }
              if (JimmaWalletState.points >= amt) { setState(() => JimmaWalletState.points -= amt); widget.onUpdate?.call(); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Withdraw $amt via $currency ($payMethod) submitted!'))); }
            },
            child: const Text('Withdraw'),
          ),
        ]),
        ListView(padding: const EdgeInsets.all(14), children: [
          ElevatedButton(onPressed: () { if (JimmaWalletState.points >= 100000) { setState(() { JimmaWalletState.points -= 100000; JimmaWalletState.coins += 90000; }); widget.onUpdate?.call(); } else { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('The amount must be a multiple of 100000'))); } }, child: const Text('Exchange 100,000 Points -> 90,000 Coins')),
        ]),
        ListView(padding: const EdgeInsets.all(14), children: [
          TextField(controller: _toIdCtrl, decoration: const InputDecoration(labelText: 'Recipient User ID', border: OutlineInputBorder())),
          const SizedBox(height: 10),
          ElevatedButton(onPressed: () { if (JimmaWalletState.points >= 100000 && _toIdCtrl.text.isNotEmpty) { setState(() => JimmaWalletState.points -= 100000); widget.onUpdate?.call(); } else { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Minimum 100,000 Points required'))); } }, child: const Text('Transfer 100,000 Points')),
        ]),
      ]),
    );
  }
}
