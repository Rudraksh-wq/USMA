import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/tokens.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _Header(onLogin: () => context.go(AppRoutes.login))),
          SliverToBoxAdapter(child: _Hero(onStart: () => context.go(AppRoutes.eligibility))),
          SliverToBoxAdapter(child: _TrustBar()),
          SliverToBoxAdapter(child: _HowItWorks()),
          SliverToBoxAdapter(child: _Features()),
          SliverToBoxAdapter(child: _Footer(onLogin: () => context.go(AppRoutes.login))),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final VoidCallback onLogin;
  const _Header({required this.onLogin});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
      decoration: const BoxDecoration(color: AppColors.surface, border: Border(bottom: BorderSide(color: AppColors.border))),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: Row(children: [
            const _Brand(),
            const Spacer(),
            if (MediaQuery.sizeOf(context).width > 720) ...[
              TextButton(onPressed: () {}, child: const Text('How it works')),
              TextButton(onPressed: () => context.go(AppRoutes.schemes), child: const Text('Scholarships')),
              TextButton(onPressed: () {}, child: const Text('Help centre')),
              const SizedBox(width: 12),
            ],
            OutlinedButton(onPressed: onLogin, child: const Text('Sign in')),
          ]),
        ),
      ),
    );
  }
}

class _Brand extends StatelessWidget {
  const _Brand();

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(12)),
        child: const Icon(Icons.school_rounded, color: AppColors.surface, size: 24),
      ),
      const SizedBox(width: 10),
      const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('USMA', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, letterSpacing: 1, color: AppColors.textPrimary)),
        Text('Unified Scholarship Access', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
      ]),
    ]);
  }
}

class _Hero extends StatelessWidget {
  final VoidCallback onStart;
  const _Hero({required this.onStart});

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width > 820;
    return Container(
      padding: EdgeInsets.fromLTRB(wide ? 28 : 20, 72, wide ? 28 : 20, 68),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: wide
              ? Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                  Expanded(flex: 11, child: _HeroCopy(onStart: onStart)),
                  const SizedBox(width: 70),
                  const Expanded(flex: 9, child: _PortalPreview()),
                ])
              : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  _HeroCopy(onStart: onStart),
                  const SizedBox(height: 42),
                  const _PortalPreview(),
                ]),
        ),
      ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  final VoidCallback onStart;
  const _HeroCopy({required this.onStart});
  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                    decoration: BoxDecoration(color: AppColors.successBg, borderRadius: BorderRadius.circular(30)),
                    child: const Row(mainAxisSize: MainAxisSize.min, children: [
                      Icon(Icons.verified_rounded, size: 15, color: AppColors.success),
                      SizedBox(width: 7),
                      Text('Official MoTA scholarship companion', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.success)),
                    ]),
                  ),
                  const SizedBox(height: 22),
                  const Text('Your scholarship journey,\nin one clear place.', style: TextStyle(fontSize: 48, height: 1.08, fontWeight: FontWeight.w800, color: AppColors.textPrimary, letterSpacing: -1.2)),
                  const SizedBox(height: 18),
                  const Text('Discover the right scheme, check your eligibility, submit documents, and follow every DBT milestone — without switching between portals.', style: TextStyle(fontSize: 17, height: 1.55, color: AppColors.textSecondary)),
                  const SizedBox(height: 28),
                  Wrap(spacing: 12, runSpacing: 12, children: [
                    ElevatedButton.icon(onPressed: onStart, icon: const Icon(Icons.arrow_forward_rounded), label: const Text('Check eligibility')),
                    OutlinedButton.icon(onPressed: () => context.go(AppRoutes.schemes), icon: const Icon(Icons.search_rounded), label: const Text('Explore scholarships')),
                  ]),
                  const SizedBox(height: 20),
                  const Row(children: [Icon(Icons.lock_outline_rounded, size: 15, color: AppColors.textTertiary), SizedBox(width: 6), Text('Secure • Multilingual • Works on low connectivity', style: TextStyle(fontSize: 12, color: AppColors.textTertiary))]),
                ]);
  }
}

class _PortalPreview extends StatelessWidget {
  const _PortalPreview();
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(24), border: Border.all(color: AppColors.border), boxShadow: const [BoxShadow(color: Color(0x18000000), blurRadius: 30, offset: Offset(0, 16))]),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(color: AppColors.surfaceVariant, borderRadius: BorderRadius.circular(17)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Row(children: [CircleAvatar(radius: 19, backgroundColor: AppColors.primary, child: Icon(Icons.person, color: AppColors.surface)), SizedBox(width: 10), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Good morning, Sunita', style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.textPrimary)), Text('Mayurbhanj, Odisha', style: TextStyle(fontSize: 12, color: AppColors.textSecondary))]), Spacer(), Icon(Icons.notifications_none_rounded, color: AppColors.textSecondary)]),
          const SizedBox(height: 20),
          const Text('Your scholarship overview', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
          const SizedBox(height: 12),
          Row(children: [_stat('01', 'Active scheme'), _stat('₹24,000', 'Disbursed'), _stat('100%', 'Profile ready')]),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(14)),
            child: const Row(children: [
              Icon(Icons.check_circle_rounded, color: AppColors.success),
              SizedBox(width: 10),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Post-Matric Scholarship', style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                SizedBox(height: 3),
                Text('Institute verified • ₹36,000 sanctioned', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              ])),
              Icon(Icons.chevron_right_rounded, color: AppColors.textTertiary),
            ]),
          ),
        ]),
      ),
    );
  }

  Widget _stat(String value, String label) => Expanded(child: Container(margin: const EdgeInsets.only(right: 8), padding: const EdgeInsets.all(11), decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(value, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: AppColors.primary)), const SizedBox(height: 3), Text(label, style: const TextStyle(fontSize: 10, color: AppColors.textSecondary))])));
}

class _TrustBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 19), color: AppColors.textPrimary, child: Center(child: Wrap(alignment: WrapAlignment.center, spacing: 32, runSpacing: 12, children: const [Text('Built for ST students', style: TextStyle(color: AppColors.surface, fontWeight: FontWeight.w700)), Text('5 MoTA schemes in one view', style: TextStyle(color: AppColors.softAccent)), Text('English • हिन्दी • ଓଡ଼ିଆ', style: TextStyle(color: AppColors.softAccent)), Text('Real-time DBT tracking', style: TextStyle(color: AppColors.softAccent))])));
}

class _HowItWorks extends StatelessWidget {
  @override
  Widget build(BuildContext context) => _Section(
    title: 'A simpler path to support',
    eyebrow: 'HOW USMA HELPS',
    child: Wrap(spacing: 16, runSpacing: 16, children: const [
      _Step(number: '01', icon: Icons.person_search_rounded, title: 'Build your profile', body: 'Tell us about your education, community, and family income.'),
      _Step(number: '02', icon: Icons.fact_check_outlined, title: 'Find your match', body: 'Get a clear eligibility result across MoTA scholarship schemes.'),
      _Step(number: '03', icon: Icons.track_changes_rounded, title: 'Stay in control', body: 'Submit documents and track verification and DBT status in one place.'),
    ]),
  );
}

class _Step extends StatelessWidget {
  final String number, title, body; final IconData icon;
  const _Step({required this.number, required this.icon, required this.title, required this.body});
  @override
  Widget build(BuildContext context) => SizedBox(
    width: 350,
    child: Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.border)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: AppColors.softAccent.withOpacity(.45), borderRadius: BorderRadius.circular(11)), child: Icon(icon, color: AppColors.primary)),
          const Spacer(),
          Text(number, style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.primaryLight)),
        ]),
        const SizedBox(height: 22),
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
        const SizedBox(height: 8),
        Text(body, style: const TextStyle(height: 1.5, color: AppColors.textSecondary)),
      ]),
    ),
  );
}

class _Features extends StatelessWidget {
  @override
  Widget build(BuildContext context) => _Section(
    title: 'Designed around real student needs',
    eyebrow: 'ONE WINDOW, LESS FRICTION',
    child: Wrap(spacing: 16, runSpacing: 16, children: const [
      _Feature(icon: Icons.account_balance_wallet_outlined, title: 'Transparent DBT tracking', body: 'See each step from institute verification to bank credit.'),
      _Feature(icon: Icons.folder_copy_outlined, title: 'Digital document vault', body: 'Keep certificates organized and integrity checked.'),
      _Feature(icon: Icons.translate_rounded, title: 'Language that feels familiar', body: 'Access essential guidance in English, Hindi, and Odia.'),
      _Feature(icon: Icons.support_agent_rounded, title: 'Support when you need it', body: 'Get contextual answers from the built-in scholarship assistant.'),
    ]),
  );
}

class _Feature extends StatelessWidget {
  final IconData icon; final String title, body;
  const _Feature({required this.icon, required this.title, required this.body});
  @override
  Widget build(BuildContext context) => SizedBox(width: 270, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(icon, color: AppColors.primary, size: 28), const SizedBox(height: 14), Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: AppColors.textPrimary)), const SizedBox(height: 6), Text(body, style: const TextStyle(height: 1.45, color: AppColors.textSecondary))]));
}

class _Section extends StatelessWidget {
  final String title, eyebrow; final Widget child;
  const _Section({required this.title, required this.eyebrow, required this.child});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 70),
    child: Center(child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 1180),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(eyebrow, style: const TextStyle(fontSize: 11, letterSpacing: 1.5, fontWeight: FontWeight.w800, color: AppColors.primary)),
        const SizedBox(height: 10),
        Text(title, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
        const SizedBox(height: 26),
        child,
      ]),
    )),
  );
}

class _Footer extends StatelessWidget {
  final VoidCallback onLogin;
  const _Footer({required this.onLogin});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(24, 44, 24, 30),
    color: AppColors.textPrimary,
    child: Center(child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 1180),
      child: Row(children: [
        const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('USMA', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.surface)),
          SizedBox(height: 6),
          Text('A clearer scholarship journey for every ST student.', style: TextStyle(color: AppColors.softAccent)),
        ])),
        TextButton(onPressed: onLogin, child: const Text('Open student portal', style: TextStyle(color: AppColors.surface))),
      ]),
    )),
  );
}
