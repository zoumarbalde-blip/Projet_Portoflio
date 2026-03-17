import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
 
class ContactScreen extends StatefulWidget {
  final bool isDark;
  const ContactScreen({super.key, required this.isDark});
  @override
  State<ContactScreen> createState() => _ContactScreenState();
}
 
class _ContactScreenState extends State<ContactScreen> {
  final _formKey   = GlobalKey<FormState>();
  final _nameCtrl  = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _subjCtrl  = TextEditingController();
  final _msgCtrl   = TextEditingController();
  bool _sending = false;
 
  bool  get d      => widget.isDark;
  Color get bg     => d ? AppTheme.darkBg     : Colors.white;
  Color get textP  => d ? AppTheme.darkText    : AppTheme.textPrimary;
  Color get textS  => d ? AppTheme.darkTextSec : AppTheme.textSecondary;
  Color get cardBg => d ? AppTheme.darkCard    : Colors.white;
  Color get bdr    => d ? AppTheme.darkBorder  : AppTheme.borderColor;
  Color get fill   => d ? AppTheme.darkSurface : AppTheme.lightGrey;
 
  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _subjCtrl.dispose();
    _msgCtrl.dispose();
    super.dispose();
  }
 
  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _sending = true);
    await Future.delayed(const Duration(milliseconds: 1500));
    if (!mounted) return;
    setState(() => _sending = false);
    _nameCtrl.clear();
    _emailCtrl.clear();
    _subjCtrl.clear();
    _msgCtrl.clear();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: const Row(children: [
        Icon(Icons.check_circle_rounded, color: Colors.white),
        SizedBox(width: 10),
        Text('Message sent successfully!', style: TextStyle(fontWeight: FontWeight.w600)),
      ]),
      backgroundColor: AppTheme.successGreen,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(16),
    ));
  }
 
  void _copy(String text, String label) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('$label copied!'),
      backgroundColor: AppTheme.primaryBlue,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 2),
    ));
  }
 
  // ── Ouvre un lien externe ──────────────────────────────────────
  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
 
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: bg,
    body: SingleChildScrollView(child: Column(children: [
      _header(),
      _contactCard(),
      _socials(),
      _form(),
      _cvBtn(),
      const SizedBox(height: 32),
    ])),
  );
 
  // ── Header ─────────────────────────────────────────────────────
  Widget _header() => Container(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: d
            ? [const Color(0xFF0F172A), const Color(0xFF1E3A8A)]
            : [const Color(0xFF1A56DB), const Color(0xFF1E3A8A)],
      ),
    ),
    child: SafeArea(bottom: false, child: Padding(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 36),
      child: Column(children: [
        Container(
          width: 88, height: 88,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.14),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white.withOpacity(0.35), width: 2.5),
          ),
          child: const Center(child: Text('IB',
              style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w900))),
        ),
        const SizedBox(height: 14),
        const Text('Iboune Oumar Baldé',
            style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
        const SizedBox(height: 5),
        const Text('Flutter Developer · DEC TSI',
            style: TextStyle(color: Color(0xFFBFDBFE), fontSize: 14, fontWeight: FontWeight.w500)),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: BoxDecoration(
            color: const Color(0xFF10B981).withOpacity(0.2),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFF10B981).withOpacity(0.35)),
          ),
          child: const Row(mainAxisSize: MainAxisSize.min, children: [
            CircleAvatar(radius: 4, backgroundColor: Color(0xFF4ADE80)),
            SizedBox(width: 8),
            Text('Open to opportunities',
                style: TextStyle(color: Color(0xFF86EFAC), fontSize: 12, fontWeight: FontWeight.w600)),
          ]),
        ),
      ]),
    )),
  );
 
  // ── Contact info card ──────────────────────────────────────────
  Widget _contactCard() => Padding(
    padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
    child: Container(
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: bdr),
      ),
      child: Column(children: [
        _item(Icons.email_outlined,       AppTheme.primaryBlue,  const Color(0xFFEFF6FF),
            'Email',      'balde@email.com',    true,  () => _copy('zoumarbalde@email.com', 'Email')),
        _item(Icons.phone_outlined,       AppTheme.successGreen, const Color(0xFFF0FDF4),
            'Phone',      '+1 647 675 1483',    true,  () => _copy('+1 647 675 1483', 'Phone')),
        _item(Icons.location_on_outlined, AppTheme.purple,       const Color(0xFFF5F3FF),
            'Location',   'Toronto / Canada',   false, null),
        _item(Icons.language_outlined,    AppTheme.cyan,         const Color(0xFFF0F9FF),
            'Languages',  'French · English',   false, null),
      ]),
    ),
  );
 
  Widget _item(IconData icon, Color color, Color bgColor,
      String label, String value, bool copy, VoidCallback? onTap) =>
    InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: bdr, width: 0.7)),
        ),
        child: Row(children: [
          Container(
            width: 42, height: 42,
            decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: TextStyle(fontSize: 11, color: textS, fontWeight: FontWeight.w500)),
            const SizedBox(height: 2),
            Text(value, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: textP)),
          ])),
          if (copy) Icon(Icons.copy_outlined, size: 16, color: textS),
        ]),
      ),
    );
 
  // ── Social buttons — label + url séparés ──────────────────────
  Widget _socials() => Padding(
    padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
    child: Row(children: [
      _social(
        icon:    Icons.link_rounded,
        label:   'LinkedIn',
        color:   const Color(0xFF0A66C2),
        bgColor: const Color(0xFFEFF6FF),
        url:     'https://www.linkedin.com/learning/?u=56968449',
      ),
      const SizedBox(width: 10),
      _social(
        icon:    Icons.code_rounded,
        label:   'GitHub',
        color:   const Color(0xFF24292F),
        bgColor: const Color(0xFFF6F8FA),
        url:     'https://github.com/zoumarbalde-blip',
      ),
      const SizedBox(width: 10),
      _social(
        icon:    Icons.alternate_email_rounded,
        label:   'Twitter',
        color:   const Color(0xFF1DA1F2),
        bgColor: const Color(0xFFEFF9FF),
        url:     'https://twitter.com/',
      ),
    ]),
  );
 
  Widget _social({
    required IconData icon,
    required String label,
    required Color color,
    required Color bgColor,
    required String url,
  }) =>
    Expanded(
      child: GestureDetector(
        onTap: () => _launchUrl(url),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: d ? AppTheme.darkCard : bgColor,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: color.withOpacity(d ? 0.3 : 0.15)),
          ),
          child: Column(children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 5),
            Text(label,
                style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w700)),
          ]),
        ),
      ),
    );
 
  // ── Form ───────────────────────────────────────────────────────
  Widget _form() => Padding(
    padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Container(
          width: 4, height: 20,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppTheme.primaryBlue, AppTheme.cyan],
              begin: Alignment.topCenter, end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 10),
        Text('Send a message',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: textP)),
      ]),
      const SizedBox(height: 16),
      Form(key: _formKey, child: Column(children: [
        Row(children: [
          Expanded(child: _field(_nameCtrl,  'Your name',    Icons.person_outline_rounded,
              (v) => v!.isEmpty ? 'Required' : null)),
          const SizedBox(width: 10),
          Expanded(child: _field(_emailCtrl, 'Your email',   Icons.email_outlined,
              (v) => !v!.contains('@') ? 'Invalid' : null,
              type: TextInputType.emailAddress)),
        ]),
        const SizedBox(height: 12),
        _field(_subjCtrl, 'Subject',          Icons.subject_rounded,
            (v) => v!.isEmpty ? 'Required' : null),
        const SizedBox(height: 12),
        _field(_msgCtrl,  'Your message...', Icons.message_outlined,
            (v) => v!.isEmpty ? 'Required' : null, maxLines: 5),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: _sending ? null : _submit,
            icon: _sending
                ? const SizedBox(width: 18, height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                : const Icon(Icons.send_rounded, size: 18, color: Colors.white),
            label: Text(_sending ? 'Sending...' : 'Send message',
                style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryBlue,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              elevation: 0,
            ),
          ),
        ),
      ])),
    ]),
  );
 
  Widget _field(
    TextEditingController ctrl,
    String label,
    IconData icon,
    String? Function(String?) validator, {
    int maxLines = 1,
    TextInputType? type,
  }) =>
    TextFormField(
      controller: ctrl,
      maxLines: maxLines,
      keyboardType: type,
      validator: validator,
      style: TextStyle(fontSize: 14, color: textP),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(fontSize: 13, color: textS),
        prefixIcon: Icon(icon, color: AppTheme.lightBlue, size: 20),
        filled: true,
        fillColor: fill,
        border:         OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: bdr)),
        enabledBorder:  OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: bdr)),
        focusedBorder:  OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppTheme.primaryBlue, width: 2)),
        errorBorder:    OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Colors.red)),
        contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: maxLines > 1 ? 14 : 0),
      ),
    );
 
  // ── CV Button ──────────────────────────────────────────────────
  Widget _cvBtn() => Padding(
    padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
    child: SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: () {},
        icon: const Icon(Icons.download_rounded, size: 20, color: AppTheme.primaryBlue),
        label: const Text('Download my Resume',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppTheme.primaryBlue)),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14),
          side: const BorderSide(color: AppTheme.primaryBlue, width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    ),
  );
}
 