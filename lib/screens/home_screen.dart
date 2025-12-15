import 'package:flutter/material.dart';
import '../models/user_model.dart';

class HomeScreen extends StatefulWidget {
  final dynamic user;

  const HomeScreen({super.key, this.user});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late User _currentUser; // เก็บ User object ที่จะอัปเดตได้

  @override
  void initState() {
    super.initState();
    // กำหนดค่าเริ่มต้นจาก widget.user ที่ส่งมา
    _currentUser = widget.user is User
        ? widget.user as User
        : User(email: 'No email');
  }

  // ฟังก์ชันนำทางไปหน้า Profile และรอผลลัพธ์
  void _navigateToProfile() async {
    final updatedUser = await Navigator.pushNamed(
      context,
      '/profile',
      arguments: _currentUser, // ส่ง User ปัจจุบันไป
    );

    if (updatedUser != null && updatedUser is User) {
      // อัปเดต State หากมีการเปลี่ยนแปลง
      setState(() {
        _currentUser = updatedUser;
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('ข้อมูลส่วนตัวอัปเดตแล้ว')));
    }
  }

  @override
  Widget build(BuildContext context) {
    // ใช้ข้อมูลจาก _currentUser
    final userName = _currentUser.name ?? 'Guest';
    final userEmail = _currentUser.email;
    final userPhone = _currentUser.phone ?? 'ไม่ได้ระบุ';

    return Scaffold(
      appBar: AppBar(
        title: const Text('หน้าหลัก'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        automaticallyImplyLeading: false,
        actions: [
          // <<< ปุ่มไปหน้า Profile (เพิ่มใหม่) >>>
          IconButton(
            icon: const Icon(Icons.account_circle),
            onPressed: _navigateToProfile,
            tooltip: 'แก้ไขข้อมูลส่วนตัว',
          ),
          // <<< จบ ปุ่มไปหน้า Profile >>>

          // ปุ่ม Logout
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _showLogoutDialog(context),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ... (Avatar เดิม)
              const SizedBox(height: 24),
              Text(
                'ยินดีต้อนรับ!',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),

              // Card แสดงข้อมูล
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.person, color: Colors.indigo),
                        title: const Text('ชื่อ'),
                        subtitle: Text(userName),
                      ),
                      const Divider(),
                      ListTile(
                        leading: const Icon(Icons.email, color: Colors.indigo),
                        title: const Text('อีเมล'),
                        subtitle: Text(userEmail),
                      ),
                      const Divider(), // <<< เพิ่ม Divider >>>
                      ListTile(
                        leading: const Icon(Icons.phone, color: Colors.indigo),
                        title: const Text('เบอร์โทรศัพท์'),
                        subtitle: Text(userPhone),
                      ),
                      // <<< จบ แสดงเบอร์โทรศัพท์ >>>
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              // ปุ่ม Logout
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _showLogoutDialog(context),
                  icon: const Icon(Icons.logout),
                  label: const Text('ออกจากระบบ'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // แสดง Dialog ยืนยันการ Logout
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('ยืนยันการออกจากระบบ'),
        content: const Text('คุณต้องการออกจากระบบใช่หรือไม่?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), // ปิด Dialog
            child: const Text('ยกเลิก'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context); // ปิด Dialog
              // กลับไปหน้า Login และล้าง stack ทั้งหมด
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/login',
                (route) => false, // ลบทุก route ใน stack
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('ออกจากระบบ'),
          ),
        ],
      ),
    );
  }
}
