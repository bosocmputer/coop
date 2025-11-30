import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../widgets/profile_header.dart';
import '../widgets/quick_actions.dart';
import '../widgets/wallet_cards.dart';
import '../widgets/financial_services_section.dart';
import '../widgets/other_services_section.dart';
import 'history_tab.dart';
import 'coop_stock_tab.dart';

class CoopHomePage extends StatefulWidget {
  const CoopHomePage({super.key});

  @override
  State<CoopHomePage> createState() => _CoopHomePageState();
}

class _CoopHomePageState extends State<CoopHomePage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    Widget currentPage;
    switch (_currentIndex) {
      case 0:
        currentPage = _buildHomePage();
        break;
      case 1:
        currentPage = const HistoryTab();
        break;
      case 2:
        currentPage = const CoopStockTab();
        break;
      default:
        currentPage = _buildHomePage();
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: currentPage,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: AppColors.mainBlue,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'ประวัติ'),
        ],
      ),
    );
  }

  Widget _buildHomePage() {
    return Column(
      children: [
        const ProfileHeader(),
        const QuickActions(),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const WalletCards(),
                const SizedBox(height: 8),
                const FinancialServicesSection(),
                const SizedBox(height: 8),
                const OtherServicesSection(),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
