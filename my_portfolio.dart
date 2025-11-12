import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

// Theme Provider for State Management
class ThemeProvider with ChangeNotifier {
  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  ThemeData get currentTheme => _isDarkMode ? _darkTheme : _lightTheme;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  static final ThemeData _lightTheme = ThemeData(
    primarySwatch: Colors.blue,
    brightness: Brightness.light,
    fontFamily: 'Roboto',
  );

  static final ThemeData _darkTheme = ThemeData(
    primarySwatch: Colors.blue,
    brightness: Brightness.dark,
    fontFamily: 'Roboto',
  );
}

// Main App
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'Revanth Kumar Portfolio',
          theme: themeProvider.currentTheme,
          debugShowCheckedModeBanner: false,
          initialRoute: '/',
          routes: {
            '/': (context) => const HomeScreen(),
            '/experience': (context) => const ExperienceScreen(),
            '/skills': (context) => const SkillsScreen(),
            '/education': (context) => const EducationScreen(),
            '/contact': (context) => const ContactScreen(),
            '/contact-form': (context) => const ContactFormScreen(),
          },
        );
      },
    );
  }
}

// Custom Animated Container Widget
class AnimatedContainerWidget extends StatefulWidget {
  final Widget child;
  final Duration duration;

  const AnimatedContainerWidget({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 500),
  });

  @override
  State<AnimatedContainerWidget> createState() => _AnimatedContainerWidgetState();
}

class _AnimatedContainerWidgetState extends State<AnimatedContainerWidget> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );
    
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: widget.child,
      ),
    );
  }
}

// Profile Card Custom Widget
class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'SUMMARY',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'AI & Research Engineer in training with a strong foundation in Python, Deep Learning, and Applied AI Systems. '
              'Experienced in building LLM-based agents, retrieval pipelines, and automation frameworks. '
              'Skilled at translating theoretical models into efficient, scalable implementations.',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildChip('LLM Agents'),
                _buildChip('RAG Systems'),
                _buildChip('AI Automation'),
                _buildChip('Deep Learning'),
                _buildChip('Generative AI'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChip(String label) {
    return Chip(
      label: Text(label),
      // Fix: Replaced .withOpacity(0.1) with .withAlpha((255 * 0.1).round())
      backgroundColor: Colors.blue.withAlpha((255 * 0.1).round()), // Alpha value for 0.1 opacity
      labelStyle: const TextStyle(fontSize: 12),
    );
  }
}

// Home Screen
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final size = MediaQuery.of(context).size;
    final isLargeScreen = size.width > 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Revanth Kumar S'),
        actions: [
          IconButton(
            icon: Icon(themeProvider.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: () {
              themeProvider.toggleTheme();
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(isLargeScreen ? 32.0 : 16.0),
          child: Column(
            children: [
              // Header Section with Animation
              SlideTransition(
                position: _slideAnimation,
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: isLargeScreen ? 80 : 60,
                        backgroundColor: Colors.blue.shade100,
                        child: Icon(
                          Icons.person,
                          size: isLargeScreen ? 80 : 60,
                          color: Colors.blue,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'REVANTH KUMAR SUDIKONDA',
                        style: TextStyle(
                          fontSize: isLargeScreen ? 32 : 24,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        'AI & Research Engineer',
                        style: TextStyle(
                          fontSize: isLargeScreen ? 20 : 16,
                          color: Colors.blue,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // Profile Card with Animation
              AnimatedContainerWidget(
                child: const ProfileCard(),
              ),

              const SizedBox(height: 24),

              // Navigation Grid
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: isLargeScreen ? 3 : 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  _buildNavigationCard(
                    context,
                    Icons.work,
                    'Experience',
                    Colors.orange,
                    '/experience',
                  ),
                  _buildNavigationCard(
                    context,
                    Icons.code,
                    'Skills',
                    Colors.green,
                    '/skills',
                  ),
                  _buildNavigationCard(
                    context,
                    Icons.school,
                    'Education',
                    Colors.purple,
                    '/education',
                  ),
                  _buildNavigationCard(
                    context,
                    Icons.contact_page,
                    'Contact',
                    Colors.red,
                    '/contact',
                  ),
                  _buildNavigationCard(
                    context,
                    Icons.email,
                    'Get in Touch',
                    Colors.teal,
                    '/contact-form',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavigationCard(BuildContext context, IconData icon, String title, 
      Color color, String route) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(context, route);
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: color),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Experience Screen
class ExperienceScreen extends StatelessWidget {
  const ExperienceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isLargeScreen = size.width > 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Work Experience'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isLargeScreen ? 32 : 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AnimatedContainerWidget(
              child: Text(
                'Professional Experience',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 24),
            
            _buildExperienceItem(
              context,
              'Freelance AI/ML & Automation Engineer',
              'Remote',
              'Jun 2025 – Present',
              [
                'Built LLM-powered AI agents for summarization, transcription, and response generation',
                'Implemented RAG-based pipelines using LangChain, embeddings, and ChromaDB',
                'Designed Microsoft 365 automation suite integrating Graph APIs and PowerShell',
                'Applied continuous evaluation loops for performance tuning'
              ],
            ),
            
            const SizedBox(height: 24),
            
            _buildExperienceItem(
              context,
              'AI/ML Intern — Bharat Dynamics Limited',
              'Hyderabad',
              'Jun 2025 – Aug 2025',
              [
                'Developed LLM-based retrieval system using MOSDAC datasets',
                'Designed scrapers and preprocessing pipelines for unstructured data',
                'Deployed and tested retrieval-augmented generation (RAG) flow',
                'Worked on aerospace knowledge management systems'
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExperienceItem(BuildContext context, String title, String location, 
      String duration, List<String> points) {
    return AnimatedContainerWidget(
      child: Card(
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    duration,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
              Text(
                location,
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 12),
              ...points.map((point) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.circle, size: 8),
                    const SizedBox(width: 8),
                    Expanded(child: Text(point)),
                  ],
                ),
              )),
            ],
          ),
        ),
      ),
    );
  }
}

// Skills Screen
class SkillsScreen extends StatelessWidget {
  const SkillsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isLargeScreen = size.width > 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Technical Skills'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isLargeScreen ? 32 : 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AnimatedContainerWidget(
              child: Text(
                'Technical Skills',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 24),
            
            _buildSkillCategory(
              context,
              'Programming Languages',
              ['Python', 'JavaScript (TypeScript)', 'SQL', 'PowerShell', 'Bash'],
            ),
            
            _buildSkillCategory(
              context,
              'AI/ML Frameworks',
              ['PyTorch', 'TensorFlow', 'Hugging Face', 'LangChain', 'Grog', 'Transformers'],
            ),
            
            _buildSkillCategory(
              context,
              'Libraries & Tools',
              ['NumPy', 'Pandas', 'Scikit-learn', 'Jupyter', 'Git', 'VS Code'],
            ),
            
            _buildSkillCategory(
              context,
              'Deep Learning',
              ['CNNs', 'RNNs', 'Transformers', 'RAG', 'Generative AI', 'Foundation Models'],
            ),
            
            _buildSkillCategory(
              context,
              'Cloud & DevOps',
              ['Docker', 'Render', 'Supabase', 'Vercel', 'Azure AD', 'Microsoft Graph'],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSkillCategory(BuildContext context, String category, List<String> skills) {
    return AnimatedContainerWidget(
      child: Card(
        elevation: 4,
        margin: const EdgeInsets.only(bottom: 16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                category,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: skills.map((skill) => Chip(
                  label: Text(skill),
                  // Fix: Replaced .withOpacity(0.1) with .withAlpha((255 * 0.1).round())
                  backgroundColor: Colors.blue.withAlpha((255 * 0.1).round()), // Alpha value for 0.1 opacity
                )).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Education Screen
class EducationScreen extends StatelessWidget {
  const EducationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isLargeScreen = size.width > 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Education'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isLargeScreen ? 32 : 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AnimatedContainerWidget(
              child: Text(
                'Education',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 32),
            
            AnimatedContainerWidget(
              child: Card(
                elevation: 8,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.school, size: 40, color: Colors.blue),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Vignan's Institute of Information Technology",
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'B.Tech in Computer Science and Engineering',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                          const SizedBox(width: 8),
                          const Text('Aug 2023 - May 2027'),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.star, size: 16, color: Colors.orange),
                          const SizedBox(width: 8),
                          const Text('Artificial Intelligence Specialization'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 32),
            
            const AnimatedContainerWidget(
              child: Text(
                'Research & Learning Interests',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),
            
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _buildInterestChip('Agentic AI Systems'),
                _buildInterestChip('Foundation Models'),
                _buildInterestChip('Generative AI Safety'),
                _buildInterestChip('RAG & Retrieval Systems'),
                _buildInterestChip('AI for IT Automation'),
                _buildInterestChip('Hybrid Cloud Applications'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInterestChip(String interest) {
    return Chip(
      label: Text(interest),
      // Fix: Replaced .withOpacity(0.1) with .withAlpha((255 * 0.1).round())
      backgroundColor: Colors.purple.withAlpha((255 * 0.1).round()), // Alpha value for 0.1 opacity
      labelStyle: const TextStyle(color: Colors.purple),
    );
  }
}

// Contact Screen
class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isLargeScreen = size.width > 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact Information'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isLargeScreen ? 32 : 16),
        child: Column(
          children: [
            const AnimatedContainerWidget(
              child: CircleAvatar(
                radius: 60,
                backgroundColor: Colors.blue,
                child: Icon(
                  Icons.person,
                  size: 60,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            AnimatedContainerWidget(
              child: Card(
                elevation: 8,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      _buildContactItem(
                        Icons.location_on,
                        'Address',
                        'Duvvada, Visakhapatnam, Andhra Pradesh',
                      ),
                      const SizedBox(height: 16),
                      _buildContactItem(
                        Icons.phone,
                        'Phone',
                        '+91 8106037155',
                      ),
                      const SizedBox(height: 16),
                      _buildContactItem(
                        Icons.email,
                        'Email',
                        'sudikondarevanthkumar@gmail.com',
                      ),
                      const SizedBox(height: 16),
                      _buildContactItem(
                        Icons.link,
                        'LinkedIn',
                        'linkedin.com/in/revanth-kumar-sudikonda',
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 32),
            
            AnimatedContainerWidget(
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/contact-form');
                },
                icon: const Icon(Icons.message),
                label: const Text('Send Message'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactItem(IconData icon, String title, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.blue),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(height: 4),
              Text(value),
            ],
          ),
        ),
      ],
    );
  }
}

// Contact Form Screen with Validation
class ContactFormScreen extends StatefulWidget {
  const ContactFormScreen({super.key});

  @override
  State<ContactFormScreen> createState() => _ContactFormScreenState();
}

class _ContactFormScreenState extends State<ContactFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _subjectController = TextEditingController();
  final _messageController = TextEditingController();

  String? _nameError;
  String? _emailError;
  String? _subjectError;
  String? _messageError;

  void _validateForm() {
    setState(() {
      _nameError = _nameController.text.isEmpty ? 'Name is required' : null;
      _emailError = _emailController.text.isEmpty ? 'Email is required' : 
                   (!_emailController.text.contains('@') ? 'Enter a valid email' : null);
      _subjectError = _subjectController.text.isEmpty ? 'Subject is required' : null;
      _messageError = _messageController.text.isEmpty ? 'Message is required' : null;
    });

    if (_nameError == null && _emailError == null && _subjectError == null && _messageError == null) {
      _showSuccessDialog();
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Success!'),
        content: const Text('Your message has been sent successfully.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _clearForm();
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _clearForm() {
    _nameController.clear();
    _emailController.clear();
    _subjectController.clear();
    _messageController.clear();
    setState(() {
      _nameError = _emailError = _subjectError = _messageError = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact Form'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const AnimatedContainerWidget(
                child: Text(
                  'Get In Touch',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 24),
              
              AnimatedContainerWidget(
                child: TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: 'Full Name',
                    prefixIcon: const Icon(Icons.person),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    errorText: _nameError,
                  ),
                ),
              ),
              
              const SizedBox(height: 16),
              
              AnimatedContainerWidget(
                child: TextFormField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    labelText: 'Email Address',
                    prefixIcon: const Icon(Icons.email),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    errorText: _emailError,
                  ),
                  keyboardType: TextInputType.emailAddress,
                ),
              ),
              
              const SizedBox(height: 16),
              
              AnimatedContainerWidget(
                child: TextFormField(
                  controller: _subjectController,
                  decoration: InputDecoration(
                    labelText: 'Subject',
                    prefixIcon: const Icon(Icons.subject),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    errorText: _subjectError,
                  ),
                ),
              ),
              
              const SizedBox(height: 16),
              
              AnimatedContainerWidget(
                child: TextFormField(
                  controller: _messageController,
                  decoration: InputDecoration(
                    labelText: 'Message',
                    alignLabelWithHint: true,
                    prefixIcon: const Icon(Icons.message),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    errorText: _messageError,
                  ),
                  maxLines: 5,
                ),
              ),
              
              const SizedBox(height: 32),
              
              AnimatedContainerWidget(
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _validateForm,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: const Text('Send Message'),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _clearForm,
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: const Text('Clear Form'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }
}
