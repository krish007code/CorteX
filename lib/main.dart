import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CorteX - Your Digital Security Guardian',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121212),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    
    // Initialize animation controller
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    // Create fade animation for loading indicator
    _fadeAnimation = Tween<double>(
      begin: 0.3,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );

    // Start the fade animation
    _controller.repeat(reverse: true);

    // Navigate to HomePage after 2 seconds
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomePage()),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF2A3441), // Medium-dark greyish-blue
              Color(0xFF1A1F2E), // Darker greyish-blue
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // CorteX Logo
              const Text(
                'CorteX',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 40),
              // Loading Animation with fade effect
              FadeTransition(
                opacity: _fadeAnimation,
                child: const SizedBox(
                  width: 40,
                  height: 40,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NewsPage extends StatelessWidget {
  const NewsPage({super.key});

  // Hard-coded data-breach news items
  static final List<Map<String, String>> _newsItems = [
    {
      'title': 'Major Healthcare Provider Suffers Massive Data Breach',
      'snippet': 'Over 2.3 million patient records exposed in sophisticated cyberattack targeting medical database systems.',
      'date': 'January 15, 2024',
      'source': 'Cybersecurity News',
      'details': '''A major healthcare provider has confirmed a massive data breach that exposed the personal and medical information of over 2.3 million patients. The breach, which was discovered last week, involved unauthorized access to the company's patient database systems.

The compromised data includes names, addresses, Social Security numbers, medical record numbers, and in some cases, detailed medical histories and treatment information. The healthcare provider has notified affected patients and is offering free credit monitoring and identity theft protection services.

Cybersecurity experts believe the attack was part of a larger campaign targeting healthcare organizations, which are particularly vulnerable due to the high value of medical data on the dark web. The incident highlights the critical need for enhanced security measures in the healthcare sector.

The company has engaged forensic investigators and is working with law enforcement to identify the perpetrators. They have also implemented additional security measures to prevent future breaches.'''
    },
    {
      'title': 'Social Media Platform Breach Exposes 500M User Accounts',
      'snippet': 'Personal information from millions of users leaked online, including email addresses and phone numbers.',
      'date': 'January 8, 2024',
      'source': 'Tech Security Report',
      'details': '''A popular social media platform has disclosed a significant data breach affecting approximately 500 million user accounts. The breach exposed email addresses, phone numbers, and in some cases, profile information that users had set to private.

The data was discovered being sold on underground forums, with security researchers confirming the authenticity of the leaked information. The platform has reset passwords for all affected accounts and is urging users to enable two-factor authentication.

This incident marks one of the largest social media breaches in recent history and raises serious concerns about data privacy and platform security. Users are advised to review their privacy settings and be cautious of potential phishing attempts using their leaked information.

The company has launched an internal investigation and is cooperating with data protection authorities. They have also committed to implementing stronger encryption and access controls.'''
    },
    {
      'title': 'Financial Institution Hit by Ransomware Attack',
      'snippet': 'Banking services disrupted as cybercriminals encrypt critical systems and demand payment.',
      'date': 'January 3, 2024',
      'source': 'Financial Security Alert',
      'details': '''A regional financial institution has fallen victim to a sophisticated ransomware attack that encrypted critical banking systems and disrupted services for thousands of customers. The attackers gained access through a phishing email that compromised an employee's credentials.

The ransomware encrypted customer databases, transaction records, and internal systems, making normal operations impossible. While customer funds appear to be secure, the attack has prevented customers from accessing online banking services and processing transactions.

The institution has refused to pay the ransom and is working with cybersecurity experts to restore systems from backups. However, the recovery process is expected to take several days, during which customers may experience limited banking services.

This attack highlights the growing threat of ransomware targeting financial institutions and the importance of employee cybersecurity training. The institution has committed to enhancing its security infrastructure and implementing more robust backup and recovery procedures.'''
    },
    {
      'title': 'E-commerce Giant Reports Customer Data Theft',
      'snippet': 'Hackers steal payment information and personal details from millions of online shoppers.',
      'date': 'December 28, 2023',
      'source': 'E-Commerce Security',
      'details': '''A major e-commerce platform has announced that hackers successfully infiltrated their payment processing system and stole customer payment information, including credit card numbers, billing addresses, and purchase histories.

The breach affected customers who made purchases between November and December 2023, with an estimated 3.5 million accounts compromised. The stolen data is being sold on dark web marketplaces, putting affected customers at risk of identity theft and fraudulent charges.

The company discovered the breach during a routine security audit and immediately shut down the compromised systems. They have notified affected customers and are working with payment processors to monitor for fraudulent activity.

Security experts have criticized the company for not detecting the breach sooner, noting that the attackers had access to the system for several weeks before discovery. The incident serves as a reminder of the importance of continuous security monitoring and rapid threat detection in e-commerce platforms.'''
    },
    {
      'title': 'Government Agency Database Compromised in State-Sponsored Attack',
      'snippet': 'Sensitive government employee information accessed by foreign actors in sophisticated cyber espionage operation.',
      'date': 'December 20, 2023',
      'source': 'Government Security Bulletin',
      'details': '''A government agency has confirmed that its employee database was compromised in what appears to be a state-sponsored cyber espionage operation. The attack, which lasted for several months before detection, exposed personal information of current and former government employees.

The compromised data includes names, employee IDs, security clearance levels, and in some cases, contact information and employment histories. While classified information was not accessed, the breach raises serious national security concerns.

Intelligence agencies are investigating the attack and have identified several foreign state actors as potential perpetrators. The incident has prompted a comprehensive review of government cybersecurity practices and the implementation of enhanced security measures across all federal agencies.

The breach highlights the ongoing threat of state-sponsored cyberattacks targeting government institutions and the need for constant vigilance and advanced threat detection capabilities. Affected employees have been notified and are being provided with identity protection services.'''
    },
    {
      'title': 'Cloud Storage Provider Breach Affects Enterprise Clients',
      'snippet': 'Multiple businesses impacted as cloud storage service suffers security incident exposing corporate data.',
      'date': 'December 12, 2023',
      'source': 'Enterprise Security News',
      'details': '''A leading cloud storage provider has disclosed a security breach that exposed data belonging to hundreds of enterprise clients. The incident, which was caused by a misconfigured access control system, allowed unauthorized users to access and download sensitive corporate files.

The breach affected companies across various industries, including technology, finance, and healthcare. Exposed data includes internal documents, customer information, and in some cases, proprietary business information and trade secrets.

The cloud provider has fixed the configuration issue and is working with affected clients to assess the scope of data exposure. They have also implemented additional security controls and are conducting a comprehensive security audit of their systems.

This incident underscores the risks associated with cloud storage and the importance of proper access control configuration. Enterprise clients are being advised to review their cloud security settings and implement additional encryption and access monitoring measures.'''
    },
  ];

  void _showNewsDetails(BuildContext context, Map<String, String> newsItem) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: const BoxDecoration(
          color: Color(0xFF1E1E1E),
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            // Handle bar
            Container(
              margin: const EdgeInsets.only(top: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade700,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            // Header
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          newsItem['title']!,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(Icons.calendar_today, size: 14, color: Colors.grey.shade400),
                            const SizedBox(width: 4),
                            Text(
                              newsItem['date']!,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade400,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Icon(Icons.source, size: 14, color: Colors.grey.shade400),
                            const SizedBox(width: 4),
                            Text(
                              newsItem['source']!,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade400,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            const Divider(color: Color(0xFF2A2A2A), height: 1),
            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Text(
                  newsItem['details']!,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey.shade300,
                    height: 1.6,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(20),
              child: const Row(
                children: [
                  Icon(
                    Icons.newspaper,
                    color: Color(0xFF3B82F6),
                    size: 28,
                  ),
                  SizedBox(width: 12),
                  Text(
                    'Data Breach News',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            // News List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _newsItems.length,
                itemBuilder: (context, index) {
                  final newsItem = _newsItems[index];
                  return GestureDetector(
                    onTap: () => _showNewsDetails(context, newsItem),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E1E1E),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.grey.shade800.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title
                          Text(
                            newsItem['title']!,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 12),
                          // Snippet
                          Text(
                            newsItem['snippet']!,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade300,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 12),
                          // Date and Source
                          Row(
                            children: [
                              Icon(Icons.calendar_today, size: 14, color: Colors.grey.shade500),
                              const SizedBox(width: 6),
                              Text(
                                newsItem['date']!,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade500,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Icon(Icons.source, size: 14, color: Colors.grey.shade500),
                              const SizedBox(width: 6),
                              Text(
                                newsItem['source']!,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade500,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          // Tap indicator
                          Row(
                            children: [
                              Text(
                                'Tap to read full article',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: const Color(0xFF3B82F6),
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Icon(
                                Icons.arrow_forward_ios,
                                size: 12,
                                color: const Color(0xFF3B82F6),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  String _emailBreachResult = "";
  bool _isEmailBreachLoading = false;
  bool _showTextSelectionMenu = false;
  bool _showSummaryTypeMenu = false;

  // Demo controls
  Future<void> _simulateTextSelection() async {
    setState(() {
      _showTextSelectionMenu = true;
    });
  }

  Future<void> _simulateFakeUrl() async {
    setState(() {
      _isEmailBreachLoading = true;
    });

    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const DangerousSiteWarningPage(),
        ),
      );
      setState(() {
        _isEmailBreachLoading = false;
      });
    }
  }

  Future<void> _simulateDataBreach() async {
    setState(() {
      _isEmailBreachLoading = true;
      _emailBreachResult = "";
    });

    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() {
        _isEmailBreachLoading = false;
        _emailBreachResult = "DANGER: Found in 5 breaches";
      });
    }
  }

  void _onCorteXButtonPressed() {
    setState(() {
      _showTextSelectionMenu = false;
      _showSummaryTypeMenu = true;
    });
  }

  void _onSummaryTypeSelected(String type) {
    setState(() {
      _showSummaryTypeMenu = false;
    });

    // Navigate to summary result (you can customize this)
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SummaryResultPage(summaryType: type),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              // Main Content Area - shows different content based on selected index
              Expanded(
                child: _selectedIndex == 1
                    ? const NewsPage()
                    : _buildHomeContent(),
              ),

              // Bottom Navigation Bar
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF1E1E1E),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: SafeArea(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildNavItem(Icons.home, 'Home', 0),
                      _buildNavItem(Icons.newspaper, 'News', 1),
                      _buildNavItem(Icons.description, 'Terms', 2),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Text Selection Menu Overlay (only show on home page)
          if (_selectedIndex == 0 && _showTextSelectionMenu)
            Positioned.fill(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _showTextSelectionMenu = false;
                  });
                },
                child: Container(
                  color: Colors.black54,
                  child: Center(
                    child: _buildTextSelectionMenu(),
                  ),
                ),
              ),
            ),

          // Summary Type Menu Overlay (only show on home page)
          if (_selectedIndex == 0 && _showSummaryTypeMenu)
            Positioned.fill(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _showSummaryTypeMenu = false;
                  });
                },
                child: Container(
                  color: Colors.black54,
                  child: Center(
                    child: _buildSummaryTypeMenu(),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildHomeContent() {
    return Column(
      children: [
        // Header Section
        Container(
          padding: const EdgeInsets.only(top: 60, bottom: 30),
          child: Column(
            children: [
              const Text(
                'CorteX',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF3B82F6), // Bright blue
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Your Digital Security Guardian',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade400,
                ),
              ),
            ],
          ),
        ),

        // Teacher Demo Controls
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E1E),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.indigo.shade700, width: 2),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.school, color: Colors.indigo.shade300, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Teacher Demo Controls',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo.shade300,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildDemoButton(
                    'Simulate Text Selection',
                    Icons.text_fields,
                    _simulateTextSelection,
                  ),
                  _buildDemoButton(
                    'Simulate Fake URL',
                    Icons.dangerous,
                    _simulateFakeUrl,
                  ),
                  _buildDemoButton(
                    'Simulate Data Breach',
                    Icons.warning,
                    _simulateDataBreach,
                  ),
                ],
              ),
            ],
          ),
        ),

        // Main Content
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // URL Security Checker Card
                _buildSecurityCard(
                  icon: Icons.language,
                  title: 'URL Security Checker',
                  subtitle: 'Real-time phishing detection',
                  placeholder: 'Tap to check URL security',
                  onTap: () {
                    // Could navigate to URL checker screen
                  },
                ),
                const SizedBox(height: 16),

                // Data Breach Scanner Card
                _buildSecurityCard(
                  icon: Icons.email,
                  title: 'Data Breach Scanner',
                  subtitle: 'Check if your email is compromised',
                  placeholder: 'Tap to check email breaches',
                  onTap: _simulateDataBreach,
                  isLoading: _isEmailBreachLoading,
                  result: _emailBreachResult,
                ),
                const SizedBox(height: 16),

                // How CorteX Protects You Card
                _buildProtectionCard(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDemoButton(String label, IconData icon, VoidCallback onPressed) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 16),
      label: Text(label, style: const TextStyle(fontSize: 12)),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.indigo.shade700,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  Widget _buildSecurityCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required String placeholder,
    required VoidCallback onTap,
    bool isLoading = false,
    String result = "",
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: const Color(0xFF3B82F6), size: 24),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade400,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF2A2A2A),
                borderRadius: BorderRadius.circular(8),
              ),
              child: isLoading
                  ? const Center(
                      child: SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    )
                  : Text(
                      result.isEmpty ? placeholder : result,
                      style: TextStyle(
                        fontSize: 14,
                        color: result.contains('DANGER')
                            ? Colors.red.shade400
                            : Colors.grey.shade400,
                        fontWeight: result.contains('DANGER')
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProtectionCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.shield, color: Color(0xFF3B82F6), size: 24),
              const SizedBox(width: 12),
              const Text(
                'How CorteX Protects You',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildProtectionItem(
              'Real-time threat detection across all your browsing activities'),
          const SizedBox(height: 12),
          _buildProtectionItem(
              'Advanced AI algorithms to identify phishing attempts'),
          const SizedBox(height: 12),
          _buildProtectionItem(
              'Continuous monitoring of data breach databases'),
          const SizedBox(height: 12),
          _buildProtectionItem(
              'Instant alerts when your information is at risk'),
        ],
      ),
    );
  }

  Widget _buildProtectionItem(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.check_circle, color: Colors.green.shade400, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade300,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected
                  ? const Color(0xFF3B82F6)
                  : Colors.grey.shade600,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: isSelected
                    ? const Color(0xFF3B82F6)
                    : Colors.grey.shade600,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextSelectionMenu() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 40),
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildMenuButton('Copy', Icons.copy),
          _buildMenuButton('Select All', Icons.select_all),
          _buildMenuButton('Share', Icons.share),
          const Divider(height: 1, color: Color(0xFF3A3A3A)),
          _buildMenuButton('CorteX', Icons.summarize, isHighlighted: true),
        ],
      ),
    );
  }

  Widget _buildMenuButton(String label, IconData icon, {bool isHighlighted = false}) {
    return InkWell(
      onTap: isHighlighted ? _onCorteXButtonPressed : null,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        color: isHighlighted ? Colors.indigo.shade800 : Colors.transparent,
        child: Row(
          children: [
            Icon(
              icon,
              color: isHighlighted
                  ? Colors.white
                  : Colors.grey.shade300,
              size: 20,
            ),
            const SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: isHighlighted
                    ? Colors.white
                    : Colors.grey.shade300,
                fontWeight: isHighlighted
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryTypeMenu() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 40),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Summary Type',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          _buildSummaryTypeButton('Short', 'Quick overview'),
          const SizedBox(height: 8),
          _buildSummaryTypeButton('Long', 'Detailed breakdown'),
          const SizedBox(height: 8),
          _buildSummaryTypeButton('Legality', 'Legal implications'),
        ],
      ),
    );
  }

  Widget _buildSummaryTypeButton(String title, String subtitle) {
    return InkWell(
      onTap: () => _onSummaryTypeSelected(title),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.indigo.shade700),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DangerousSiteWarningPage extends StatelessWidget {
  const DangerousSiteWarningPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red.shade900,
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.warning_rounded,
                size: 80,
                color: Colors.red.shade100,
              ),
              const SizedBox(height: 24),
              const Text(
                'DANGEROUS SITE',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red.shade800,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      'This website has been flagged as potentially dangerous by CorteX security.',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.red.shade100,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'WARNING: Phishing detected\nMalware risk: High\nRecommended action: Do not proceed',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.red.shade200,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.red.shade900,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Go Back',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SummaryResultPage extends StatefulWidget {
  final String summaryType;

  const SummaryResultPage({super.key, required this.summaryType});

  @override
  State<SummaryResultPage> createState() => _SummaryResultPageState();
}

class _SummaryResultPageState extends State<SummaryResultPage> {
  bool _isLoading = true;
  String _summary = "";

  @override
  void initState() {
    super.initState();
    _loadSummary();
  }

  Future<void> _loadSummary() async {
    // Simulate loading
    await Future.delayed(const Duration(seconds: 2));

    // Generate fake summary based on type
    setState(() {
      _isLoading = false;
      switch (widget.summaryType) {
        case 'Short':
          _summary = '''• Quick overview of key points
• Main terms highlighted
• Essential information only
• Perfect for quick review''';
          break;
        case 'Long':
          _summary = '''• Detailed breakdown of all sections
• Comprehensive analysis of terms
• In-depth explanation of clauses
• Full context provided
• Recommendations included''';
          break;
        case 'Legality':
          _summary = '''• Legal implications explained
• Rights and obligations outlined
• Potential risks identified
• Regulatory compliance noted
• Jurisdiction and governing law''';
          break;
        default:
          _summary = 'Summary generated successfully.';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF121212),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          '${widget.summaryType} Summary',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        child: _isLoading
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E1E1E),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: SelectableText(
                  _summary,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    height: 1.6,
                  ),
                ),
              ),
      ),
    );
  }
}