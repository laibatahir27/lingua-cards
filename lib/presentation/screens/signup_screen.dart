import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../app/spacing.dart';
import '../../app/validators.dart';
import '../../data/app_state.dart';
import '../widgets/image_placeholder.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';

/// Sign up (opened from "No account? Sign up" on Login)  [FB]
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _signUp() {
    if (!_formKey.currentState!.validate()) return; // errors show under fields
    AppState.instance.parentEmail = _email.text.trim();
    context.go('/profiles'); // Firebase create account later
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign up')),
      body: ScreenBody(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(Gap.l),
            children: [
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
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  hintText: '******',
                ),
                validator: Validators.password,
              ),
              const SizedBox(height: Gap.m),
              TextFormField(
                controller: _confirm,
                obscureText: true,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _signUp(),
                decoration: const InputDecoration(
                  labelText: 'Confirm password',
                  hintText: '******',
                ),
                validator: (v) =>
                    v != _password.text ? 'Passwords do not match' : null,
              ),
              const SizedBox(height: Gap.l),
              PrimaryButton(label: 'SIGN UP', onPressed: _signUp),
              const SizedBox(height: Gap.m),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Already have an account?'),
                  TextButton(
                    onPressed: () => context.pop(),
                    child: const Text('Login'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
