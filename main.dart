import 'package:flutter/material.dart';

void main() {
  runApp(const ToDoApp());
}

// ==========================================
// TEMA & WARNA UTAMA (Diperbarui sesuai Palet)
// ==========================================
class AppColors {
  static const Color primary = Color(0xFF565449); // Olive Drab
  static const Color primaryLight = Color(0xFFD8CFBC); // Bone
  static const Color textDark = Color(0xFF11120D); // Smoky Black
  static const Color textGrey =
      Color(0xFF565449); // Olive Drab (sebagai secondary text)
  static const Color background = Color(0xFFFFFBF4); // Floral White
}

// ==========================================
// MODEL DATA
// ==========================================
class TaskModel {
  final String title;
  final String subtitle;
  final String time;
  final IconData icon;
  final Color iconColor;
  bool isDone;

  TaskModel({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.icon,
    required this.iconColor,
    this.isDone = false,
  });
}

// ==========================================
// MAIN APP
// ==========================================
class ToDoApp extends StatelessWidget {
  const ToDoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'To Do List App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.background,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
      ),
      home: const WelcomeScreen(),
    );
  }
}

// ==========================================
// 1. SPLASH / WELCOME SCREEN
// ==========================================
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          AppColors.background, // Diubah agar menyatu dengan Floral White
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(),
                Container(
                  height: 250,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Icon(
                    Icons.calendar_month_rounded,
                    size: 110,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 48),
                const Text(
                  "To Do List",
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -1.0,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  "Catat, kelola, dan selesaikan\nkegiatan harianmu dengan lebih\nmudah dan terorganisir.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textGrey,
                    height: 1.6,
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  height: 58,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const MainScreen()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Let's Start",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5,
                          ),
                        ),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward_rounded,
                            color: Colors.white, size: 22),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ==========================================
// NAVIGASI BAWAH & STATE MANAGEMENT
// ==========================================
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  List<TaskModel> tasks = [
    TaskModel(
        title: "Masak Soto Betawi",
        subtitle: "Siapkan bahan dan kuah santan",
        time: "09:00",
        icon: Icons.soup_kitchen_rounded,
        iconColor: Colors.orange,
        isDone: true),
    TaskModel(
        title: "Buat Ayam Bakar Madu",
        subtitle: "Marinasi ayam dan siapkan bumbu",
        time: "11:30",
        icon: Icons.outdoor_grill_rounded,
        iconColor: Colors.brown,
        isDone: true),
    TaskModel(
        title: "Kerjakan Project",
        subtitle: "Menyelesaikan fitur aplikasi",
        time: "13:00",
        icon: Icons.laptop_mac_rounded,
        iconColor: AppColors.primary,
        isDone: false),
    TaskModel(
        title: "Belanja Kebutuhan",
        subtitle: "Membeli kebutuhan rumah",
        time: "16:00",
        icon: Icons.shopping_cart_rounded,
        iconColor: AppColors.primary,
        isDone: false),
  ];

  void _onItemTapped(int index) => setState(() => _selectedIndex = index);
  void _goToHome() => setState(() => _selectedIndex = 0);

  void _toggleTask(int index) =>
      setState(() => tasks[index].isDone = !tasks[index].isDone);

  void _deleteTask(int index) {
    setState(() => tasks.removeAt(index));
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("Kegiatan berhasil dihapus!"),
        backgroundColor: Colors.redAccent,
        duration: Duration(seconds: 2)));
  }

  void _addNewTask(TaskModel newTask) {
    setState(() {
      tasks.add(newTask);
      _selectedIndex = 0;
    });
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("Kegiatan berhasil ditambahkan!"),
        backgroundColor: Colors.green));
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      HomeScreen(tasks: tasks, onToggle: _toggleTask, onDelete: _deleteTask),
      AddTaskScreen(onAdd: _addNewTask, onBack: _goToHome),
      AboutScreen(onBack: _goToHome),
    ];

    return Scaffold(
      body: screens[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 20,
                offset: const Offset(0, -5))
          ],
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.white,
          elevation: 0,
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.textGrey,
          selectedLabelStyle:
              const TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
          unselectedLabelStyle:
              const TextStyle(fontWeight: FontWeight.w500, fontSize: 12),
          items: const [
            BottomNavigationBarItem(
                icon: Padding(
                    padding: EdgeInsets.only(bottom: 4),
                    child: Icon(Icons.home_rounded)),
                label: 'Home'),
            BottomNavigationBarItem(
                icon: Icon(Icons.add_circle, size: 46), label: 'Add Task'),
            BottomNavigationBarItem(
                icon: Padding(
                    padding: EdgeInsets.only(bottom: 4),
                    child: Icon(Icons.info_outline_rounded)),
                label: 'About'),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 2. HOME SCREEN
// ==========================================
class HomeScreen extends StatefulWidget {
  final List<TaskModel> tasks;
  final Function(int) onToggle;
  final Function(int) onDelete;

  const HomeScreen(
      {super.key,
      required this.tasks,
      required this.onToggle,
      required this.onDelete});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedFilter = 0;

  void _showNotifications(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.6,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 50,
                  height: 5,
                  decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(10)),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Notifikasi",
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: AppColors.textDark,
                          letterSpacing: -0.5)),
                  IconButton(
                    icon: const Icon(Icons.close_rounded,
                        color: AppColors.textGrey),
                    onPressed: () => Navigator.pop(context),
                  )
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  children: [
                    _buildNotifItem(
                      icon: Icons.celebration_rounded,
                      color: Colors.orange,
                      title: "Selamat Datang!",
                      desc:
                          "Selamat menggunakan To Do List App. Mulai atur jadwal kegiatanmu sekarang.",
                      time: "Baru saja",
                    ),
                    _buildNotifItem(
                      icon: Icons.access_alarms_rounded,
                      color: AppColors.primary,
                      title: "Pengingat Tugas",
                      desc:
                          "Jangan lupa untuk menyelesaikan tugasmu hari ini ya!",
                      time: "2 jam yang lalu",
                    ),
                    _buildNotifItem(
                      icon: Icons.check_circle_outline_rounded,
                      color: Colors.green,
                      title: "Tugas Selesai",
                      desc:
                          "Hebat! Kamu telah menyelesaikan beberapa tugas. Pertahankan terus produktivitasmu.",
                      time: "Kemarin",
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildNotifItem(
      {required IconData icon,
      required Color color,
      required String title,
      required String desc,
      required String time}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primaryLight.withOpacity(0.3),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primaryLight, width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
                color: color.withOpacity(0.15), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                            color: AppColors.textDark)),
                    Text(time,
                        style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                            color: AppColors.textGrey)),
                  ],
                ),
                const SizedBox(height: 6),
                Text(desc,
                    style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                        color: AppColors.textGrey,
                        height: 1.4)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildFilterButton(String title, int index) {
    bool isSelected = _selectedFilter == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedFilter = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.primaryLight,
            width: 1.5,
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.textGrey,
            fontWeight: FontWeight.w800,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    int doneTasks = widget.tasks.where((task) => task.isDone).length;
    int totalTasks = widget.tasks.length;
    double progress = totalTasks == 0 ? 0 : doneTasks / totalTasks;

    List<TaskModel> displayTasks = widget.tasks.where((task) {
      if (_selectedFilter == 1) return !task.isDone;
      if (_selectedFilter == 2) return task.isDone;
      return true;
    }).toList();

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "My Daily Tasks",
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                      color: AppColors.textDark),
                ),
                Stack(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.notifications_none_rounded,
                          color: AppColors.textDark, size: 28),
                      onPressed: () => _showNotifications(context),
                    ),
                    Positioned(
                      right: 10,
                      top: 10,
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                            color: Colors.redAccent, shape: BoxShape.circle),
                      ),
                    )
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              "Hai, 👋",
              style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.5,
                  color: AppColors.textDark),
            ),
            const SizedBox(height: 4),
            const Text(
              "Semangat hari ini!",
              style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.5,
                  color: AppColors.textDark),
            ),
            const SizedBox(height: 10),
            const Text(
              "Yuk selesaikan tugasmu hari ini.",
              style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textGrey),
            ),
            const SizedBox(height: 24),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              child: Row(
                children: [
                  _buildFilterButton("Semua", 0),
                  const SizedBox(width: 12),
                  _buildFilterButton("Belum Selesai", 1),
                  const SizedBox(width: 12),
                  _buildFilterButton("Selesai", 2),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.primaryLight, width: 2),
                boxShadow: [
                  BoxShadow(
                      color: AppColors.primaryLight.withOpacity(0.6),
                      blurRadius: 15,
                      offset: const Offset(0, 6))
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(16)),
                        child: const Icon(Icons.calendar_today_rounded,
                            color: Colors.white, size: 26),
                      ),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Kamis, 01 Mei 2026",
                              style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 15,
                                  color: AppColors.textDark)),
                          const SizedBox(height: 6),
                          Text("$totalTasks Tugas",
                              style: const TextStyle(
                                  color: AppColors.textGrey,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13)),
                        ],
                      ),
                    ],
                  ),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 55,
                        height: 55,
                        child: CircularProgressIndicator(
                          value: progress,
                          strokeWidth: 6,
                          backgroundColor: AppColors.primaryLight,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                              AppColors.primary),
                          strokeCap: StrokeCap.round,
                        ),
                      ),
                      Text("$doneTasks/$totalTasks",
                          style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 14,
                              color: AppColors.primary)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 36),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Daftar Kegiatan",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                        color: AppColors.textDark)),
                TextButton(
                  onPressed: () {},
                  child: const Text("Lihat Semua",
                      style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary)),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (displayTasks.isEmpty)
              const Center(
                  child: Padding(
                      padding: EdgeInsets.only(top: 40),
                      child: Text("Belum ada kegiatan di kategori ini. ✨",
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textGrey))))
            else
              ...displayTasks.map((task) {
                int originalIndex = widget.tasks.indexOf(task);

                return GestureDetector(
                  onTap: () => widget.onToggle(originalIndex),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: task.isDone
                              ? AppColors.primary
                              : AppColors.primaryLight,
                          width: 1.5),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                              color: task.iconColor.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(14)),
                          child:
                              Icon(task.icon, color: task.iconColor, size: 26),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                task.title,
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 16,
                                  color: task.isDone
                                      ? AppColors.textGrey
                                      : AppColors.textDark,
                                  decoration: task.isDone
                                      ? TextDecoration.lineThrough
                                      : TextDecoration.none,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                task.subtitle,
                                style: TextStyle(
                                    color: AppColors.textGrey.withOpacity(0.9),
                                    fontWeight: FontWeight.w500,
                                    fontSize: 13),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(task.time,
                                style: const TextStyle(
                                    color: AppColors.textGrey,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13)),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (task.isDone)
                                  GestureDetector(
                                    onTap: () => widget.onDelete(originalIndex),
                                    child: const Padding(
                                      padding: EdgeInsets.only(right: 12.0),
                                      child: Icon(Icons.delete_outline_rounded,
                                          color: Colors.redAccent, size: 26),
                                    ),
                                  ),
                                Icon(
                                  task.isDone
                                      ? Icons.check_circle_rounded
                                      : Icons.radio_button_unchecked_rounded,
                                  color: task.isDone
                                      ? Colors.green
                                      : AppColors.textGrey.withOpacity(0.4),
                                  size: 26,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 3. ADD TASK SCREEN
// ==========================================
class AddTaskScreen extends StatefulWidget {
  final Function(TaskModel) onAdd;
  final VoidCallback onBack;

  const AddTaskScreen({super.key, required this.onAdd, required this.onBack});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  void _saveTask() {
    if (_titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text("Judul Kegiatan tidak boleh kosong!",
              style: TextStyle(fontWeight: FontWeight.w600)),
          backgroundColor: Colors.red));
      return;
    }

    TaskModel newTask = TaskModel(
      title: _titleController.text.trim(),
      subtitle: _descController.text.trim().isEmpty
          ? "Tidak ada deskripsi"
          : _descController.text.trim(),
      time: _timeController.text.trim().isEmpty
          ? "12:00"
          : _timeController.text.trim(),
      icon: Icons.push_pin_rounded,
      iconColor: AppColors.primary,
      isDone: false,
    );

    widget.onAdd(newTask);
    _titleController.clear();
    _descController.clear();
    _timeController.clear();
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(text,
          style: const TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 15,
              color: AppColors.textDark)),
    );
  }

  InputDecoration _inputStyle(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
          color: AppColors.textGrey, fontWeight: FontWeight.w500),
      prefixIcon: Icon(icon, color: AppColors.textGrey),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(vertical: 18),
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide:
              const BorderSide(color: AppColors.primaryLight, width: 1.5)),
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide:
              const BorderSide(color: AppColors.primaryLight, width: 1.5)),
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.primary, width: 2)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconButton(
                    icon: const Icon(Icons.arrow_back_rounded,
                        color: AppColors.textDark, size: 28),
                    onPressed: widget.onBack),
                const SizedBox(width: 8),
                const Text("Tambah Kegiatan",
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                        color: AppColors.textDark)),
              ],
            ),
            const SizedBox(height: 36),
            Center(
              child: Container(
                height: 140,
                width: 140,
                decoration: const BoxDecoration(
                    color: AppColors.primaryLight, shape: BoxShape.circle),
                child: const Icon(Icons.assignment_add,
                    size: 65, color: AppColors.primary),
              ),
            ),
            const SizedBox(height: 40),
            _buildLabel("Judul Kegiatan"),
            TextField(
              controller: _titleController,
              style: const TextStyle(
                  fontWeight: FontWeight.w700, color: AppColors.textDark),
              decoration: _inputStyle(
                  "Contoh: Belajar Flutter", Icons.article_outlined),
            ),
            const SizedBox(height: 24),
            _buildLabel("Deskripsi Kegiatan (Opsional)"),
            TextField(
              controller: _descController,
              maxLines: 3,
              style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                  height: 1.4),
              decoration: _inputStyle(
                      "Mempelajari navigasi, widget,\ndan state management",
                      Icons.description_outlined)
                  .copyWith(
                alignLabelWithHint: true,
                prefixIcon: const Padding(
                    padding: EdgeInsets.only(bottom: 45),
                    child: Icon(Icons.description_outlined,
                        color: AppColors.textGrey)),
              ),
            ),
            const SizedBox(height: 24),
            _buildLabel("Waktu"),
            TextField(
              controller: _timeController,
              style: const TextStyle(
                  fontWeight: FontWeight.w700, color: AppColors.textDark),
              decoration: _inputStyle(
                  "Contoh: 09:00 atau 14:30", Icons.access_time_rounded),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 58,
              child: ElevatedButton(
                onPressed: _saveTask,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.save_rounded, color: Colors.white, size: 22),
                    SizedBox(width: 10),
                    Text("Simpan Task",
                        style: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.5)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 4. ABOUT SCREEN
// ==========================================
class AboutScreen extends StatelessWidget {
  final VoidCallback onBack;

  const AboutScreen({super.key, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                    icon: const Icon(Icons.arrow_back_rounded,
                        color: AppColors.textDark, size: 28),
                    onPressed: onBack),
                const SizedBox(width: 8),
                const Text("Tentang Aplikasi",
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                        color: AppColors.textDark)),
              ],
            ),
            const SizedBox(height: 48),
            Container(
              height: 130,
              width: 130,
              decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(30)),
              child: const Icon(Icons.checklist_rtl_rounded,
                  size: 75, color: AppColors.primary),
            ),
            const SizedBox(height: 32),
            const Text(
              "To Do List",
              style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1.0,
                  color: AppColors.primary),
            ),
            const SizedBox(height: 16),
            const Text(
              "Aplikasi sederhana untuk membantu\nkamu mencatat dan mengelola kegiatan\nsehari-hari agar lebih produktif dan\nterorganisir.",
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textGrey,
                  height: 1.6),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                    height: 1.5, width: 60, color: AppColors.primaryLight),
                const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0),
                    child: Icon(Icons.favorite,
                        color: AppColors.primary, size: 24)),
                Container(
                    height: 1.5, width: 60, color: AppColors.primaryLight),
              ],
            ),
            const SizedBox(height: 32),
            const Text("Dibuat oleh",
                style: TextStyle(
                    color: AppColors.textGrey,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    letterSpacing: 0.5)),
            const SizedBox(height: 20),
            const CircleAvatar(
              radius: 45,
              backgroundColor: AppColors.primaryLight,
              child: Icon(Icons.person, size: 55, color: AppColors.primary),
            ),
            const SizedBox(height: 20),
            const Text(
              "Nur Farisa Rizki Sabila",
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.5,
                  color: AppColors.textDark),
            ),
            const SizedBox(height: 6),
            const Text(
              "Flutter Developer",
              style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primary),
            ),
            const SizedBox(height: 50),
            SizedBox(
              width: 260,
              height: 50,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const WelcomeScreen()));
                },
                icon: const Icon(Icons.logout_rounded,
                    color: Colors.redAccent, size: 22),
                label: const Text("Kembali ke Splash Screen",
                    style: TextStyle(
                        color: Colors.redAccent,
                        fontWeight: FontWeight.w800,
                        fontSize: 15)),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.redAccent, width: 1.5),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
              ),
            ),
            const SizedBox(height: 40),
            const Text(
              "© 2026 All Rights Reserved",
              style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textGrey),
            ),
          ],
        ),
      ),
    );
  }
}
