// screens/profile_screen.dart

import 'package:flutter/material.dart';
import '../models/user_model.dart';

class ProfileScreen extends StatefulWidget {
  final User user; // รับ User object มาแสดง

  const ProfileScreen({super.key, required this.user});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // สร้าง Controllers สำหรับแก้ไข
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  
  // GlobalKey สำหรับ Form Validation
  final _formKey = GlobalKey<FormState>();
  
  // State สำหรับ Loading (เผื่อจำลองการบันทึก)
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    // กำหนดค่าเริ่มต้นจาก User object ที่ได้รับมา
    _nameController = TextEditingController(text: widget.user.name ?? '');
    _emailController = TextEditingController(text: widget.user.email);
    _phoneController = TextEditingController(text: widget.user.phone ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  // ฟังก์ชันจำลองการบันทึกข้อมูล
  void _handleSave() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isSaving = true;
      });

      // จำลองการเรียก API บันทึกข้อมูล
      await Future.delayed(const Duration(seconds: 1)); 

      // สร้าง User object ใหม่จากค่าที่แก้ไข
      final updatedUser = widget.user.copyWith(
        name: _nameController.text.trim().isEmpty ? null : _nameController.text,
        email: _emailController.text,
        phone: _phoneController.text.trim().isEmpty ? null : _phoneController.text,
      );

      if (mounted) {
        setState(() {
          _isSaving = false;
        });

        // แสดง SnackBar
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('บันทึกข้อมูลสำเร็จ!'),
            backgroundColor: Colors.green,
          ),
        );
        
        // ส่ง updatedUser กลับไปหน้า Home
        Navigator.pop(context, updatedUser); 
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('แก้ไขข้อมูลส่วนตัว'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction, // Real-time validation
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Avatar
              const Center(
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.indigo,
                  child: Icon(Icons.edit, size: 40, color: Colors.white),
                ),
              ),
              const SizedBox(height: 32),

              // ชื่อ-นามสกุล
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'ชื่อ-นามสกุล',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกชื่อ';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // อีเมล (ควรแก้ไขไม่ได้จริงในระบบ production)
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                readOnly: true, // ไม่อนุญาตให้แก้ไขอีเมล
                decoration: const InputDecoration(
                  labelText: 'อีเมล (แก้ไขไม่ได้)',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
                // ไม่ต้องใส่ validator เพราะอ่านอย่างเดียว
              ),
              const SizedBox(height: 16),

              // เบอร์โทรศัพท์
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'เบอร์โทรศัพท์',
                  prefixIcon: Icon(Icons.phone),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  // ใช้ validation เดียวกันกับหน้า Register
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกเบอร์โทรศัพท์';
                  }
                  if (value.length != 10 || !RegExp(r'^[0-9]+$').hasMatch(value)) {
                    return 'รูปแบบเบอร์โทรศัพท์ไม่ถูกต้อง (10 หลัก)';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32),

              // ปุ่มบันทึก
              ElevatedButton(
                onPressed: _isSaving ? null : _handleSave,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                ),
                child: _isSaving
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 3,
                        ),
                      )
                    : const Text(
                        'บันทึกข้อมูล',
                        style: TextStyle(fontSize: 18),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}