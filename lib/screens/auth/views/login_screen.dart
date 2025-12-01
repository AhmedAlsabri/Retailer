import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:retailer/constants.dart';
import 'package:retailer/core/repositories/wholesaler_repository.dart';
import 'package:retailer/route/route_constants.dart';
import 'package:retailer/ui/utils/ui_tools/my_alert_dialog.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  late FocusNode _passwordNode;
  late FocusNode _emailFocusNode;
  late TextEditingController emailController;

  late String _password;
  bool _wrongEmailorPassword = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _passwordNode = FocusNode();
    _emailFocusNode = FocusNode();
    emailController = TextEditingController();
  }

  @override
  void dispose() {
    _passwordNode.dispose();
    _emailFocusNode.dispose();
    emailController.dispose();
    super.dispose();
  }

  void _submitForm() async {
    final isValid = _formKey.currentState!.validate();
    FocusScope.of(context).unfocus();
    setState(() => _wrongEmailorPassword = false);
    if (isValid) {
      final authProvider =
          Provider.of<WholesalerProvider>(context, listen: false);
      _formKey.currentState!.save();
      setState(() => _isLoading = true);
      await authProvider
          .signIn(email: emailController.text, password: _password)
          .then((_) {
        if (authProvider.isLoggedIn == false) {
          Navigator.of(context).pushNamedAndRemoveUntil(
            entryPointScreenRoute,
            (Route<dynamic> route) => false,
          );
        }
      }).catchError((e) {
        if (e.toString().contains('wrong-password') ||
            e.toString().contains('user-not-found')) {
          setState(() => _wrongEmailorPassword = true);
        } else if (e.toString().toLowerCase().contains('network')) {
          MyAlertDialog.connectionError(context);
        } else {
          MyAlertDialog.error(context, e.message.toString());
        }
      }).whenComplete(() {
        setState(() => _isLoading = false);
      });
    }
  }

  // void _googleSignIn() async {
  //   setState(() => _isLoading = true);
  //   final authProvider = Provider.of<WholesalerProvider>(context, listen: false);
  //   await authProvider.googleSignIn().then((_) {
  //     Navigator.of(context).pushNamedAndRemoveUntil(
  //       entryPointScreenRoute,
  //       (Route<dynamic> route) => false,
  //     );
  //   }).whenComplete(() => setState(() => _isLoading = false));
  // }
  // ✅ دالة تسجيل الدخول باستخدام Google - الانتقال مباشرة إلى HomeScreen
  void _googleSignIn() {
    Navigator.pushNamedAndRemoveUntil(
      context,
      entryPointScreenRoute, // أو أي route خاص بـ HomeScreen
      ModalRoute.withName(logInScreenRoute),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          body: SingleChildScrollView(
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Column(
                children: [
                  Image.asset(
                    "assets/images/bag.jpg",
                    fit: BoxFit.cover,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(defaultPadding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "مرحباً بعودتك!",
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: defaultPadding / 2),
                        const Text(
                          "قم بتسجيل الدخول باستخدام البيانات التي أدخلتها أثناء التسجيل.",
                        ),
                        const SizedBox(height: defaultPadding),
                        Form(
                          key: _formKey,
                          child: Column(children: [
                            TextFormField(
                              controller: emailController,
                              focusNode: _emailFocusNode,
                              onSaved: (value) {
                                // لا نقوم بتخزين البريد الإلكتروني في نموذج Wholesaler هنا
                              },

                              // validator: emaildValidator.call,
                              textInputAction: TextInputAction.next,
                              keyboardType: TextInputType.emailAddress,
                              decoration: InputDecoration(
                                hintText: "Email address",
                                prefixIcon: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: defaultPadding * 0.75),
                                  child: SvgPicture.asset(
                                    "assets/icons/Message.svg",
                                    height: 24,
                                    width: 24,
                                    colorFilter: ColorFilter.mode(
                                        Theme.of(context)
                                            .textTheme
                                            .bodyLarge!
                                            .color!
                                            .withOpacity(0.3),
                                        BlendMode.srcIn),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: defaultPadding),
                            TextFormField(
                              focusNode: _passwordNode,
                              onSaved: (value) => _password = value!,

                              // validator: passwordValidator.call,
                              obscureText: true,
                              decoration: InputDecoration(
                                hintText: "Password",
                                prefixIcon: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: defaultPadding * 0.75),
                                  child: SvgPicture.asset(
                                    "assets/icons/Lock.svg",
                                    height: 24,
                                    width: 24,
                                    colorFilter: ColorFilter.mode(
                                        Theme.of(context)
                                            .textTheme
                                            .bodyLarge!
                                            .color!
                                            .withOpacity(0.3),
                                        BlendMode.srcIn),
                                  ),
                                ),
                              ),
                            ),
                          ]),
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: TextButton(
                            child: const Text("هل نسيت كلمة المرور؟"),
                            onPressed: () {
                              Navigator.pushNamed(
                                  context, passwordRecoveryScreenRoute);
                            },
                          ),
                        ),
                        SizedBox(
                          height: size.height > 700
                              ? size.height * 0.1
                              : defaultPadding,
                        ),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _submitForm,
                            child: const Text("تسجيل الدخول"),
                          ),
                        ),
                        const SizedBox(height: 12),
                        _loginWithButton(
                          onPressed:
                              _googleSignIn, // سيتم الانتقال مباشرة عند الضغط
                          icon: Icons.g_mobiledata,
                          title: 'تسجيل الدخول باستخدام Google',
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("ليس لديك حساب؟"),
                            TextButton(
                              onPressed: () {
                                Navigator.pushNamed(context, signUpScreenRoute);
                              },
                              child: const Text("إنشاء حساب"),
                            )
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ));
  }

  // ✅ زر تسجيل الدخول باستخدام Google
  Widget _loginWithButton({
    required Function() onPressed,
    required IconData icon,
    required String title,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Theme.of(context).cardColor,
          elevation: 0.6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon),
            const SizedBox(width: 8),
            Text(
              title,
              style: Theme.of(context).textTheme.bodyLarge,
              textDirection: TextDirection.rtl,
            ),
          ],
        ),
      ),
    );
  }
}
