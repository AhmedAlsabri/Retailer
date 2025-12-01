import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart' as picker;

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'تطبيق عربي',
      debugShowCheckedModeBanner: false,
      home: const SignUpScreen(),
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        fontFamily: 'Tahoma',
      ),
    );
  }
}

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool agreePersonalData = false;

  // Controllers للحقول المختلفة
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  // متغيرات للصور
  File? _storeImageFile;
  File? _commercialRegFile;
  final picker.ImagePicker _picker = picker.ImagePicker();

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.deepPurple,
          elevation: 0,
          centerTitle: true,
          automaticallyImplyLeading: false,
          title: const Text(
            'إنشاء حساب',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(25.0),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // قسم استقبال الصور في أعلى الشاشة
                  Row(
                    children: [
                      Expanded(
                        child: _buildFileUploadColumn(
                            'صورة البطاقة الشخصية', _storeImageFile, false),
                      ),
                      const SizedBox(width: 10.0),
                      Expanded(
                        child: _buildFileUploadColumn(
                            'عقد الإيجار', _commercialRegFile, true),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14.0),
                  // حقول الإدخال
                  _buildTextField(
                      _fullNameController, 'الاسم الكامل', Icons.person),
                  const SizedBox(height: 20.0),
                  _buildTextField(_phoneController, 'رقم الهاتف', Icons.phone,
                      TextInputType.phone),
                  const SizedBox(height: 20.0),
                  _buildTextField(
                      _addressController, 'العنوان', Icons.location_on),
                  const SizedBox(height: 20.0),
                  _buildTextField(_emailController, 'البريد الإلكتروني',
                      Icons.email, TextInputType.emailAddress),
                  const SizedBox(height: 20.0),
                  _buildTextField(_passwordController, 'كلمة المرور',
                      Icons.lock, null, true),
                  const SizedBox(height: 20.0),
                  _buildTextField(_confirmPasswordController,
                      'تأكيد كلمة المرور', Icons.lock_outline, null, true),
                  const SizedBox(height: 25.0),
                  _buildAgreementCheckbox(),
                  const SizedBox(height: 25.0),
                  _buildSignUpButton(),
                  const SizedBox(height: 30.0),
                  _buildLoginLink(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label,
    IconData icon, [
    TextInputType? keyboardType,
    bool isPassword = false,
  ]) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: isPassword,
      textDirection: TextDirection.rtl,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.deepPurple),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: const BorderSide(color: Colors.deepPurple),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: const BorderSide(color: Colors.deepPurple),
        ),
        prefixIcon: Icon(icon, color: Colors.deepPurple),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return 'هذا الحقل مطلوب';
        if (label.contains('البريد') && !value.contains('@')) {
          return 'بريد إلكتروني غير صالح';
        }
        if (label.contains('كلمة') && value.length < 6) {
          return 'يجب أن تكون 6 أحرف على الأقل';
        }
        if (label.contains('الهاتف') && !RegExp(r'^[0-9]+$').hasMatch(value)) {
          return 'رقم هاتف غير صالح';
        }
        return null;
      },
    );
  }

  Widget _buildFileUploadColumn(String label, File? file, bool isCommercial) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Container(
          height: 150,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.0),
            border: Border.all(color: Colors.deepPurple),
            image: file != null
                ? DecorationImage(
                    image: FileImage(file),
                    fit: BoxFit.cover,
                  )
                : null,
          ),
          child: Center(
            child: file == null
                ? IconButton(
                    icon:
                        const Icon(Icons.camera_alt, color: Colors.deepPurple),
                    onPressed: () => _showFilePickerDialog(isCommercial),
                  )
                : null,
          ),
        ),
        if (file != null)
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () {
              setState(() {
                if (isCommercial) {
                  _commercialRegFile = null;
                } else {
                  _storeImageFile = null;
                }
              });
            },
          ),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget _buildAgreementCheckbox() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          'أوافق على سياسة الخصوصية والبيانات الشخصية',
          style: TextStyle(
            color: Colors.deepPurple,
            fontWeight: FontWeight.bold,
          ),
        ),
        Checkbox(
          value: agreePersonalData,
          activeColor: Colors.deepPurple,
          onChanged: (bool? value) {
            setState(() {
              agreePersonalData = value ?? false;
            });
          },
        ),
      ],
    );
  }

  Widget _buildSignUpButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.deepPurple,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
        onPressed: _validateAndSubmit,
        child: const Text(
          'تسجيل',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }

  Widget _buildLoginLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'هل لديك حساب بالفعل؟',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Colors.black,
          ),
        ),
        const SizedBox(width: 10.0),
        GestureDetector(
          onTap: () {
            Navigator.pushReplacementNamed(context, '/login');
          },
          child: const Text(
            'تسجيل دخول',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: Colors.deepPurple,
              decoration: TextDecoration.none,
              letterSpacing: 2.0,
            ),
          ),
        ),
      ],
    );
  }

  void _validateAndSubmit() {
    if (_formKey.currentState!.validate()) {
      if (!agreePersonalData) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('الرجاء الموافقة على الشروط')),
        );
      } else if (_storeImageFile == null || _commercialRegFile == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('الرجاء تحميل جميع الملفات المطلوبة')),
        );
      } else if (_passwordController.text != _confirmPasswordController.text) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('كلمات المرور غير متطابقة')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('جاري معالجة البيانات')),
        );
      }
    }
  }

  Future<void> _showFilePickerDialog(bool isCommercial) async {
    final source = await showDialog<picker.ImageSource>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isCommercial ? 'السجل التجاري' : 'صورة المحل'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('التقاط صورة'),
              onTap: () => Navigator.pop(context, picker.ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('اختيار من المعرض'),
              onTap: () => Navigator.pop(context, picker.ImageSource.gallery),
            ),
          ],
        ),
      ),
    );

    if (source != null) {
      final pickedFile = await _picker.pickImage(source: source);
      if (pickedFile != null) {
        setState(() {
          if (isCommercial) {
            _commercialRegFile = File(pickedFile.path);
          } else {
            _storeImageFile = File(pickedFile.path);
          }
        });
      }
    }
  }
}
