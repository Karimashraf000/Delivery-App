import 'package:flutter/material.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  Widget orderVoucherItem({required String name, required int number}) {
    return Column(
      children: [
        Text(
          number.toString(),
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).primaryColor,
          ),
        ),
        Text(name, style: const TextStyle(fontSize: 18)),
      ],
    );
  }

  Widget itemTappedTile({
    required String title,
    String? subtitle,
    required IconData icon,
  }) {
    return ListTile(
      title: Text(title),
      leading: Icon(icon, size: 35, color: Theme.of(context).primaryColor),
      onTap: () => debugPrint('$title clicked!'),
      subtitle: subtitle != null ? Text(subtitle) : null,
      trailing: Icon(
        Icons.chevron_right,
        size: 25,
        color: Theme.of(context).primaryColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Container(
            height: 250,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                image: AssetImage('assets/images/burger-banner2.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 16.0),
          Text(
            'Seif',
            style: TextTheme.of(context).titleLarge!.copyWith(
              fontWeight: FontWeight.bold,
              fontFamily: 'OpenSans',
            ),
          ),
          const SizedBox(height: 16.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              orderVoucherItem(name: 'Orders', number: 15),
              orderVoucherItem(name: 'Vouchers', number: 4),
            ],
          ),
          const SizedBox(height: 24.0),
          const Divider(thickness: 2, indent: 20, endIndent: 20),
          itemTappedTile(title: 'Past Orders', icon: Icons.shopping_cart),
          const Divider(thickness: 2, indent: 20, endIndent: 20),
          itemTappedTile(
            title: 'Available Vouchers',
            icon: Icons.card_giftcard,
          ),
          const Divider(thickness: 2, indent: 20, endIndent: 20),
        ],
      ),
    );
  }
}
