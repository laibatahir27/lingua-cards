import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'image_placeholder.dart';
import 'primary_button.dart';
import '../../app/spacing.dart';

enum HomeViewState { loading, empty, error }

/// 1. Loading: spinner + skeleton cards
class DecksLoadingView extends StatelessWidget {
  const DecksLoadingView({super.key});

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(Gap.m),
        children: [
          const Center(child: CircularProgressIndicator()),
          const SizedBox(height: Gap.s),
          const Center(child: Text('Loading decks...')),
          const SizedBox(height: Gap.m),
          for (var i = 0; i < 3; i++) const _SkeletonCard(),
        ],
      );
}

class _SkeletonCard extends StatelessWidget {
  const _SkeletonCard();

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme.surfaceContainerHighest;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Gap.m),
        child: Row(
          children: [
            Container(width: 40, height: 40, color: c),
            const SizedBox(width: Gap.s),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(height: 12, color: c),
                  const SizedBox(height: Gap.s),
                  Container(height: 12, color: c),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 2. Empty: sad owl + CREATE DECK
class DecksEmptyView extends StatelessWidget {
  const DecksEmptyView({super.key});

  @override
  Widget build(BuildContext context) => Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(Gap.l),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(
                width: 120,
                height: 120,
                child: ImagePlaceholder(label: 'Sad owl'),
              ),
              const SizedBox(height: Gap.m),
              Text('No decks yet', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: Gap.s),
              const Text('Create your first deck!'),
              const SizedBox(height: Gap.l),
              PrimaryButton(
                label: '+ CREATE DECK',
                onPressed: () => context.push('/deck/create'),
              ),
            ],
          ),
        ),
      );
}

/// 3. Error: friendly message + TRY AGAIN
class DecksErrorView extends StatelessWidget {
  const DecksErrorView({super.key});

  @override
  Widget build(BuildContext context) => Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(Gap.l),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(
                width: 120,
                height: 120,
                child: ImagePlaceholder(label: 'Lingu the owl'),
              ),
              const SizedBox(height: Gap.m),
              Text('Oops!', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: Gap.s),
              const Text('Could not load decks'),
              const SizedBox(height: Gap.s),
              const Text('Check internet and try again'),
              const SizedBox(height: Gap.l),
              PrimaryButton(
                label: 'TRY AGAIN',
                onPressed: () => context.go('/home'),
              ),
            ],
          ),
        ),
      );
}