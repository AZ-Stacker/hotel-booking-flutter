import 'package:material_ui/material_ui.dart';
import 'package:hotel_booking/theme/app_theme.dart';
import 'package:hotel_booking/widgets/common.dart';

const _months = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

String _fmt(DateTime? d) =>
    d == null ? 'Select date' : '${d.day} ${_months[d.month - 1]} ${d.year}';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  DateTime? _checkIn;
  DateTime? _checkOut;

  Future<void> _pickCheckIn() async {
    final today = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _checkIn ?? today,
      firstDate: today,
      lastDate: today.add(const Duration(days: 365)),
      helpText: 'Select check-in date',
    );
    if (picked == null || !mounted) return;
    setState(() {
      _checkIn = picked;
      final out = _checkOut;
      if (out != null && !out.isAfter(picked)) _checkOut = null;
    });
  }

  Future<void> _pickCheckOut() async {
    final first = (_checkIn ?? DateTime.now()).add(const Duration(days: 1));
    final picked = await showDatePicker(
      context: context,
      initialDate: _checkOut ?? first,
      firstDate: first,
      lastDate: first.add(const Duration(days: 365)),
      helpText: 'Select check-out date',
    );
    if (picked == null || !mounted) return;
    setState(() => _checkOut = picked);
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final muted = AppTheme.muted(context);
    final checkIn = _checkIn;
    final checkOut = _checkOut;
    final nights = (checkIn != null && checkOut != null)
        ? checkOut.difference(checkIn).inDays
        : 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Log out',
            onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
          ),
        ],
      ),
      body: CenteredBody(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Welcome back, Guest', style: text.headlineSmall),
            const SizedBox(height: 4),
            Text(
              'Where would you like to stay?',
              style: text.bodyMedium?.copyWith(color: muted),
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                children: [
                  HotelImage(
                    url: 'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=1200&q=80',
                    radius: 0,
                  ),
                  const Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.transparent, Colors.black87],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Azure Bay Resort',
                          style: text.headlineSmall?.copyWith(
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Row(
                          children: [
                            Icon(
                              Icons.location_on,
                              color: Colors.white70,
                              size: 16,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'Penang, Malaysia',
                              style: TextStyle(color: Colors.white70),
                            ),
                            SizedBox(width: 12),
                            Icon(Icons.star, color: Colors.amber, size: 16),
                            SizedBox(width: 4),
                            Text(
                              '4.8 (1,240 reviews)',
                              style: TextStyle(color: Colors.white70),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: AppTheme.cardDecoration(context),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Select your stay', style: text.titleMedium),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _DateField(
                          label: 'Check-in',
                          value: _fmt(checkIn),
                          onTap: _pickCheckIn,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _DateField(
                          label: 'Check-out',
                          value: _fmt(checkOut),
                          onTap: _pickCheckOut,
                        ),
                      ),
                    ],
                  ),
                  if (nights > 0) ...[
                    const SizedBox(height: 12),
                    Text(
                      '$nights night${nights == 1 ? '' : 's'} selected',
                      style: text.bodyMedium?.copyWith(
                        color: AppColors.coral,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/rooms'),
                    child: const Text('Find Rooms'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text('Explore', style: text.titleMedium),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _QuickLink(
                  icon: Icons.bed,
                  label: 'Rooms',
                  onTap: () => Navigator.pushNamed(context, '/rooms'),
                ),
                _QuickLink(
                  icon: Icons.restaurant,
                  label: 'Dining',
                  onTap: () => _soon(context, 'Dining'),
                ),
                _QuickLink(
                  icon: Icons.spa,
                  label: 'Spa',
                  onTap: () => _soon(context, 'Spa'),
                ),
                _QuickLink(
                  icon: Icons.local_offer,
                  label: 'Offers',
                  onTap: () => _soon(context, 'Offers'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _soon(BuildContext context, String name) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('$name coming soon')));
  }
}

class _DateField extends StatelessWidget {
  const _DateField({
    required this.label,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final muted = AppTheme.muted(context);
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: muted.withValues(alpha: 0.4)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(color: muted, fontSize: 12)),
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(
                  Icons.calendar_month,
                  size: 18,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    value,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickLink extends StatelessWidget {
  const _QuickLink({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        width: 76,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: AppTheme.cardDecoration(context),
        child: Column(
          children: [
            Icon(icon, color: colors.primary),
            const SizedBox(height: 6),
            Text(label, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
