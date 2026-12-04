import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class HalaWalletState {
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
class HalaCoinSellerPage extends StatefulWidget {
  final VoidCallback? onUpdate;
  const HalaCoinSellerPage({super.key, this.onUpdate});
  @override
  State<HalaCoinSellerPage> createState() => _HalaCoinSellerPageState();
}

class _HalaCoinSellerPageState extends State<HalaCoinSellerPage> with SingleTickerProviderStateMixin {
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
    Text('My Balance: ${HalaWalletState.coins} Coins', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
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
        if (HalaWalletState.coins >= amt) {
          setState(() => HalaWalletState.coins -= amt);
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
    Text('Points: ${HalaWalletState.points.toStringAsFixed(0)} (Min Exchange: 100,000 Points)'),
    const SizedBox(height: 10),
    ElevatedButton(
      onPressed: () {
        if (HalaWalletState.points >= 100000) {
          setState(() { HalaWalletState.points -= 100000; HalaWalletState.coins += 90000; });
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
class HalaAgencyPayrollPage extends StatefulWidget {
  const HalaAgencyPayrollPage({super.key});
  @override
  State<HalaAgencyPayrollPage> createState() => _HalaAgencyPayrollPageState();
}

class _HalaAgencyPayrollPageState extends State<HalaAgencyPayrollPage> with SingleTickerProviderStateMixin {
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
        child: Text('Ulaagaalee Galmee Agency Gurguddaa:
1. Maqaa Agency & App ID sirrii
2. Lakkoofsa WhatsApp / Telegram hojjetu
3. Teessoo Payout (USDT TRC20 ykn Baankii Itoophiyaa)
4. Yoo xiqqaate Host 5+ galmeessuu', style: TextStyle(fontWeight: FontWeight.w600)),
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
          setState(() => HalaWalletState.agencies.add({'name': _agName.text, 'id': 'NEW', 'owner': _ownerName.text, 'phone': _tgPhone.text, 'status': 'Submitted for Payroll'}));
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Galmeen Agency keessanii gara Payroll Admin ergameera!')));
        }
      },
      child: const Text('Submit Big Agency Registration'),
    ),
    const Divider(),
    const Text('Registered Agencies:', style: TextStyle(fontWeight: FontWeight.bold)),
    ...HalaWalletState.agencies.map((a) => ListTile(title: Text(a['name']!), subtitle: Text('${a['owner']} | ${a['phone']}'), trailing: Text(a['status']!, style: const TextStyle(color: Colors.green)))),
  ]);

  Widget _payrollTab() => ListView(padding: const EdgeInsets.all(14), children: [
    const Text('Payroll Cashout Requests (Min 100,000 Points):', style: TextStyle(fontWeight: FontWeight.bold)),
    const SizedBox(height: 8),
    ...HalaWalletState.payoutQueue.map((p) => Card(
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
