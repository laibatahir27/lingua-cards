import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../app/spacing.dart';
import '../../app/validators.dart';
import '../../data/decks_notifier.dart';
import '../../data/sample_data.dart';
import '../widgets/dialogs.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';
import '../widgets/section_title.dart';

/// Screen 3: Create / Edit Deck  [FB]
/// Same screen for both: isEdit = true shows "Edit Deck" + Delete button.
class DeckFormScreen extends ConsumerStatefulWidget {
  const DeckFormScreen({super.key, this.isEdit = false, this.deckId});

  final bool isEdit;
  final String? deckId;

  @override
  ConsumerState<DeckFormScreen> createState() => _DeckFormScreenState();
}

class _DeckFormScreenState extends ConsumerState<DeckFormScreen> {
  static const _pictures = ['Apple', 'Cat', 'Fish', 'Dog', 'Owl'];
  static const _colors = ['Purple', 'Orange', 'Pink', 'Green', 'Blue'];
  static const _learnLanguages = ['English', 'Urdu', 'Arabic', 'French', 'Spanish'];
  static const _meaningLanguages = ['Urdu', 'Arabic', 'French', 'Spanish', 'Hindi'];

  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  Deck? _deck;
  String _picture = 'Apple';
  String _color = 'Purple';
  String _learn = 'English';
  Set<String> _meanings = {'Urdu'};

  @override
  void initState() {
    super.initState();
    _deck = widget.deckId == null
        ? null
        : ref.read(deckProvider(widget.deckId!));
    _name = TextEditingController(text: _deck?.name ?? '');
    _picture = _deck?.picture ?? 'Apple';
    _color = _deck?.color ?? 'Purple';
    _learn = _deck?.learnLanguage ?? 'English';
    _meanings = <String>{...(_deck?.meaningLanguages ?? const <String>{'Urdu'})};
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  String? _validateName(String? v) {
    final error = Validators.required(v, 'Please enter a deck name');
    if (error != null) return error;
    final name = v!.trim();
    if (name.length > 30) return 'Use 30 letters or fewer';
    final taken = ref.read(decksProvider).any(
          (d) => d.id != _deck?.id && d.name.toLowerCase() == name.toLowerCase(),
        );
    if (taken) return 'You already have a deck with this name';
    return null;
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return; // shows the red message
    if (_meanings.isEmpty) {
      showInfo(context, 'Pick at least one meaning language');
      return;
    }
    final name = _name.text.trim();
    final notifier = ref.read(decksProvider.notifier);
    final deck = _deck;
    if (deck != null) {
      // Edit mode: update the deck and go back
      notifier.update(deck.copyWith(
        name: name,
        picture: _picture,
        color: _color,
        learnLanguage: _learn,
        meaningLanguages: _meanings,
      ));
      showInfo(context, 'Deck updated');
      context.pop();
    } else {
      // Create mode: add the deck and open it so words can be added
      final id = notifier.add(
        name: name,
        picture: _picture,
        color: _color,
        learnLanguage: _learn,
        meaningLanguages: _meanings,
      );
      showInfo(context, 'Deck saved');
      context.pushReplacement('/deck/$id');
    }
  }

  Future<void> _delete() async {
    final ok = await askConfirm(
      context,
      title: 'Delete this deck?',
      confirmLabel: 'Delete',
    );
    if (!ok || !mounted) return;
    final notifier = ref.read(decksProvider.notifier);
    final id = widget.deckId!;
    showInfo(context, 'Deck deleted');
    context.go('/home'); // leave BEFORE removing, so no screen shows a gone deck
    notifier.remove(id);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.isEdit && _deck != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Edit Deck' : 'New Deck')),
      body: ScreenBody(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(Gap.m),
            children: [
              // 1. Deck name
              const SectionTitle('Deck name'),
              TextFormField(
                controller: _name,
                textInputAction: TextInputAction.done,
                decoration: const InputDecoration(hintText: 'e.g. My Animals'),
                validator: _validateName,
              ),

              // 2. Pick a picture
              const SectionTitle('Pick a picture'),
              Wrap(
                spacing: Gap.s,
                children: [
                  for (final p in _pictures)
                    ChoiceChip(
                      label: Text(p),
                      selected: _picture == p,
                      onSelected: (_) => setState(() => _picture = p),
                    ),
                ],
              ),

              // 3. Pick a color
              const SectionTitle('Pick a color'),
              Wrap(
                spacing: Gap.s,
                children: [
                  for (final c in _colors)
                    ChoiceChip(
                      label: Text(c),
                      selected: _color == c,
                      onSelected: (_) => setState(() => _color = c),
                    ),
                ],
              ),

              // 4. Language to learn (one)
              const SectionTitle('I want to learn'),
              Wrap(
                spacing: Gap.s,
                children: [
                  for (final l in _learnLanguages)
                    ChoiceChip(
                      label: Text(l),
                      selected: _learn == l,
                      onSelected: (_) => setState(() => _learn = l),
                    ),
                ],
              ),

              // 5. Show meanings in (many)
              const SectionTitle('Show meanings in (pick many)'),
              Wrap(
                spacing: Gap.s,
                children: [
                  for (final l in _meaningLanguages)
                    FilterChip(
                      label: Text(l),
                      selected: _meanings.contains(l),
                      onSelected: (on) => setState(() {
                        on ? _meanings.add(l) : _meanings.remove(l);
                      }),
                    ),
                ],
              ),
              const SizedBox(height: Gap.l),

              PrimaryButton(label: 'SAVE DECK', onPressed: _save),

              // Delete only in edit mode
              if (isEdit) ...[
                const SizedBox(height: Gap.s),
                TextButton(
                  onPressed: _delete,
                  child: const Text('Delete deck'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
