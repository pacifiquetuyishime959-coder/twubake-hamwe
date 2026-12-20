import 'package:flutter/material.dart';
import 'data/twubake_data.dart';

void main() {
  runApp(const TwubakeHamweApp());
}

class TwubakeHamweApp extends StatefulWidget {
  const TwubakeHamweApp({super.key});

  @override
  State<TwubakeHamweApp> createState() => _TwubakeHamweAppState();
}

class _TwubakeHamweAppState extends State<TwubakeHamweApp> {
  bool _isKirundi = true;
  bool _entered = false;
  final List<TwubakeJob> _jobs = initialTwubakeJobs
      .map((j) => TwubakeJob(
            id: j.id,
            titleFr: j.titleFr,
            titleRn: j.titleRn,
            employer: j.employer,
            location: j.location,
            category: j.category,
            applied: j.applied,
          ))
      .toList();
  final List<TwubakeTraining> _trainings = initialTwubakeTrainings
      .map((t) => TwubakeTraining(
            id: t.id,
            titleFr: t.titleFr,
            titleRn: t.titleRn,
            center: t.center,
            duration: t.duration,
            requested: t.requested,
          ))
      .toList();
  final List<String> _reports = [];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Twubake Hamwe',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6D4C41),
          primary: const Color(0xFF6D4C41),
          secondary: const Color(0xFF2E7D32),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF9F6F2),
      ),
      home: !_entered
          ? TwubakeWelcomeScreen(
              isKirundi: _isKirundi,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onEnter: () => setState(() => _entered = true),
            )
          : TwubakeMainShell(
              isKirundi: _isKirundi,
              jobs: _jobs,
              trainings: _trainings,
              reports: _reports,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onToggleJob: (i) => setState(() => _jobs[i].applied = !_jobs[i].applied),
              onToggleTraining: (i) => setState(() => _trainings[i].requested = !_trainings[i].requested),
              onAddReport: (msg) => setState(() => _reports.insert(0, msg)),
              onBackHome: () => setState(() => _entered = false),
            ),
    );
  }
}

class TwubakeWelcomeScreen extends StatelessWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;
  final VoidCallback onEnter;

  const TwubakeWelcomeScreen({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
    required this.onEnter,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF4E342E), Color(0xFF2E7D32)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'TWUBAKE HAMWE',
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rn
                        ? '« Nta ngabirano idakwiye kwibagirwa. Umuryango wose urafise ikibanza mu iterambere ry’Uburundi. »'
                        : '« Aucun talent ne doit être oublié. Chaque communauté mérite sa place dans le développement du Burundi. »',
                    style: const TextStyle(color: Color(0xFFFFE082), fontSize: 13.5, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rn
                        ? 'Kaze kuri Twubake Hamwe. Ronka akazi, wige umwuga, ugurishe ivyo uhingura kandi umenye uburenganzira bwawe.'
                        : 'Découvrez vos compétences, accédez aux opportunités et participez à une communauté où chaque personne compte.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.35),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              rn ? 'Hitamwo ururimi' : 'Choisir la langue',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => onLanguageChanged(s.first),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 54,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6D4C41),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.work_outline),
                label: Text(
                  rn ? 'RONKA AMAHIRWE' : 'TROUVER UNE OPPORTUNITÉ',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                onPressed: onEnter,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TwubakeMainShell extends StatefulWidget {
  final bool isKirundi;
  final List<TwubakeJob> jobs;
  final List<TwubakeTraining> trainings;
  final List<String> reports;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<int> onToggleJob;
  final ValueChanged<int> onToggleTraining;
  final ValueChanged<String> onAddReport;
  final VoidCallback onBackHome;

  const TwubakeMainShell({
    super.key,
    required this.isKirundi,
    required this.jobs,
    required this.trainings,
    required this.reports,
    required this.onLanguageChanged,
    required this.onToggleJob,
    required this.onToggleTraining,
    required this.onAddReport,
    required this.onBackHome,
  });

  @override
  State<TwubakeMainShell> createState() => _TwubakeMainShellState();
}

class _TwubakeMainShellState extends State<TwubakeMainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      TwubakeJobsScreen(isKirundi: rn, jobs: widget.jobs, onToggleJob: widget.onToggleJob),
      TwubakeTrainingsScreen(isKirundi: rn, trainings: widget.trainings, onToggleTraining: widget.onToggleTraining),
      TwubakeMarketScreen(isKirundi: rn),
      TwubakeRightsAndAdminScreen(
        isKirundi: rn,
        jobs: widget.jobs,
        trainings: widget.trainings,
        reports: widget.reports,
        onAddReport: widget.onAddReport,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF6D4C41),
        foregroundColor: Colors.white,
        title: const Text('Twubake Hamwe', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.home_outlined), onPressed: widget.onBackHome),
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFF6D4C41), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.work_outline),
            selectedIcon: const Icon(Icons.work),
            label: rn ? 'Akazi' : 'Emplois',
          ),
          NavigationDestination(
            icon: const Icon(Icons.school_outlined),
            selectedIcon: const Icon(Icons.school),
            label: rn ? 'Imyuga' : 'Formations',
          ),
          NavigationDestination(
            icon: const Icon(Icons.storefront_outlined),
            selectedIcon: const Icon(Icons.storefront),
            label: rn ? 'Isoko' : 'Marché',
          ),
          NavigationDestination(
            icon: const Icon(Icons.gavel_outlined),
            selectedIcon: const Icon(Icons.gavel),
            label: rn ? 'Uburenganzira' : 'Droits',
          ),
        ],
      ),
    );
  }
}

class TwubakeJobsScreen extends StatelessWidget {
  final bool isKirundi;
  final List<TwubakeJob> jobs;
  final ValueChanged<int> onToggleJob;

  const TwubakeJobsScreen({
    super.key,
    required this.isKirundi,
    required this.jobs,
    required this.onToggleJob,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: jobs.length,
      itemBuilder: (context, i) {
        final j = jobs[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFEBE9),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(j.category, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: Color(0xFF4E342E))),
                ),
                const SizedBox(height: 8),
                Text(rn ? j.titleRn : j.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15.5)),
                const SizedBox(height: 4),
                Text('📍 ${j.location} · ${j.employer}', style: const TextStyle(fontSize: 12.5, color: Colors.black54)),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: j.applied ? const Color(0xFF2E7D32) : const Color(0xFF6D4C41),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () => onToggleJob(i),
                    child: Text(j.applied ? (rn ? 'Wasavye ✓' : 'Candidature envoyée ✓') : (rn ? 'Saba akazi' : 'Postuler')),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class TwubakeTrainingsScreen extends StatelessWidget {
  final bool isKirundi;
  final List<TwubakeTraining> trainings;
  final ValueChanged<int> onToggleTraining;

  const TwubakeTrainingsScreen({
    super.key,
    required this.isKirundi,
    required this.trainings,
    required this.onToggleTraining,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: trainings.length,
      itemBuilder: (context, i) {
        final t = trainings[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            contentPadding: const EdgeInsets.all(14),
            title: Text(rn ? t.titleRn : t.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            subtitle: Text('${t.center}\n${t.duration}'),
            isThreeLine: true,
            trailing: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: t.requested ? const Color(0xFF2E7D32) : const Color(0xFF6D4C41),
                foregroundColor: Colors.white,
              ),
              onPressed: () => onToggleTraining(i),
              child: Text(t.requested ? '✓' : (rn ? 'Kwiga' : 'Demander')),
            ),
          ),
        );
      },
    );
  }
}

class TwubakeMarketScreen extends StatelessWidget {
  final bool isKirundi;
  const TwubakeMarketScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: initialTwubakeProducts.length,
      itemBuilder: (context, i) {
        final p = initialTwubakeProducts[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Color(0xFFEFEBE9),
              child: Icon(Icons.storefront, color: Color(0xFF6D4C41)),
            ),
            title: Text(rn ? p.nameRn : p.nameFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5)),
            subtitle: Text('${p.seller} · ${p.location}'),
            trailing: Text(p.price, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2E7D32))),
          ),
        );
      },
    );
  }
}

class TwubakeRightsAndAdminScreen extends StatefulWidget {
  final bool isKirundi;
  final List<TwubakeJob> jobs;
  final List<TwubakeTraining> trainings;
  final List<String> reports;
  final ValueChanged<String> onAddReport;

  const TwubakeRightsAndAdminScreen({
    super.key,
    required this.isKirundi,
    required this.jobs,
    required this.trainings,
    required this.reports,
    required this.onAddReport,
  });

  @override
  State<TwubakeRightsAndAdminScreen> createState() => _TwubakeRightsAndAdminScreenState();
}

class _TwubakeRightsAndAdminScreenState extends State<TwubakeRightsAndAdminScreen> {
  final _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final appliedCount = widget.jobs.where((j) => j.applied).length;
    final requestedCount = widget.trainings.where((t) => t.requested).length;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFEFEBE9),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rn ? 'IBIHARURO (DEMO)' : 'SUIVI & ADMIN (DÉMO)', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4E342E))),
                const SizedBox(height: 6),
                Text('$appliedCount ${rn ? 'ubusabe bw’akazi' : 'candidatures emploi'} · $requestedCount ${rn ? 'ubusabe bw’imyuga' : 'demandes de formation'}'),
                Text('${widget.reports.length} ${rn ? 'ivyamenyeshejwe mu ibanga' : 'signalements confidentiels'}'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        ...twubakeRightsList.map((r) {
          final pts = rn ? r.pointsRn : r.pointsFr;
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ExpansionTile(
              leading: Text(r.icon, style: const TextStyle(fontSize: 24)),
              title: Text(rn ? r.titleRn : r.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5)),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: pts.map((p) => Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Text('• $p', style: const TextStyle(fontSize: 13.5, height: 1.35)),
                    )).toList(),
                  ),
                ),
              ],
            ),
          );
        }),
        const SizedBox(height: 12),
        Text(
          rn ? 'MENYESHA IVANGURA MU IBANGA' : 'SIGNALER UNE DISCRIMINATION (CONFIDENTIEL)',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5, color: Color(0xFF6D4C41)),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _ctrl,
          maxLines: 3,
          decoration: InputDecoration(
            hintText: rn ? 'Andika icabaye...' : 'Décrivez la situation ou demandez un accompagnement...',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF6D4C41),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 48),
          ),
          icon: const Icon(Icons.lock_outline),
          label: Text(rn ? 'RUNGIKA MU IBANGA' : 'ENVOYER EN CONFIDENTIALITÉ'),
          onPressed: () {
            final text = _ctrl.text.trim();
            if (text.isEmpty) return;
            widget.onAddReport(text);
            _ctrl.clear();
          },
        ),
      ],
    );
  }
}
