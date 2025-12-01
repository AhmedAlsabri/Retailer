// import 'package:flutter/material.dart';
//
// class ResetPasswordScreen extends StatefulWidget {
//   const ResetPasswordScreen({super.key});
//
//   @override
//   State<ResetPasswordScreen> createState() => _ResetPasswordPageState();
// }
//
// class _ResetPasswordPageState extends State<ResetPasswordScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _passwordController = TextEditingController();
//   final _confirmPasswordController = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection: TextDirection.rtl,
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         appBar: AppBar(
//           backgroundColor: Colors.white,
//           elevation: 0,
//           title: const Text(
//             'إعادة تعيين كلمة المرور',
//             style: TextStyle(
//               fontSize: 24.0,
//               fontWeight: FontWeight.bold,
//               color: Colors.deepPurple,
//             ),
//           ),
//           centerTitle: true,
//           leading: IconButton(
//             icon: const Icon(Icons.arrow_back, color: Colors.deepPurple),
//             onPressed: () => Navigator.pop(context),
//           ),
//         ),
//         body: SingleChildScrollView(
//           padding: const EdgeInsets.all(25.0),
//           child: Form(
//             key: _formKey,
//             child: Column(
//               children: [
//                 const SizedBox(height: 20.0),
//                 const Text(
//                   'قم بإنشاء كلمة مرور جديدة',
//                   style: TextStyle(
//                     fontSize: 16,
//                     color: Colors.grey,
//                   ),
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(height: 40.0),
//                 _buildPasswordField(),
//                 const SizedBox(height: 20.0),
//                 _buildConfirmPasswordField(),
//                 const SizedBox(height: 40.0),
//                 _buildResetButton(),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildPasswordField() {
//     return TextFormField(
//       controller: _passwordController,
//       obscureText: true,
//       textDirection: TextDirection.rtl,
//       decoration: InputDecoration(
//         labelText: 'كلمة المرور الجديدة',
//         labelStyle: const TextStyle(color: Colors.deepPurple),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8.0),
//           borderSide: const BorderSide(color: Colors.deepPurple),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8.0),
//           borderSide: const BorderSide(color: Colors.deepPurple),
//         ),
//         prefixIcon: const Icon(Icons.lock, color: Colors.deepPurple),
//       ),
//       validator: (value) {
//         if (value == null || value.isEmpty) return 'هذا الحقل مطلوب';
//         if (value.length < 6) return 'يجب أن تكون 6 أحرف على الأقل';
//         return null;
//       },
//     );
//   }
//
//   Widget _buildConfirmPasswordField() {
//     return TextFormField(
//       controller: _confirmPasswordController,
//       obscureText: true,
//       textDirection: TextDirection.rtl,
//       decoration: InputDecoration(
//         labelText: 'تأكيد كلمة المرور',
//         labelStyle: const TextStyle(color: Colors.deepPurple),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8.0),
//           borderSide: const BorderSide(color: Colors.deepPurple),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8.0),
//           borderSide: const BorderSide(color: Colors.deepPurple),
//         ),
//         prefixIcon: const Icon(Icons.lock_outline, color: Colors.deepPurple),
//       ),
//       validator: (value) {
//         if (value == null || value.isEmpty) return 'هذا الحقل مطلوب';
//         if (value != _passwordController.text)
//           return 'كلمات المرور غير متطابقة';
//         return null;
//       },
//     );
//   }
//
//   Widget _buildResetButton() {
//     return SizedBox(
//       width: double.infinity,
//       child: ElevatedButton(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: Colors.deepPurple,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(8.0),
//           ),
//           padding: const EdgeInsets.symmetric(vertical: 16),
//         ),
//         onPressed: () {
//           if (_formKey.currentState!.validate()) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               const SnackBar(content: Text('تم إعادة تعيين كلمة المرور بنجاح')),
//             );
//             Navigator.popUntil(context, (route) => route.isFirst);
//           }
//         },
//         child: const Text(
//           'إعادة تعيين كلمة المرور',
//           style: TextStyle(color: Colors.white),
//         ),
//       ),
//     );
//   }
// }
