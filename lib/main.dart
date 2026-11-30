import 'package:flutter/material.dart';

void main() {
  runApp(const PageStorageKeyDemoApp());
}

class PageStorageKeyDemoApp extends StatelessWidget {
  const PageStorageKeyDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PageStorageKey',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color.fromARGB(255, 90, 123, 230),
      ),
      home: const LessonsAndTasksScreen(),
    );
  }
}

class LessonsAndTasksScreen extends StatefulWidget {
  const LessonsAndTasksScreen({super.key});

  @override
  State<LessonsAndTasksScreen> createState() => _LessonsAndTasksScreenState();
}

class _LessonsAndTasksScreenState extends State<LessonsAndTasksScreen> {
  int _selectedTab = 0; // 0 = Уроки, 1 = Задания

  final List<String> _lessons = List.generate(14, (i) => 'Урок ${i + 1}');
  final List<String> _tasks = List.generate(14, (i) => 'Задание ${i + 1}');

  // PageStorageBucket сохраняет позицию скролла для каждого виджета с PageStorageKey
  final PageStorageBucket _bucket = PageStorageBucket();

  @override
  Widget build(BuildContext context) {
    const accentBlue = Color.fromARGB(255, 90, 123, 230);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFDFBFF), Color(0xFFF3ECFF)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 8),
              // Верхняя панель с кнопкой назад и заголовком
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.maybePop(context),
                      icon: const Icon(Icons.chevron_left, size: 28),
                    ),
                    const Expanded(
                      child: Text(
                        'PageStorageKey',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Переключатель вкладок «Уроки» / «Задания»
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _TabPill(
                    title: 'Уроки',
                    isSelected: _selectedTab == 0,
                    activeColor: const Color.fromARGB(255, 90, 123, 230),
                    onTap: () => setState(() => _selectedTab = 0),
                  ),
                  const SizedBox(width: 16),
                  _TabPill(
                    title: 'Задания',
                    isSelected: _selectedTab == 1,
                    activeColor: const Color.fromARGB(255, 90, 123, 230),
                    onTap: () => setState(() => _selectedTab = 1),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Список с сохранением позиции прокрутки через PageStorageKey
              Expanded(
                child: PageStorage(
                  bucket: _bucket,
                  child: _selectedTab == 0
                      ? _ItemsListView(
                          storageKey: const PageStorageKey('lessons_list'),
                          items: _lessons,
                          icon: Icons.menu_book_outlined,
                          iconColor: const Color.fromARGB(255, 90, 123, 230),
                        )
                      : _ItemsListView(
                          storageKey: const PageStorageKey('tasks_list'),
                          items: _tasks,
                          icon: Icons.assignment_outlined,
                          iconColor: const Color.fromARGB(255, 90, 123, 230),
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

class _TabPill extends StatelessWidget {
  final String title;
  final bool isSelected;
  final Color activeColor;
  final VoidCallback onTap;

  const _TabPill({
    required this.title,
    required this.isSelected,
    required this.activeColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? activeColor : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 15,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            color: isSelected ? Colors.white : const Color(0xFF6B6575),
          ),
        ),
      ),
    );
  }
}

class _ItemsListView extends StatelessWidget {
  final PageStorageKey<String> storageKey;
  final List<String> items;
  final IconData icon;
  final Color iconColor;

  const _ItemsListView({
    required this.storageKey,
    required this.items,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      key: storageKey,
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: const Color.fromARGB(
                  255,
                  90,
                  123,
                  230,
                ).withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(icon, color: iconColor, size: 22),
              const SizedBox(width: 14),
              Text(
                items[index],
                style: const TextStyle(fontSize: 15, color: Color(0xFF1F1B24)),
              ),
            ],
          ),
        );
      },
    );
  }
}
