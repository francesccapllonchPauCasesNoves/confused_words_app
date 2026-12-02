import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  AsciiClock.start();
  runApp(const ConfusedWordsApp());
}

class ConfusedWordsApp extends StatelessWidget {
  const ConfusedWordsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DevLexicon — Confused Words',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: AppColors.bg,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.orange,
          secondary: AppColors.paperWhite,
          surface: AppColors.card,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}

// ============================================================================
// COLOR PALETTE PRESERVED: MATTE BLACK, WARM PAPER WHITE & SIGNAL ORANGE
// ============================================================================

class AppColors {
  static const Color bg = Color(0xFF0A0A0B); // Matte black background
  static const Color card = Color(0xFF141417); // Primary rounded card surface
  static const Color cardHover = Color(0xFF1B1B20); // Subtle hover lift
  static const Color cardElevated = Color(0xFF1F1F25); // Floating audio bar / panel
  static const Color border = Color(0xFF27272E); // Soft hairline border
  static const Color borderStrong = Color(0xFF3B3B45);

  static const Color paperWhite = Color(0xFFF5F3EE); // Warm paper white
  static const Color paperMuted = Color(0xFF9C9A93); // Soft stone gray
  static const Color paperDim = Color(0xFF64625D); // Subtle captions

  static const Color orange = Color(0xFFFF5500); // Single signal orange
  static const Color orangeTint = Color(0xFF26130A); // Left split-card dark tint

  // Semantic feedback colors
  static const Color passGreen = Color(0xFF22C55E);
  static const Color passSurface = Color(0xFF0E2417);
  static const Color errorRed = Color(0xFFEF4444);
  static const Color errorSurface = Color(0xFF291010);
}

// ============================================================================
// SINGLE SYNCHRONIZED ASCII MASTER CLOCK (ZERO JANK, 60/120 FPS SAFE)
// ============================================================================

class AsciiClock {
  static final ValueNotifier<int> tick = ValueNotifier<int>(0);
  static Timer? _timer;

  static void start() {
    if (_timer != null && _timer!.isActive) return;
    _timer = Timer.periodic(const Duration(milliseconds: 220), (_) {
      tick.value = (tick.value + 1) % 100000;
    });
  }
}

// ============================================================================
// PURE FIXED-WIDTH ASCII GIF FRAMES LIBRARY
// ============================================================================

class AsciiFrames {
  static const List<String> bootSpinner = [
    '[|....]',
    '[/....]',
    '[-....]',
    '[\\....]',
    '[.|...]',
    '[../..]',
    '[...-.]',
    '[....\\]',
  ];

  // Set 01: Git Commit Branch (3 lines x 9 chars)
  static const List<String> setGitArt = [
    ' o--*--o \n'
        '   \\     \n'
        '    o->  ',
    ' *--o--o \n'
        '   \\     \n'
        '    o->  ',
    ' o--o--* \n'
        '   \\     \n'
        '    *->  ',
    ' o--*--o \n'
        '   \\     \n'
        '    o->  ',
  ];

  // Set 02: Cloud & Firewall Radar (3 lines x 9 chars)
  static const List<String> setSecurityArt = [
    ' [|....] \n'
        '  /---\\  \n'
        ' [SAFE ] ',
    ' [.|...] \n'
        '  /---\\  \n'
        ' [SAFE ] ',
    ' [..|..] \n'
        '  /---\\  \n'
        ' [SAFE ] ',
    ' [...|.] \n'
        '  /---\\  \n'
        ' [SAFE ] ',
  ];

  // Set 03: System Architecture Nodes (3 lines x 9 chars)
  static const List<String> setArchArt = [
    ' [o]~[o] \n'
        '  |   |  \n'
        ' [o]~[*] ',
    ' [*]~[o] \n'
        '  |   |  \n'
        ' [o]~[o] ',
    ' [o]~[*] \n'
        '  |   |  \n'
        ' [o]~[o] ',
    ' [o]~[o] \n'
        '  |   |  \n'
        ' [*]~[o] ',
  ];

  // Mode A: Word Class Syntax (3 lines x 9 chars)
  static const List<String> modeGrammarArt = [
    ' {v | n} \n'
        '  --+--  \n'
        '  [SYN]  ',
    ' [v / n] \n'
        '  --+--  \n'
        '  [SYN]  ',
    ' (v ~ n) \n'
        '  --+--  \n'
        '  [SYN]  ',
    ' <v : n> \n'
        '  --+--  \n'
        '  [SYN]  ',
  ];

  // Mode B: Timed Outage Clock (3 lines x 9 chars)
  static const List<String> modeBlitzArt = [
    '  (15s)  \n'
        '  [>..]  \n'
        '  ALERT  ',
    '  (15s)  \n'
        '  [.>.]  \n'
        '  ALERT  ',
    '  (15s)  \n'
        '  [..>]  \n'
        '  ALERT  ',
    '  (15s)  \n'
        '  [>>>]  \n'
        '  ALERT  ',
  ];

  // Mode C: Audio & Pronunciation (3 lines x 9 chars)
  static const List<String> modeAudioArt = [
    ' .:|#:|. \n'
        ' :|#:#|: \n'
        '  [TTS]  ',
    ' :|#:#|: \n'
        ' |#:#:#| \n'
        '  [TTS]  ',
    ' |#:#:#| \n'
        ' :|#:#|: \n'
        '  [TTS]  ',
    ' :|#:|:. \n'
        ' .:|#:|. \n'
        '  [TTS]  ',
  ];

  // Circular Badge Compact Icons (1 line x 5 chars)
  static const List<String> badgeGit = ['o-*-o', '*-o-o', 'o-o-*', 'o-*-o'];
  static const List<String> badgeSec = ['[|..]', '[.|.]', '[..|]', '[.|.]'];
  static const List<String> badgeArc = ['<o-o>', '<*-o>', '<o-*>', '<*-*>'];
  static const List<String> badgeSyn = ['{a|b}', '[a/b]', '(a~b)', '<a:b>'];
  static const List<String> badgeWav = ['.:|:.', ':|#:.', '|#:#|', ':.|:.'];

  // Compact Audio Wave for Floating Audio Bar (1 line x 5 chars)
  static const List<String> miniAudioWave = [
    '.:|:.',
    ':|#:.',
    '|#:#|',
    ':.|:.',
  ];

  // Linter PASSED ASCII GIF (3 lines x 9 chars)
  static const List<String> linterPassGif = [
    ' \\ [OK]/ \n'
        '  --+--  \n'
        '   / \\   ',
    ' | [OK]| \n'
        '  --+--  \n'
        '   / \\   ',
    ' / [OK]\\ \n'
        '  --+--  \n'
        '   / \\   ',
    ' * [OK]* \n'
        '  --+--  \n'
        '   / \\   ',
  ];

  // Linter ERROR ASCII GIF (3 lines x 9 chars)
  static const List<String> linterErrorGif = [
    '  +---+  \n'
        ' -|x_x|- \n'
        '  +---+  ',
    '  +---+  \n'
        ' -|X_X|- \n'
        '  +---+  ',
    '  +---+  \n'
        ' -|!_!|- \n'
        '  +---+  ',
    '  +---+  \n'
        ' -|x_x|- \n'
        '  +---+  ',
  ];

  // Summary High Score ASCII Rocket Launch (4 lines x 13 chars)
  static const List<String> rocketCelebration = [
    '      ^      \n'
        '     /#\\     \n'
        '    /###\\    \n'
        '     * *     ',
    '      ^      \n'
        '     /#\\     \n'
        '    /###\\    \n'
        '    * * *    ',
    '      ^      \n'
        '     /#\\     \n'
        '    /###\\    \n'
        '     |*|     ',
    '      ^      \n'
        '     /#\\     \n'
        '    /###\\    \n'
        '    *| |*    ',
  ];

  // Summary Patch Needed ASCII Debugger (4 lines x 13 chars)
  static const List<String> patchWrenchGif = [
    '   [DEBUG]   \n'
        '  --(o_o)--  \n'
        '    /| |\\    \n'
        '   PATCHING  ',
    '   [DEBUG]   \n'
        '  --(o_O)--  \n'
        '    \\| |/    \n'
        '   PATCHING  ',
    '   [DEBUG]   \n'
        '  --(O_o)--  \n'
        '    /| |\\    \n'
        '   PATCHING  ',
    '   [DEBUG]   \n'
        '  --(^_^)--  \n'
        '    \\| |/    \n'
        '   PATCHING  ',
  ];
}

// ============================================================================
// SAFE TEXT-TO-SPEECH SERVICE (CHROME & EMULATOR SAFE)
// ============================================================================

class TtsService {
  static FlutterTts? _tts;
  static bool _initialized = false;

  static Future<void> _ensureInit() async {
    if (_initialized) return;
    try {
      _tts ??= FlutterTts();
      await _tts!.setLanguage('en-US');
      await _tts!.setSpeechRate(0.46);
      await _tts!.setVolume(1.0);
      await _tts!.setPitch(1.0);
      _initialized = true;
    } catch (_) {
      _tts = null;
    }
  }

  static Future<void> speak(String text) async {
    try {
      await _ensureInit();
      if (_tts == null) return;
      await _tts!.stop();
      final cleanText = text.replaceAll('_____', 'blank');
      await _tts!.speak(cleanText);
    } catch (_) {}
  }

  static Future<void> stop() async {
    try {
      await _tts?.stop();
    } catch (_) {}
  }
}

// ============================================================================
// CONTENT MODEL & 3 QUESTION SETS (24 IT-CONTEXTUALIZED WORD PAIRS / GROUPS)
// ============================================================================

class WordQuestion {
  final String setId;
  final String setName;
  final String pairTitle;
  final String grammarNote;
  final String fileContext;
  final bool isDifferentPartOfSpeech;
  final String sentence;
  final List<String> options;
  final String correctAnswer;
  final String explanation;
  final String shortExample;

  const WordQuestion({
    required this.setId,
    required this.setName,
    required this.pairTitle,
    required this.grammarNote,
    required this.fileContext,
    required this.isDifferentPartOfSpeech,
    required this.sentence,
    required this.options,
    required this.correctAnswer,
    required this.explanation,
    required this.shortExample,
  });
}

class QuestionSetMeta {
  final String id;
  final String indexLabel;
  final String title;
  final String subtitle;
  final List<String> asciiArt;

  const QuestionSetMeta({
    required this.id,
    required this.indexLabel,
    required this.title,
    required this.subtitle,
    required this.asciiArt,
  });
}

const List<QuestionSetMeta> _questionSets = [
  QuestionSetMeta(
    id: 'set_1',
    indexLabel: 'Lesson 1',
    title: 'Core Dev & Git',
    subtitle: 'Learn to master pull requests, branches, SQL queries and stand-ups.',
    asciiArt: AsciiFrames.setGitArt,
  ),
  QuestionSetMeta(
    id: 'set_2',
    indexLabel: 'Lesson 2',
    title: 'Cloud & Security',
    subtitle: 'Practice firewalls, staging deployments, testing and production logs.',
    asciiArt: AsciiFrames.setSecurityArt,
  ),
  QuestionSetMeta(
    id: 'set_3',
    indexLabel: 'Lesson 3',
    title: 'System Architecture',
    subtitle: 'Discuss microservices, CI pipelines, licenses and RFC design.',
    asciiArt: AsciiFrames.setArchArt,
  ),
];

const List<WordQuestion> _allQuestions = [
  // SET 1: CORE DEV & GIT WORKFLOW (8 TICKETS)
  WordQuestion(
    setId: 'set_1',
    setName: 'Lesson 1 · Core Dev',
    pairTitle: 'Affect vs. Effect',
    grammarNote: 'Verb vs. Noun',
    fileContext: 'perf_audit.log',
    isDifferentPartOfSpeech: true,
    sentence: 'This memory leak will negatively _____ server response times.',
    options: ['affect', 'effect'],
    correctAnswer: 'affect',
    explanation:
        '"Affect" is an action verb meaning to influence or impact, whereas "effect" is a noun referring to the final outcome.',
    shortExample:
        'Caching had a positive effect (noun) on API latency.',
  ),
  WordQuestion(
    setId: 'set_1',
    setName: 'Lesson 1 · Core Dev',
    pairTitle: 'Advise vs. Advice',
    grammarNote: 'Verb vs. Noun',
    fileContext: 'pr_review_42.md',
    isDifferentPartOfSpeech: true,
    sentence:
        'Could you give me some _____ on refactoring this legacy SQL database?',
    options: ['advise', 'advice'],
    correctAnswer: 'advice',
    explanation:
        '"Advice" (with a C) is an uncountable noun meaning a recommendation. "Advise" (with an S) is the verb.',
    shortExample:
        'Security engineers advise (verb) enabling 2FA everywhere.',
  ),
  WordQuestion(
    setId: 'set_1',
    setName: 'Lesson 1 · Core Dev',
    pairTitle: 'Lose vs. Loose',
    grammarNote: 'Verb vs. Adjective',
    fileContext: 'ssh_config.sh',
    isDifferentPartOfSpeech: true,
    sentence:
        'Always back up your private SSH keys so you do not _____ server access.',
    options: ['lose', 'loose'],
    correctAnswer: 'lose',
    explanation:
        '"Lose" is a verb meaning to misplace or no longer have something. "Loose" is an adjective meaning not tight or not strict.',
    shortExample:
        'Avoid loose (adjective) firewall rules in production.',
  ),
  WordQuestion(
    setId: 'set_1',
    setName: 'Lesson 1 · Core Dev',
    pairTitle: 'Accept vs. Except',
    grammarNote: 'Verb vs. Preposition',
    fileContext: 'firewall_rules.conf',
    isDifferentPartOfSpeech: true,
    sentence:
        'The firewall blocks all incoming traffic _____ HTTPS on port 443.',
    options: ['accept', 'except'],
    correctAnswer: 'except',
    explanation:
        '"Except" is a preposition meaning "excluding". "Accept" is a verb meaning to approve or receive.',
    shortExample:
        'The maintainer decided to accept (verb) our Pull Request.',
  ),
  WordQuestion(
    setId: 'set_1',
    setName: 'Lesson 1 · Core Dev',
    pairTitle: 'Their / There / They\'re',
    grammarNote: 'Possessive / Adverb / Contraction',
    fileContext: 'standup_notes.txt',
    isDifferentPartOfSpeech: true,
    sentence:
        '_____ migrating the entire backend infrastructure to Kubernetes next week.',
    options: ['Their', 'There', 'They\'re'],
    correctAnswer: 'They\'re',
    explanation:
        '"They\'re" is the contraction of "they are". "Their" shows ownership, and "there" indicates a place.',
    shortExample:
        'Look over there in their repository for the Docker setup.',
  ),
  WordQuestion(
    setId: 'set_1',
    setName: 'Lesson 1 · Core Dev',
    pairTitle: 'Your vs. You\'re',
    grammarNote: 'Possessive vs. Contraction',
    fileContext: 'git_workflow.md',
    isDifferentPartOfSpeech: true,
    sentence:
        'Make sure _____ local branch is synced with main before pushing commits.',
    options: ['your', 'you\'re'],
    correctAnswer: 'your',
    explanation:
        '"Your" is a possessive determiner. "You\'re" is the contraction of "you are".',
    shortExample:
        'You\'re going to trigger a merge conflict if you skip git pull.',
  ),
  WordQuestion(
    setId: 'set_1',
    setName: 'Lesson 1 · Core Dev',
    pairTitle: 'Borrow vs. Lend',
    grammarNote: 'Verb vs. Verb (Direction)',
    fileContext: 'hardware_lab.txt',
    isDifferentPartOfSpeech: false,
    sentence:
        'Can I _____ your USB-C adapter to connect my laptop to the projector?',
    options: ['borrow', 'lend'],
    correctAnswer: 'borrow',
    explanation:
        'You "borrow" something FROM someone (take temporarily), whereas you "lend" something TO someone (give temporarily).',
    shortExample: 'Can you lend me a spare Ethernet cable?',
  ),
  WordQuestion(
    setId: 'set_1',
    setName: 'Lesson 1 · Core Dev',
    pairTitle: 'Principal vs. Principle',
    grammarNote: 'Noun/Adjective vs. Noun',
    fileContext: 'clean_code.dart',
    isDifferentPartOfSpeech: true,
    sentence:
        'DRY (Don\'t Repeat Yourself) is a fundamental software engineering _____.',
    options: ['principal', 'principle'],
    correctAnswer: 'principle',
    explanation:
        '"Principle" is a core rule or law. "Principal" means main/highest-ranking (like a Principal Engineer).',
    shortExample:
        'The Principal Architect approved the microservice diagram.',
  ),

  // SET 2: CLOUD, SECURITY & OPS (8 TICKETS)
  WordQuestion(
    setId: 'set_2',
    setName: 'Lesson 2 · Cloud & Ops',
    pairTitle: 'Ensure vs. Insure',
    grammarNote: 'Verb vs. Verb (Guarantee vs. Policy)',
    fileContext: 'ci_pipeline.yml',
    isDifferentPartOfSpeech: false,
    sentence:
        'Automated unit tests help _____ that new commits do not break existing features.',
    options: ['ensure', 'insure'],
    correctAnswer: 'ensure',
    explanation:
        '"Ensure" means to make certain something happens. "Insure" refers to financial protection with an insurance policy.',
    shortExample:
        'Companies insure (verb) their servers against hardware damage.',
  ),
  WordQuestion(
    setId: 'set_2',
    setName: 'Lesson 2 · Cloud & Ops',
    pairTitle: 'Complement vs. Compliment',
    grammarNote: 'Verb/Noun vs. Noun/Verb',
    fileContext: 'slack_feedback.msg',
    isDifferentPartOfSpeech: false,
    sentence:
        'The tech lead gave me a nice _____ on my clean REST API documentation.',
    options: ['complement', 'compliment'],
    correctAnswer: 'compliment',
    explanation:
        '"Compliment" (with an I) is praise or positive feedback. "Complement" (with an E) means something that pairs well with another tool.',
    shortExample:
        'TypeScript is a great complement to modern React apps.',
  ),
  WordQuestion(
    setId: 'set_2',
    setName: 'Lesson 2 · Cloud & Ops',
    pairTitle: 'Farther vs. Further',
    grammarNote: 'Adverb/Adjective (Physical vs. Abstract)',
    fileContext: 'api_docs_v2.md',
    isDifferentPartOfSpeech: false,
    sentence:
        'Read the official README if you need _____ details about authentication.',
    options: ['farther', 'further'],
    correctAnswer: 'further',
    explanation:
        '"Further" refers to additional or metaphorical degree (more info), while "farther" measures physical distance.',
    shortExample:
        'The backup data center is farther away than the primary node.',
  ),
  WordQuestion(
    setId: 'set_2',
    setName: 'Lesson 2 · Cloud & Ops',
    pairTitle: 'Stationary vs. Stationery',
    grammarNote: 'Adjective vs. Noun',
    fileContext: 'ui_thread_debug.log',
    isDifferentPartOfSpeech: true,
    sentence:
        'The loading spinner stayed _____ because a synchronous loop froze the UI.',
    options: ['stationary', 'stationery'],
    correctAnswer: 'stationary',
    explanation:
        '"Stationary" (with an A) is an adjective meaning not moving. "Stationery" (with an E) refers to paper, pens, and office supplies.',
    shortExample:
        'We bought sticky notes from the stationery store for our Kanban board.',
  ),
  WordQuestion(
    setId: 'set_2',
    setName: 'Lesson 2 · Cloud & Ops',
    pairTitle: 'Breath vs. Breathe',
    grammarNote: 'Noun vs. Verb',
    fileContext: 'deploy_friday.yml',
    isDifferentPartOfSpeech: true,
    sentence:
        'Take a deep _____ before deploying directly to production on a Friday.',
    options: ['breath', 'breathe'],
    correctAnswer: 'breath',
    explanation:
        '"Breath" is a noun referring to the air inhaled into the lungs. "Breathe" (ending in -e) is the action verb.',
    shortExample:
        'Once the hotfix passed all tests, the team could breathe (verb) again.',
  ),
  WordQuestion(
    setId: 'set_2',
    setName: 'Lesson 2 · Cloud & Ops',
    pairTitle: 'Cite / Site / Sight',
    grammarNote: 'Verb vs. Noun vs. Noun',
    fileContext: 'staging_deploy.sh',
    isDifferentPartOfSpeech: true,
    sentence:
        'We deployed the staging web application to a temporary preview _____.',
    options: ['cite', 'site', 'sight'],
    correctAnswer: 'site',
    explanation:
        '"Site" is a noun meaning a location or website. "Cite" is a verb meaning to quote a source, and "sight" refers to vision.',
    shortExample:
        'Always cite (verb) the official documentation in your bug report.',
  ),
  WordQuestion(
    setId: 'set_2',
    setName: 'Lesson 2 · Cloud & Ops',
    pairTitle: 'Allowed vs. Aloud',
    grammarNote: 'Verb (Past) vs. Adverb',
    fileContext: 'oauth_policy.json',
    isDifferentPartOfSpeech: true,
    sentence:
        'Only authenticated admin tokens are _____ to access this endpoint.',
    options: ['allowed', 'aloud'],
    correctAnswer: 'allowed',
    explanation:
        '"Allowed" means permitted. "Aloud" is an adverb meaning spoken out loud so others can hear.',
    shortExample:
        'Rubber duck debugging works best when you read code aloud (adverb).',
  ),
  WordQuestion(
    setId: 'set_2',
    setName: 'Lesson 2 · Cloud & Ops',
    pairTitle: 'Break vs. Brake',
    grammarNote: 'Verb/Noun vs. Noun/Verb',
    fileContext: 'branch_protection.yml',
    isDifferentPartOfSpeech: false,
    sentence:
        'Do not push untested changes directly to main or you will _____ the build.',
    options: ['break', 'brake'],
    correctAnswer: 'break',
    explanation:
        '"Break" means to damage, interrupt, or pause. "Brake" refers to a device that slows down a vehicle or process.',
    shortExample:
        'Rate limiting acts as a brake (noun) on excessive API requests.',
  ),

  // SET 3: ARCHITECTURE & TECH LEAD (8 TICKETS)
  WordQuestion(
    setId: 'set_3',
    setName: 'Lesson 3 · Architecture',
    pairTitle: 'Precede vs. Proceed',
    grammarNote: 'Verb vs. Verb (Before vs. Continue)',
    fileContext: 'release_pipeline.yml',
    isDifferentPartOfSpeech: false,
    sentence:
        'Once the security scan finishes, the pipeline can _____ to deployment.',
    options: ['precede', 'proceed'],
    correctAnswer: 'proceed',
    explanation:
        '"Proceed" means to continue forward. "Precede" means to come before something in time or order.',
    shortExample:
        'Unit tests must precede (verb) integration tests in CI.',
  ),
  WordQuestion(
    setId: 'set_3',
    setName: 'Lesson 3 · Architecture',
    pairTitle: 'Discreet vs. Discrete',
    grammarNote: 'Adjective vs. Adjective',
    fileContext: 'microservices_arch.md',
    isDifferentPartOfSpeech: false,
    sentence:
        'A microservice architecture splits a monolith into small, _____ services.',
    options: ['discreet', 'discrete'],
    correctAnswer: 'discrete',
    explanation:
        '"Discrete" means separate, distinct, and independent. "Discreet" means careful, private, or keeping secrets.',
    shortExample:
        'Keep API secret keys discreet (adjective) and never commit them.',
  ),
  WordQuestion(
    setId: 'set_3',
    setName: 'Lesson 3 · Architecture',
    pairTitle: 'Imply vs. Infer',
    grammarNote: 'Verb vs. Verb (Hint vs. Deduce)',
    fileContext: 'incident_postmortem.md',
    isDifferentPartOfSpeech: false,
    sentence:
        'From the stack trace logs, we can _____ that the database timed out.',
    options: ['imply', 'infer'],
    correctAnswer: 'infer',
    explanation:
        'A speaker or log "implies" (suggests indirectly), while the reader "infers" (deduces a conclusion from evidence).',
    shortExample:
        'Does a 503 error imply (verb) that the server is overloaded?',
  ),
  WordQuestion(
    setId: 'set_3',
    setName: 'Lesson 3 · Architecture',
    pairTitle: 'Elicit vs. Illicit',
    grammarNote: 'Verb vs. Adjective',
    fileContext: 'ids_alert.log',
    isDifferentPartOfSpeech: true,
    sentence:
        'The intrusion detection system blocked an _____ attempt to dump credentials.',
    options: ['elicit', 'illicit'],
    correctAnswer: 'illicit',
    explanation:
        '"Illicit" is an adjective meaning illegal or unauthorized. "Elicit" is a verb meaning to draw out a response or reaction.',
    shortExample:
        'Good UX surveys elicit (verb) honest feedback from beta testers.',
  ),
  WordQuestion(
    setId: 'set_3',
    setName: 'Lesson 3 · Architecture',
    pairTitle: 'Adapt vs. Adopt',
    grammarNote: 'Verb vs. Verb (Modify vs. Choose)',
    fileContext: 'docker_migration.md',
    isDifferentPartOfSpeech: false,
    sentence:
        'Many engineering teams decided to _____ Docker containers for consistent builds.',
    options: ['adapt', 'adopt'],
    correctAnswer: 'adopt',
    explanation:
        '"Adopt" means to take up and start using a new tool or standard. "Adapt" means to modify something for a new purpose.',
    shortExample:
        'We had to adapt (verb) the layout for smaller mobile screens.',
  ),
  WordQuestion(
    setId: 'set_3',
    setName: 'Lesson 3 · Architecture',
    pairTitle: 'Than vs. Then',
    grammarNote: 'Conjunction vs. Adverb',
    fileContext: 'entrypoint.sh',
    isDifferentPartOfSpeech: true,
    sentence:
        'First run the database migrations, and _____ restart the backend container.',
    options: ['than', 'then'],
    correctAnswer: 'then',
    explanation:
        '"Then" refers to time or the next step in a sequence. "Than" is used for comparisons (faster than, better than).',
    shortExample:
        'Rust is significantly faster than (conjunction) Python for CPU-bound tasks.',
  ),
  WordQuestion(
    setId: 'set_3',
    setName: 'Lesson 3 · Architecture',
    pairTitle: 'Allusion vs. Illusion',
    grammarNote: 'Noun vs. Noun (Reference vs. False Perception)',
    fileContext: 'distributed_systems.md',
    isDifferentPartOfSpeech: false,
    sentence:
        'Zero latency over a global network is just an _____ due to the speed of light.',
    options: ['allusion', 'illusion'],
    correctAnswer: 'illusion',
    explanation:
        '"Illusion" is a false perception or deceptive appearance. "Allusion" is an indirect reference to something.',
    shortExample:
        'The variable name "matrix" is a subtle allusion (noun) to the movie.',
  ),
  WordQuestion(
    setId: 'set_3',
    setName: 'Lesson 3 · Architecture',
    pairTitle: 'Council vs. Counsel',
    grammarNote: 'Noun vs. Noun/Verb (Committee vs. Advice)',
    fileContext: 'open_source_license.md',
    isDifferentPartOfSpeech: true,
    sentence:
        'We asked the legal team for _____ regarding open-source MIT and GPL licenses.',
    options: ['council', 'counsel'],
    correctAnswer: 'counsel',
    explanation:
        '"Counsel" means legal/expert advice (or to advise). "Council" is a group or committee of people meeting to make decisions.',
    shortExample:
        'The architecture council (noun) meets every Thursday to review RFCs.',
  ),
];

// ============================================================================
// 1. MINIMAL BOOT SCREEN
// ============================================================================

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _bootToHome();
  }

  Future<void> _bootToHome() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 280),
        pageBuilder: (_, __, ___) => const HomeScreen(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
            child: child,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 340),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      AsciiGifIcon(
                        frames: AsciiFrames.bootSpinner,
                        fontSize: 12,
                        color: AppColors.orange,
                      ),
                      SizedBox(width: 10),
                      Text(
                        'DevLexicon',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.3,
                          color: AppColors.paperWhite,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Developer English\nmade easy.',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      height: 1.12,
                      letterSpacing: -0.9,
                      color: AppColors.paperWhite,
                    ),
                  ),
                  const SizedBox(height: 24),
                  TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0.0, end: 1.0),
                    duration: const Duration(milliseconds: 900),
                    curve: Curves.easeOutCubic,
                    builder: (context, value, _) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: value,
                          minHeight: 4,
                          backgroundColor: AppColors.cardElevated,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            AppColors.orange,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// 2. HOME SCREEN (BABBEL-INSPIRED SPLIT CARDS, CIRCULAR BADGES & PILL CTAs)
// ============================================================================

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _ticketsMerged = 0;
  int _bestStreak = 0;
  int _selectedTab = 0; // 0 = All Lessons, 1 = Focused Modes

  @override
  void dispose() {
    TtsService.stop();
    super.dispose();
  }

  String _getRankFromStreak(int streak) {
    if (streak >= 16) return 'Principal';
    if (streak >= 10) return 'Tech Lead';
    if (streak >= 6) return 'Senior Dev';
    if (streak >= 3) return 'Mid Dev';
    return 'Junior';
  }

  void _launchPool({
    required List<WordQuestion> sourcePool,
    required String title,
    int? maxQuestions,
    bool timedBlitz = false,
  }) {
    List<WordQuestion> pool = List<WordQuestion>.from(sourcePool);

    if (maxQuestions != null && pool.length > maxQuestions) {
      pool.shuffle(Random());
      pool = pool.take(maxQuestions).toList();
    }

    Navigator.of(context).push(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 250),
        pageBuilder: (_, __, ___) => QuizScreen(
          questionsPool: pool,
          modeTitle: title,
          isTimedBlitz: timedBlitz,
          onSessionFinished: (score, sessionBestStreak) {
            setState(() {
              _ticketsMerged += score;
              if (sessionBestStreak > _bestStreak) {
                _bestStreak = sessionBestStreak;
              }
            });
          },
        ),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
            child: child,
          );
        },
      ),
    );
  }

  void _showReferenceModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        side: BorderSide(color: AppColors.border),
      ),
      builder: (ctx) {
        return DraggableScrollableSheet(
          initialChildSize: 0.85,
          minChildSize: 0.5,
          maxChildSize: 0.94,
          expand: false,
          builder: (_, scrollController) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.borderStrong,
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Expanded(
                        child: Text(
                          'Reference & Pronunciation',
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.4,
                            color: AppColors.paperWhite,
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          TtsService.stop();
                          Navigator.pop(ctx);
                        },
                        borderRadius: BorderRadius.circular(999),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.cardElevated,
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.border),
                          ),
                          child: const Icon(
                            Icons.close_rounded,
                            size: 18,
                            color: AppColors.paperWhite,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Tap any word pill to hear native English pronunciation.',
                    style: TextStyle(
                      fontSize: 13.5,
                      color: AppColors.paperMuted,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Expanded(
                    child: ListView.separated(
                      controller: scrollController,
                      itemCount: _allQuestions.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (_, idx) {
                        final item = _allQuestions[idx];
                        return Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.bg,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 9,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.orangeTint,
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    child: Text(
                                      (idx + 1).toString().padLeft(2, '0'),
                                      style: const TextStyle(
                                        fontFamily: 'monospace',
                                        fontSize: 11,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.orange,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      item.pairTitle,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.paperWhite,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Wrap(
                                spacing: 8,
                                runSpacing: 6,
                                children: item.options.map((word) {
                                  return InkWell(
                                    onTap: () => TtsService.speak(word),
                                    borderRadius: BorderRadius.circular(999),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColors.cardElevated,
                                        borderRadius:
                                            BorderRadius.circular(999),
                                        border: Border.all(
                                          color: AppColors.borderStrong,
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(
                                            Icons.volume_up_rounded,
                                            size: 15,
                                            color: AppColors.orange,
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            word,
                                            style: const TextStyle(
                                              fontFamily: 'monospace',
                                              fontSize: 13,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.paperWhite,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                item.explanation,
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  color: AppColors.paperWhite,
                                  height: 1.4,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                'Example: ${item.shortExample}',
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: AppColors.paperMuted,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.sizeOf(context).width < 600;
    final grammarAuditPool =
        _allQuestions.where((q) => q.isDifferentPartOfSpeech).toList();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 660),
            child: SingleChildScrollView(
              padding: EdgeInsets.all(isMobile ? 16 : 26),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Top Brand Greeting Row (Inspired by Screen 3: "Hi, Jamie" + circular action)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: const [
                              Icon(
                                Icons.auto_awesome_rounded,
                                size: 16,
                                color: AppColors.orange,
                              ),
                              SizedBox(width: 6),
                              Text(
                                'DevLexicon',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.orange,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'Hi, Developer',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.6,
                              color: AppColors.paperWhite,
                            ),
                          ),
                        ],
                      ),
                      InkWell(
                        onTap: () => _showReferenceModal(context),
                        borderRadius: BorderRadius.circular(999),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppColors.card,
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.border),
                          ),
                          child: const Icon(
                            Icons.menu_book_rounded,
                            size: 20,
                            color: AppColors.paperWhite,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Babbel Screen 1 Inspired Hero Card:
                  // Large Rounded Card + Circular ASCII Badges Row + Floating Rating/Stat Box
                  Container(
                    padding: EdgeInsets.all(isMobile ? 20 : 24),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: AppColors.border),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.35),
                          blurRadius: 18,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Developer English\nmade easy.',
                          style: TextStyle(
                            fontSize: isMobile ? 28 : 34,
                            fontWeight: FontWeight.w800,
                            height: 1.1,
                            letterSpacing: -0.9,
                            color: AppColors.paperWhite,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'with interactive code reviews, audio pronunciation and short drills.',
                          style: TextStyle(
                            fontSize: 14.5,
                            height: 1.45,
                            color: AppColors.paperMuted,
                          ),
                        ),
                        const SizedBox(height: 18),

                        // Row of Circular ASCII GIF Badges (mirrors Screen 1 circular language icons)
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              _buildCircularAsciiBadge(
                                frames: AsciiFrames.badgeGit,
                                label: 'Git',
                                onTap: () => _launchPool(
                                  sourcePool: _allQuestions
                                      .where((q) => q.setId == 'set_1')
                                      .toList(),
                                  title: 'Lesson 1: Core Dev & Git',
                                ),
                              ),
                              const SizedBox(width: 10),
                              _buildCircularAsciiBadge(
                                frames: AsciiFrames.badgeSec,
                                label: 'Cloud',
                                onTap: () => _launchPool(
                                  sourcePool: _allQuestions
                                      .where((q) => q.setId == 'set_2')
                                      .toList(),
                                  title: 'Lesson 2: Cloud & Security',
                                ),
                              ),
                              const SizedBox(width: 10),
                              _buildCircularAsciiBadge(
                                frames: AsciiFrames.badgeArc,
                                label: 'Arch',
                                onTap: () => _launchPool(
                                  sourcePool: _allQuestions
                                      .where((q) => q.setId == 'set_3')
                                      .toList(),
                                  title: 'Lesson 3: System Architecture',
                                ),
                              ),
                              const SizedBox(width: 10),
                              _buildCircularAsciiBadge(
                                frames: AsciiFrames.badgeSyn,
                                label: 'Syntax',
                                onTap: () => _launchPool(
                                  sourcePool: grammarAuditPool,
                                  title: 'Word Class Audit',
                                ),
                              ),
                              const SizedBox(width: 10),
                              _buildCircularAsciiBadge(
                                frames: AsciiFrames.badgeWav,
                                label: 'Audio',
                                isAccent: true,
                                onTap: () => _showReferenceModal(context),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Floating Summary Card inside Hero (mirrors "500k+ 5-Star Ratings" box)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.cardElevated,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.borderStrong),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '24 Word Pairs · $_ticketsMerged Merged',
                                      style: const TextStyle(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.paperWhite,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Row(
                                      children: [
                                        ...List.generate(
                                          5,
                                          (i) => Padding(
                                            padding:
                                                const EdgeInsets.only(right: 2),
                                            child: Icon(
                                              Icons.star_rounded,
                                              size: 16,
                                              color: (i == 0 ||
                                                      _ticketsMerged >= i * 5)
                                                  ? AppColors.orange
                                                  : AppColors.paperDim,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          _getRankFromStreak(_bestStreak),
                                          style: const TextStyle(
                                            fontFamily: 'monospace',
                                            fontSize: 11.5,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.paperMuted,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 10),
                              // Pill CTA Button
                              BabbelPillButton(
                                label: 'Start all',
                                filled: true,
                                onTap: () => _launchPool(
                                  sourcePool: _allQuestions,
                                  title: 'Full Course (24 Pairs)',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),

                  // Babbel Screen 3 Style Tab Bar ("Learning Plan" | "Practice Modes")
                  Row(
                    children: [
                      _buildTabItem(
                        label: 'Learning Plan',
                        active: _selectedTab == 0,
                        onTap: () => setState(() => _selectedTab = 0),
                      ),
                      const SizedBox(width: 20),
                      _buildTabItem(
                        label: 'Practice Modes',
                        active: _selectedTab == 1,
                        onTap: () => setState(() => _selectedTab = 1),
                      ),
                    ],
                  ),
                  const Divider(
                    height: 1,
                    thickness: 1,
                    color: AppColors.border,
                  ),
                  const SizedBox(height: 18),

                  // Section Heading with Chevron (mirrors "Greet people and say goodbye ^")
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _selectedTab == 0
                            ? 'Master confused developer words'
                            : 'Targeted skill workouts',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.3,
                          color: AppColors.paperWhite,
                        ),
                      ),
                      const Icon(
                        Icons.keyboard_arrow_up_rounded,
                        color: AppColors.paperMuted,
                        size: 22,
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // BABBEL SPLIT-PANEL LESSON CARDS (Two-tone horizontal cards with pill CTA)
                  if (_selectedTab == 0) ...[
                    ...List.generate(_questionSets.length, (i) {
                      final setMeta = _questionSets[i];
                      final setPool = _allQuestions
                          .where((q) => q.setId == setMeta.id)
                          .toList();
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: BabbelSplitCard(
                          leftTag: setMeta.indexLabel,
                          leftFooter: '8 tickets',
                          asciiFrames: setMeta.asciiArt,
                          isHighlighted: i == 0,
                          title: setMeta.title,
                          description: setMeta.subtitle,
                          buttonLabel: i == 0 ? 'Start now' : 'Start',
                          buttonFilled: i == 0,
                          onTap: () => _launchPool(
                            sourcePool: setPool,
                            title: '${setMeta.indexLabel}: ${setMeta.title}',
                          ),
                        ),
                      );
                    }),
                  ] else ...[
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: BabbelSplitCard(
                        leftTag: 'Grammar',
                        leftFooter: '${grammarAuditPool.length} pairs',
                        asciiFrames: AsciiFrames.modeGrammarArt,
                        isHighlighted: false,
                        title: 'Word Class Audit',
                        description:
                            'Distinguish verbs from nouns, adjectives and contractions in context.',
                        buttonLabel: 'Start',
                        buttonFilled: false,
                        onTap: () => _launchPool(
                          sourcePool: grammarAuditPool,
                          title: 'Word Class Audit',
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: BabbelSplitCard(
                        leftTag: '15s Blitz',
                        leftFooter: '8 tickets',
                        asciiFrames: AsciiFrames.modeBlitzArt,
                        isHighlighted: true,
                        title: 'Timed Production Outage',
                        description:
                            '15 seconds per ticket. Fix urgent typos before deployment.',
                        buttonLabel: 'Start now',
                        buttonFilled: true,
                        onTap: () => _launchPool(
                          sourcePool: _allQuestions,
                          title: 'Timed Outage (15s)',
                          maxQuestions: 8,
                          timedBlitz: true,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: BabbelSplitCard(
                        leftTag: 'Audio TTS',
                        leftFooter: '24 pairs',
                        asciiFrames: AsciiFrames.modeAudioArt,
                        isHighlighted: false,
                        title: 'Pronunciation & Glossary',
                        description:
                            'Listen to native pronunciation and review grammar rules.',
                        buttonLabel: 'Open',
                        buttonFilled: false,
                        onTap: () => _showReferenceModal(context),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabItem({
    required String label,
    required bool active,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: active ? FontWeight.w800 : FontWeight.w600,
                color: active ? AppColors.paperWhite : AppColors.paperMuted,
              ),
            ),
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: 2.5,
            width: active ? 42 : 0,
            decoration: BoxDecoration(
              color: AppColors.orange,
              borderRadius: BorderRadius.circular(999),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCircularAsciiBadge({
    required List<String> frames,
    required String label,
    required VoidCallback onTap,
    bool isAccent = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Column(
        children: [
          Container(
            width: 54,
            height: 54,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isAccent ? AppColors.orange : AppColors.cardElevated,
              shape: BoxShape.circle,
              border: Border.all(
                color: isAccent ? AppColors.orange : AppColors.borderStrong,
                width: 1.5,
              ),
            ),
            child: AsciiGifIcon(
              frames: frames,
              fontSize: 10,
              color: isAccent ? AppColors.bg : AppColors.orange,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppColors.paperMuted,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// BABBEL-STYLE TWO-PANEL SPLIT LESSON CARD WIDGET
// ============================================================================

class BabbelSplitCard extends StatefulWidget {
  final String leftTag;
  final String leftFooter;
  final List<String> asciiFrames;
  final bool isHighlighted;
  final String title;
  final String description;
  final String buttonLabel;
  final bool buttonFilled;
  final VoidCallback onTap;

  const BabbelSplitCard({
    super.key,
    required this.leftTag,
    required this.leftFooter,
    required this.asciiFrames,
    required this.isHighlighted,
    required this.title,
    required this.description,
    required this.buttonLabel,
    required this.buttonFilled,
    required this.onTap,
  });

  @override
  State<BabbelSplitCard> createState() => _BabbelSplitCardState();
}

class _BabbelSplitCardState extends State<BabbelSplitCard> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.sizeOf(context).width < 520;
    final double leftWidth = isMobile ? 114 : 132;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) {
          setState(() => _pressed = false);
          widget.onTap();
        },
        onTapCancel: () => setState(() => _pressed = false),
        child: AnimatedScale(
          scale: _pressed ? 0.985 : 1.0,
          duration: const Duration(milliseconds: 90),
          curve: Curves.easeOut,
          child: Container(
            decoration: BoxDecoration(
              color: _hovered ? AppColors.cardHover : AppColors.card,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: _hovered ? AppColors.borderStrong : AppColors.border,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.28),
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            clipBehavior: Clip.antiAlias,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 138),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Left Tinted Panel (Babbel signature colored block with ASCII motif)
                  Container(
                    width: leftWidth,
                    constraints: const BoxConstraints(minHeight: 138),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: widget.isHighlighted
                          ? AppColors.orangeTint
                          : AppColors.cardElevated,
                      border: const Border(
                        right: BorderSide(color: AppColors.border, width: 1),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          widget.leftTag,
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.2,
                            color: widget.isHighlighted
                                ? AppColors.orange
                                : AppColors.paperWhite,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Center(
                            child: AsciiGifIcon(
                              frames: widget.asciiFrames,
                              fontSize: 10.5,
                              color: widget.isHighlighted
                                  ? AppColors.orange
                                  : AppColors.paperMuted,
                            ),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              widget.leftFooter,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: AppColors.paperMuted,
                              ),
                            ),
                            Icon(
                              widget.isHighlighted
                                  ? Icons.bolt_rounded
                                  : Icons.check_circle_outline_rounded,
                              size: 16,
                              color: widget.isHighlighted
                                  ? AppColors.orange
                                  : AppColors.paperDim,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Right Content Panel + Bottom-Right Pill Button
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.title,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.2,
                                  color: AppColors.paperWhite,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                widget.description,
                                style: const TextStyle(
                                  fontSize: 13,
                                  height: 1.38,
                                  color: AppColors.paperMuted,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Align(
                            alignment: Alignment.centerRight,
                            child: BabbelPillButton(
                              label: widget.buttonLabel,
                              filled: widget.buttonFilled,
                              onTap: widget.onTap,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Signature Babbel Pill Button (`borderRadius: 999`)
class BabbelPillButton extends StatelessWidget {
  final String label;
  final bool filled;
  final VoidCallback onTap;

  const BabbelPillButton({
    super.key,
    required this.label,
    required this.filled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: filled ? AppColors.paperWhite : Colors.transparent,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: filled ? AppColors.paperWhite : AppColors.borderStrong,
            width: 1.3,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w800,
            color: filled ? AppColors.bg : AppColors.paperWhite,
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// 3. QUIZ SCREEN (BABBEL DIALOGUE BUBBLES + FLOATING AUDIO BAR)
// ============================================================================

class QuizScreen extends StatefulWidget {
  final List<WordQuestion> questionsPool;
  final String modeTitle;
  final bool isTimedBlitz;
  final void Function(int score, int bestStreak)? onSessionFinished;

  const QuizScreen({
    super.key,
    required this.questionsPool,
    required this.modeTitle,
    this.isTimedBlitz = false,
    this.onSessionFinished,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen>
    with SingleTickerProviderStateMixin {
  final Random _random = Random();
  final FocusNode _keyboardFocusNode = FocusNode();

  late List<WordQuestion> _questions;
  late List<String> _currentOptions;
  final List<WordQuestion> _missedQuestions = [];
  final Map<String, bool> _roundResults = {};

  AnimationController? _blitzTimerController;

  int _currentIndex = 0;
  int _score = 0;
  int _streak = 0;
  int _bestStreak = 0;
  int _wrongShakeTrigger = 0;
  int _sessionSeed = 0;
  String? _selectedAnswer;
  bool _timedOut = false;
  bool _isFinished = false;

  @override
  void initState() {
    super.initState();
    if (widget.isTimedBlitz) {
      _blitzTimerController = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 15),
      )..addStatusListener((status) {
          if (status == AnimationStatus.completed &&
              _selectedAnswer == null &&
              !_isFinished) {
            _handleTimeout();
          }
        });
    }
    _startNewSession(widget.questionsPool);
  }

  @override
  void dispose() {
    _keyboardFocusNode.dispose();
    _blitzTimerController?.dispose();
    TtsService.stop();
    super.dispose();
  }

  String _liveRank(int streak) {
    if (streak >= 16) return 'Principal';
    if (streak >= 10) return 'Tech Lead';
    if (streak >= 6) return 'Senior Dev';
    if (streak >= 3) return 'Mid Dev';
    return 'Junior';
  }

  void _startNewSession(List<WordQuestion> sourceList) {
    TtsService.stop();
    _questions = List<WordQuestion>.from(sourceList)..shuffle(_random);
    _missedQuestions.clear();
    _roundResults.clear();
    _currentIndex = 0;
    _score = 0;
    _streak = 0;
    _bestStreak = 0;
    _selectedAnswer = null;
    _timedOut = false;
    _isFinished = false;
    _sessionSeed++;
    _shuffleCurrentOptions();
    _restartBlitzTimer();
  }

  void _restartBlitzTimer() {
    if (_blitzTimerController != null) {
      _blitzTimerController!.reset();
      _blitzTimerController!.forward();
    }
  }

  void _shuffleCurrentOptions() {
    _currentOptions = List<String>.from(_questions[_currentIndex].options)
      ..shuffle(_random);
  }

  void _handleTimeout() {
    if (_selectedAnswer != null) return;
    final currentQ = _questions[_currentIndex];
    setState(() {
      _selectedAnswer = '__TIMEOUT__';
      _timedOut = true;
      _streak = 0;
      _wrongShakeTrigger++;
      _roundResults[currentQ.pairTitle] = false;
      if (!_missedQuestions.contains(currentQ)) {
        _missedQuestions.add(currentQ);
      }
    });
  }

  void _handleAnswer(String option) {
    if (_selectedAnswer != null) return;
    _blitzTimerController?.stop();

    final currentQ = _questions[_currentIndex];
    final bool correct = option == currentQ.correctAnswer;

    setState(() {
      _selectedAnswer = option;
      _timedOut = false;
      _roundResults[currentQ.pairTitle] = correct;
      if (correct) {
        _score++;
        _streak++;
        if (_streak > _bestStreak) {
          _bestStreak = _streak;
        }
      } else {
        _streak = 0;
        _wrongShakeTrigger++;
        if (!_missedQuestions.contains(currentQ)) {
          _missedQuestions.add(currentQ);
        }
      }
    });
  }

  void _nextQuestion() {
    TtsService.stop();
    if (_currentIndex + 1 < _questions.length) {
      setState(() {
        _currentIndex++;
        _selectedAnswer = null;
        _timedOut = false;
        _shuffleCurrentOptions();
      });
      _restartBlitzTimer();
    } else {
      _blitzTimerController?.stop();
      setState(() {
        _isFinished = true;
      });
      widget.onSessionFinished?.call(_score, _bestStreak);
    }
  }

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;

    final key = event.logicalKey;

    if (key == LogicalKeyboardKey.keyR) {
      setState(() => _startNewSession(widget.questionsPool));
      return KeyEventResult.handled;
    }

    if (_isFinished) return KeyEventResult.ignored;

    if (_selectedAnswer == null) {
      if ((key == LogicalKeyboardKey.keyA ||
              key == LogicalKeyboardKey.digit1) &&
          _currentOptions.isNotEmpty) {
        _handleAnswer(_currentOptions[0]);
        return KeyEventResult.handled;
      }
      if ((key == LogicalKeyboardKey.keyB ||
              key == LogicalKeyboardKey.digit2) &&
          _currentOptions.length > 1) {
        _handleAnswer(_currentOptions[1]);
        return KeyEventResult.handled;
      }
      if ((key == LogicalKeyboardKey.keyC ||
              key == LogicalKeyboardKey.digit3) &&
          _currentOptions.length > 2) {
        _handleAnswer(_currentOptions[2]);
        return KeyEventResult.handled;
      }
    } else {
      if (key == LogicalKeyboardKey.enter || key == LogicalKeyboardKey.space) {
        _nextQuestion();
        return KeyEventResult.handled;
      }
    }

    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.sizeOf(context).width < 600;
    final currentQuestion = _questions[_currentIndex];
    final double progress = (_currentIndex + (_selectedAnswer != null ? 1 : 0)) /
        _questions.length;

    return Focus(
      focusNode: _keyboardFocusNode,
      autofocus: true,
      onKeyEvent: _handleKeyEvent,
      child: Scaffold(
        backgroundColor: AppColors.bg,
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: _isFinished
                  ? _buildSummaryView(isMobile)
                  : Column(
                      children: [
                        _buildTopHeader(progress, isMobile),
                        if (widget.isTimedBlitz &&
                            _blitzTimerController != null)
                          _buildBlitzTimerBar(),
                        Expanded(
                          child: SingleChildScrollView(
                            padding: EdgeInsets.fromLTRB(
                              isMobile ? 16 : 24,
                              8,
                              isMobile ? 16 : 24,
                              24,
                            ),
                            child: ShakeWidget(
                              key: ValueKey(
                                'ticket_${_sessionSeed}_$_currentIndex',
                              ),
                              shakeTrigger: _wrongShakeTrigger,
                              child: _buildTicketBody(
                                currentQuestion,
                                isMobile,
                              ),
                            ),
                          ),
                        ),
                        if (_selectedAnswer != null)
                          _buildLinterFeedbackBanner(
                            currentQuestion,
                            isMobile,
                          ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBlitzTimerBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      child: AnimatedBuilder(
        animation: _blitzTimerController!,
        builder: (context, _) {
          final remaining = 1.0 - _blitzTimerController!.value;
          final secondsLeft = (remaining * 15).ceil();
          final Color barColor =
              remaining > 0.3 ? AppColors.orange : AppColors.errorRed;
          return Row(
            children: [
              Text(
                '${secondsLeft.toString().padLeft(2, '0')}s',
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                  color: barColor,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: remaining,
                    minHeight: 4,
                    backgroundColor: AppColors.cardElevated,
                    valueColor: AlwaysStoppedAnimation<Color>(barColor),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTopHeader(double progress, bool isMobile) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        isMobile ? 16 : 24,
        isMobile ? 12 : 18,
        isMobile ? 16 : 24,
        10,
      ),
      child: Row(
        children: [
          _buildCircleButton(
            icon: Icons.chevron_left_rounded,
            tooltip: 'Back',
            onTap: () => Navigator.of(context).pop(),
          ),
          const SizedBox(width: 8),
          _buildCircleButton(
            icon: Icons.refresh_rounded,
            tooltip: 'Restart [R]',
            onTap: () =>
                setState(() => _startNewSession(widget.questionsPool)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: progress.clamp(0.0, 1.0),
                minHeight: 5,
                backgroundColor: AppColors.cardElevated,
                valueColor:
                    const AlwaysStoppedAnimation<Color>(AppColors.orange),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
            decoration: BoxDecoration(
              color: _streak > 0 ? AppColors.orangeTint : AppColors.card,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: _streak > 0 ? AppColors.orange : AppColors.border,
              ),
            ),
            child: Text(
              '${_streak}x',
              style: TextStyle(
                fontFamily: 'monospace',
                fontWeight: FontWeight.w800,
                fontSize: 12,
                color: _streak > 0 ? AppColors.orange : AppColors.paperMuted,
              ),
            ),
          ),
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: AppColors.border),
            ),
            child: Text(
              '$_score/${_questions.length}',
              style: const TextStyle(
                fontFamily: 'monospace',
                fontWeight: FontWeight.w800,
                fontSize: 12,
                color: AppColors.paperWhite,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCircleButton({
    required IconData icon,
    required String tooltip,
    required VoidCallback onTap,
  }) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.card,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.border),
          ),
          child: Icon(icon, color: AppColors.paperWhite, size: 19),
        ),
      ),
    );
  }

  Widget _buildTicketBody(WordQuestion question, bool isMobile) {
    final bool hasAnswered = _selectedAnswer != null;
    final bool isCorrect = _selectedAnswer == question.correctAnswer;

    final String sentenceToSpeak = hasAnswered
        ? question.sentence.replaceAll('_____', question.correctAnswer)
        : question.sentence;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Centered Babbel-style Lesson Step Caption ("Complete the sentence")
        Text(
          'TICKET ${(_currentIndex + 1).toString().padLeft(2, '0')} OF ${_questions.length.toString().padLeft(2, '0')}',
          style: const TextStyle(
            fontFamily: 'monospace',
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.0,
            color: AppColors.paperMuted,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Complete the code review',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: isMobile ? 21 : 25,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
            color: AppColors.paperWhite,
          ),
        ),
        const SizedBox(height: 18),

        // BABBEL SCREEN 4 DIALOGUE BUBBLE + CIRCULAR AVATAR
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.orangeTint,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.orange, width: 1.5),
              ),
              child: const Text(
                'PR',
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: AppColors.orange,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Container(
                padding: EdgeInsets.all(isMobile ? 16 : 20),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(6),
                    topRight: Radius.circular(20),
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                  border: Border.all(color: AppColors.border),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.25),
                      blurRadius: 12,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      question.fileContext,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.paperMuted,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildHighlightedSentence(
                      sentence: question.sentence,
                      selectedAnswer: _timedOut ? null : _selectedAnswer,
                      isCorrect: isCorrect,
                      isMobile: isMobile,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),

        // BABBEL SCREEN 2 & 4 FLOATING ELEVATED AUDIO BAR ("¿Cómo estás?" style card)
        InkWell(
          onTap: () => TtsService.speak(sentenceToSpeak),
          borderRadius: BorderRadius.circular(18),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            decoration: BoxDecoration(
              color: AppColors.cardElevated,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.borderStrong),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.32),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.border),
                  ),
                  child: const Icon(
                    Icons.volume_up_rounded,
                    size: 18,
                    color: AppColors.orange,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        question.pairTitle,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: AppColors.paperWhite,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        question.grammarNote,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.paperMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                const AsciiGifIcon(
                  frames: AsciiFrames.miniAudioWave,
                  fontSize: 11,
                  color: AppColors.orange,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),

        // ROUNDED BABBEL CHOICE CARDS
        ...List.generate(_currentOptions.length, (index) {
          final String option = _currentOptions[index];
          final String letterBadge = String.fromCharCode(65 + index);

          Color cardBg = AppColors.card;
          Color borderCol = AppColors.border;
          Color circleBg = AppColors.cardElevated;
          Color circleText = AppColors.paperWhite;

          if (hasAnswered) {
            if (option == question.correctAnswer) {
              cardBg = AppColors.passSurface;
              borderCol = AppColors.passGreen;
              circleBg = AppColors.passGreen;
              circleText = AppColors.bg;
            } else if (option == _selectedAnswer) {
              cardBg = AppColors.errorSurface;
              borderCol = AppColors.errorRed;
              circleBg = AppColors.errorRed;
              circleText = AppColors.paperWhite;
            }
          }

          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: InkWell(
              onTap: hasAnswered ? null : () => _handleAnswer(option),
              borderRadius: BorderRadius.circular(18),
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: isMobile ? 14 : 16,
                ),
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: borderCol,
                    width: hasAnswered &&
                            (option == question.correctAnswer ||
                                option == _selectedAnswer)
                        ? 1.8
                        : 1.0,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: circleBg,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: hasAnswered
                              ? Colors.transparent
                              : AppColors.borderStrong,
                        ),
                      ),
                      child: Text(
                        letterBadge,
                        style: TextStyle(
                          fontFamily: 'monospace',
                          fontWeight: FontWeight.w800,
                          fontSize: 13,
                          color: circleText,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        option,
                        style: TextStyle(
                          fontFamily: 'monospace',
                          fontSize: isMobile ? 17.5 : 19,
                          fontWeight: FontWeight.w800,
                          color: AppColors.paperWhite,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () => TtsService.speak(option),
                      borderRadius: BorderRadius.circular(999),
                      child: Container(
                        padding: const EdgeInsets.all(7),
                        decoration: BoxDecoration(
                          color: AppColors.cardElevated,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.volume_up_rounded,
                          color: AppColors.paperMuted,
                          size: 17,
                        ),
                      ),
                    ),
                    if (hasAnswered && option == question.correctAnswer)
                      const Padding(
                        padding: EdgeInsets.only(left: 8),
                        child: Icon(
                          Icons.check_circle_rounded,
                          color: AppColors.passGreen,
                          size: 22,
                        ),
                      ),
                    if (hasAnswered &&
                        option == _selectedAnswer &&
                        option != question.correctAnswer)
                      const Padding(
                        padding: EdgeInsets.only(left: 8),
                        child: Icon(
                          Icons.cancel_rounded,
                          color: AppColors.errorRed,
                          size: 22,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildHighlightedSentence({
    required String sentence,
    required String? selectedAnswer,
    required bool isCorrect,
    required bool isMobile,
  }) {
    final parts = sentence.split('_____');
    final double fontSize = isMobile ? 17.5 : 19.5;

    final Color slotBg = selectedAnswer == null
        ? AppColors.orangeTint
        : (isCorrect ? AppColors.passSurface : AppColors.errorSurface);
    final Color slotBorder = selectedAnswer == null
        ? AppColors.orange
        : (isCorrect ? AppColors.passGreen : AppColors.errorRed);
    final Color slotText =
        selectedAnswer == null ? AppColors.orange : AppColors.paperWhite;

    return Text.rich(
      TextSpan(
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w500,
          height: 1.58,
          color: AppColors.paperWhite,
        ),
        children: [
          if (parts.isNotEmpty) TextSpan(text: parts[0]),
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 5),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
              decoration: BoxDecoration(
                color: slotBg,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: slotBorder, width: 1.5),
              ),
              child: Text(
                selectedAnswer ?? '        ',
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: fontSize - 1,
                  fontWeight: FontWeight.w800,
                  color: slotText,
                ),
              ),
            ),
          ),
          if (parts.length > 1) TextSpan(text: parts[1]),
        ],
      ),
    );
  }

  Widget _buildLinterFeedbackBanner(WordQuestion question, bool isMobile) {
    final bool isCorrect = _selectedAnswer == question.correctAnswer;
    final Color bannerBg =
        isCorrect ? AppColors.passSurface : AppColors.errorSurface;
    final Color accentCol =
        isCorrect ? AppColors.passGreen : AppColors.errorRed;

    final String statusHeadline = isCorrect
        ? 'Great job! Clean commit'
        : (_timedOut
            ? 'Time expired · "${question.correctAnswer}"'
            : 'Expected "${question.correctAnswer}"');

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        isMobile ? 20 : 26,
        18,
        isMobile ? 20 : 26,
        isMobile ? 20 : 24,
      ),
      decoration: BoxDecoration(
        color: bannerBg,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: Border(
          top: BorderSide(color: accentCol, width: 1.5),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.bg.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: accentCol.withOpacity(0.5)),
                ),
                child: AsciiGifIcon(
                  frames: isCorrect
                      ? AsciiFrames.linterPassGif
                      : AsciiFrames.linterErrorGif,
                  fontSize: 10.5,
                  lineHeight: 1.15,
                  color: accentCol,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      statusHeadline,
                      style: TextStyle(
                        fontSize: isMobile ? 15.5 : 17,
                        fontWeight: FontWeight.w800,
                        color: accentCol,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      question.explanation,
                      style: const TextStyle(
                        fontSize: 13.5,
                        height: 1.38,
                        color: AppColors.paperWhite,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Example: ${question.shortExample}',
            style: const TextStyle(
              fontSize: 12.5,
              color: AppColors.paperMuted,
            ),
          ),
          const SizedBox(height: 16),
          InkWell(
            onTap: _nextQuestion,
            borderRadius: BorderRadius.circular(999),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 15),
              decoration: BoxDecoration(
                color: isCorrect ? AppColors.paperWhite : AppColors.orange,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Center(
                child: Text(
                  _currentIndex + 1 < _questions.length
                      ? 'Continue'
                      : 'View Summary',
                  style: const TextStyle(
                    color: AppColors.bg,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------------------------------
  // 4. SUMMARY VIEW (BABBEL ROUNDED COMPLETION CARD + PILL BUTTONS)
  // --------------------------------------------------------------------------
  Widget _buildSummaryView(bool isMobile) {
    final int targetPercentage = ((_score / _questions.length) * 100).round();
    final bool highPass = targetPercentage >= 75;

    return SingleChildScrollView(
      padding: EdgeInsets.all(isMobile ? 20 : 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: EdgeInsets.all(isMobile ? 20 : 26),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.border),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.35),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: AppColors.cardElevated,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color:
                          highPass ? AppColors.orange : AppColors.borderStrong,
                    ),
                  ),
                  child: AsciiGifIcon(
                    frames: highPass
                        ? AsciiFrames.rocketCelebration
                        : AsciiFrames.patchWrenchGif,
                    fontSize: 11.5,
                    lineHeight: 1.15,
                    color:
                        highPass ? AppColors.orange : AppColors.paperWhite,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  highPass ? 'Lesson complete!' : 'Good practice!',
                  style: TextStyle(
                    fontSize: isMobile ? 26 : 30,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.7,
                    color: AppColors.paperWhite,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Peak rank reached: ${_liveRank(_bestStreak)}',
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.paperMuted,
                  ),
                ),
                const SizedBox(height: 18),

                // Floating Stats Pill Card (mirrors Screen 1 rating card)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: AppColors.cardElevated,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.borderStrong),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatCol('$_score/${_questions.length}', 'Score',
                          isOrange: true),
                      _buildStatCol('$targetPercentage%', 'Accuracy'),
                      _buildStatCol('${_bestStreak}x', 'Streak'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          if (_missedQuestions.isNotEmpty) ...[
            InkWell(
              onTap: () => setState(() => _startNewSession(_missedQuestions)),
              borderRadius: BorderRadius.circular(999),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 15),
                decoration: BoxDecoration(
                  color: AppColors.orange,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Center(
                  child: Text(
                    'Review ${_missedQuestions.length} Missed Pairs',
                    style: const TextStyle(
                      color: AppColors.bg,
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],

          InkWell(
            onTap: () => setState(() => _startNewSession(widget.questionsPool)),
            borderRadius: BorderRadius.circular(999),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 15),
              decoration: BoxDecoration(
                color: AppColors.paperWhite,
                borderRadius: BorderRadius.circular(999),
              ),
              child: const Center(
                child: Text(
                  'Repeat Lesson',
                  style: TextStyle(
                    color: AppColors.bg,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),

          InkWell(
            onTap: () => Navigator.of(context).pop(),
            borderRadius: BorderRadius.circular(999),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 15),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: AppColors.borderStrong),
              ),
              child: const Center(
                child: Text(
                  'Back to Learning Plan',
                  style: TextStyle(
                    color: AppColors.paperWhite,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),

          const Text(
            'Lesson Summary',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: AppColors.paperWhite,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _roundResults.entries.map((entry) {
              final ok = entry.value;
              return Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: ok ? AppColors.passGreen : AppColors.errorRed,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      ok ? Icons.check_circle_rounded : Icons.cancel_rounded,
                      size: 15,
                      color: ok ? AppColors.passGreen : AppColors.errorRed,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      entry.key,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.paperWhite,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCol(String value, String label, {bool isOrange = false}) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontFamily: 'monospace',
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: isOrange ? AppColors.orange : AppColors.paperWhite,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.paperMuted,
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// 5. SYNCHRONIZED ASCII GIF WIDGET & SHAKE FEEDBACK
// ============================================================================

class AsciiGifIcon extends StatelessWidget {
  final List<String> frames;
  final double fontSize;
  final double lineHeight;
  final Color color;

  const AsciiGifIcon({
    super.key,
    required this.frames,
    this.fontSize = 11.0,
    this.lineHeight = 1.15,
    this.color = AppColors.orange,
  });

  @override
  Widget build(BuildContext context) {
    if (frames.isEmpty) return const SizedBox.shrink();

    return RepaintBoundary(
      child: ValueListenableBuilder<int>(
        valueListenable: AsciiClock.tick,
        builder: (context, tickValue, _) {
          final String frameText = frames[tickValue % frames.length];
          return Text(
            frameText,
            textAlign: TextAlign.center,
            softWrap: false,
            style: TextStyle(
              fontFamily: 'monospace',
              fontSize: fontSize,
              height: lineHeight,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          );
        },
      ),
    );
  }
}

class ShakeWidget extends StatefulWidget {
  final Widget child;
  final int shakeTrigger;

  const ShakeWidget({
    super.key,
    required this.child,
    required this.shakeTrigger,
  });

  @override
  State<ShakeWidget> createState() => _ShakeWidgetState();
}

class _ShakeWidgetState extends State<ShakeWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _offsetAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _offsetAnim = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0, end: -6), weight: 1),
      TweenSequenceItem(tween: Tween(begin: -6, end: 6), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 6, end: -4), weight: 2),
      TweenSequenceItem(tween: Tween(begin: -4, end: 4), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 4, end: 0), weight: 1),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void didUpdateWidget(covariant ShakeWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.shakeTrigger != oldWidget.shakeTrigger &&
        widget.shakeTrigger > 0) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _offsetAnim,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(_offsetAnim.value, 0),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}
