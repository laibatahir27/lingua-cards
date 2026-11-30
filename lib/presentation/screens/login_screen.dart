import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../app/spacing.dart';
import '../../app/validators.dart';
import '../../data/app_state.dart';
import '../widgets/dialogs.dart';
import '../widgets/image_placeholder.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';

/// Screen 1: Login (Parent)  [FB]
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _login() {
    if (!_formKey.currentState!.validate()) return; // errors show under fields
    AppState.instance.parentEmail = _email.text.trim();
    context.go('/profiles'); // real login with Firebase later
  }

  Future<void> _forgotPassword() async {
    final email = await askText(
      context,
      title: 'Reset password',
      hint: 'parent@email.com',
      keyboardType: TextInputType.emailAddress,
    );
    if (!mounted || email == null || email.isEmpty) return;
    if (Validators.email(email) != null) {
      showInfo(context, 'Please enter a valid email');
      return;
    }
    showInfo(context, 'Reset link sent to $email');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBody(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(Gap.l),
            children: [
              // 1. Mascot + app name
              const ImagePlaceholder(label: 'Lingu the owl', height: 100),
              const SizedBox(height: Gap.m),
              Text(
                'LinguaCards',
                textAlign: TextAlign.center,
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: Gap.s),
              const Text(
                'Learn words, one card at a time!',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: Gap.l),

              // 2. Parent email + password (with checks)
              TextFormField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Parent email',
                  hintText: 'parent@email.com',
                ),
                validator: Validators.email,
              ),
              const SizedBox(height: Gap.m),
              TextFormField(
                controller: _password,
                obscureText: true,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _login(),
                decoration: const InputDecoration(
                  labelText: 'Password',
                  hintText: '******',
                ),
                validator: Validators.password,
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: _forgotPassword,
                  child: const Text('Forgot password?'),
                ),
              ),
              const SizedBox(height: Gap.s),

              // 3. LOGIN button
              PrimaryButton(label: 'LOGIN', onPressed: _login),

              // - or -
              const Padding(
                padding: EdgeInsets.symmetric(vertical: Gap.m),
                child: Row(
                  children: [
                    Expanded(child: Divider()),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: Gap.m),
                      child: Text('- or -'),
                    ),
                    Expanded(child: Divider()),
                  ],
                ),
              ),

              // 4. Continue with Google
              SecondaryButton(
                label: 'G  Continue with Google',
                onPressed: () => context.go('/profiles'),
              ),
              const SizedBox(height: Gap.m),

              // 5. Sign up
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('No account?'),
                  TextButton(
                    onPressed: () => context.push('/signup'),
                    child: const Text('Sign up'),
                  ),
                ],
              ),
              const SizedBox(height: Gap.m),

              // Cartoon pictures at the bottom (apple, cat, fish)
              const Row(
                children: [
                  Expanded(child: ImagePlaceholder(label: 'Apple', height: 80)),
                  SizedBox(width: Gap.m),
                  Expanded(child: ImagePlaceholder(label: 'Cat', height: 80)),
                  SizedBox(width: Gap.m),
                  Expanded(child: ImagePlaceholder(label: 'Fish', height: 80)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
