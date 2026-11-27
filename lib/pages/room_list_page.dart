import 'package:material_ui/material_ui.dart';
import 'package:hotel_booking/theme/app_theme.dart';
import 'package:hotel_booking/widgets/common.dart';

enum RoomType {
  any('Any type'),
  standard('Standard'),
  deluxe('Deluxe'),
  suite('Suite');

  const RoomType(this.label);
  final String label;
}

class _Room {
  const _Room({
    required this.name,
    required this.type,
    required this.price,
    required this.description,
    required this.image,
    required this.includes,
    required this.size,
    required this.beds,
    this.left,
  });

  final String name;
  final RoomType type;
  final int price;
  final String description;
  final String image;
  final List<String> includes;
  final String size;
  final String beds;
  final int? left;
}

const _rooms = [
  _Room(
    name: 'Standard City Room',
    type: RoomType.standard,
    price: 180,
    description: 'A cosy, well-lit room with a city view and a work desk.',
    image: 'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=800&q=80',
    includes: ['Air conditioning', 'Flat-screen TV', 'Mini fridge'],
    size: '24 m²',
    beds: '1 Queen bed',
  ),
  _Room(
    name: 'Deluxe Garden Room',
    type: RoomType.deluxe,
    price: 260,
    description: 'Spacious room opening onto the tropical garden.',
    image: 'https://images.unsplash.com/photo-1590490360182-c33d57733427?w=800&q=80',
    includes: ['Private balcony', 'Coffee machine', 'Bathtub'],
    size: '32 m²',
    beds: '1 King bed',
    left: 3,
  ),
  _Room(
    name: 'Deluxe Sea View',
    type: RoomType.deluxe,
    price: 320,
    description: 'Wake up to ocean views from your own balcony.',
    image: 'https://images.unsplash.com/photo-1618773928121-c32242e63f39?w=800&q=80',
    includes: ['Ocean view', 'Private balcony', 'Rain shower'],
    size: '35 m²',
    beds: '1 King bed',
  ),
  _Room(
    name: 'Executive Suite',
    type: RoomType.suite,
    price: 480,
    description: 'Separate living area, premium bedding and lounge access.',
    image: 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=800&q=80',
    includes: ['Lounge access', 'Living room', 'Smart TV'],
    size: '55 m²',
    beds: '1 King bed + sofa bed',
    left: 2,
  ),
  _Room(
    name: 'Presidential Suite',
    type: RoomType.suite,
    price: 650,
    description: 'Our finest suite with panoramic views and butler service.',
    image: 'https://images.unsplash.com/photo-1578683010236-d716f9a3f461?w=800&q=80',
    includes: ['Butler service', 'Panoramic view', 'Private dining area'],
    size: '90 m²',
    beds: '2 King beds',
    left: 1,
  ),
];

const _addOns = {
  'Wi-Fi': 10,
  'Breakfast': 35,
  'Parking': 15,
  'Swimming pool': 20,
};

class RoomListPage extends StatefulWidget {
  const RoomListPage({super.key});

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  double _maxPrice = 500;
  RoomType _type = RoomType.any;
  final Set<String> _selected = {};
  final Set<int> _expanded = {};

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final muted = AppTheme.muted(context);
    final addOnTotal = _selected.fold<int>(0, (sum, k) => sum + _addOns[k]!);

    final visible = [
      for (var i = 0; i < _rooms.length; i++)
        if ((_type == RoomType.any || _rooms[i].type == _type) &&
            _rooms[i].price + addOnTotal <= _maxPrice)
          i,
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Available Rooms')),
      body: CenteredBody(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: AppTheme.cardDecoration(context),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Max price per night: RM${_maxPrice.round()}',
                    style: text.titleMedium,
                  ),
                  Slider(
                    value: _maxPrice,
                    min: 100,
                    max: 700,
                    divisions: 12,
                    label: 'RM${_maxPrice.round()}',
                    onChanged: (v) => setState(() => _maxPrice = v),
                  ),
                  const Divider(),
                  Text('Room type', style: text.titleMedium),
                  RadioGroup<RoomType>(
                    groupValue: _type,
                    onChanged: (v) => setState(() => _type = v ?? RoomType.any),
                    child: Column(
                      children: [
                        for (final t in RoomType.values)
                          RadioListTile<RoomType>(
                            value: t,
                            title: Text(t.label),
                            contentPadding: EdgeInsets.zero,
                            dense: true,
                          ),
                      ],
                    ),
                  ),
                  const Divider(),
                  Text('Add-ons (per night)', style: text.titleMedium),
                  for (final entry in _addOns.entries)
                    CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      controlAffinity: ListTileControlAffinity.leading,
                      value: _selected.contains(entry.key),
                      title: Text(entry.key),
                      secondary: Text(
                        '+RM${entry.value}',
                        style: TextStyle(color: muted),
                      ),
                      onChanged: (v) => setState(() {
                        if (v == true) {
                          _selected.add(entry.key);
                        } else {
                          _selected.remove(entry.key);
                        }
                      }),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              '${visible.length} room${visible.length == 1 ? '' : 's'} found',
              style: text.bodyMedium?.copyWith(color: muted),
            ),
            const SizedBox(height: 12),
            if (visible.isEmpty)
              Padding(
                padding: const EdgeInsets.all(32),
                child: Center(
                  child: Text(
                    'No rooms match your filters.\nTry raising the price limit.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: muted),
                  ),
                ),
              ),
            for (final i in visible) _roomCard(context, i, addOnTotal),
          ],
        ),
      ),
    );
  }

  Widget _roomCard(BuildContext context, int index, int addOnTotal) {
    final room = _rooms[index];
    final text = Theme.of(context).textTheme;
    final muted = AppTheme.muted(context);
    final surface = Theme.of(context).colorScheme.surface;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      decoration: AppTheme.cardDecoration(context),
      child: Column(
        children: [
          HotelImage(url: room.image, radius: 0),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(room.name, style: text.titleLarge)),
                    _StatusChip(left: room.left),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  room.description,
                  style: text.bodyMedium?.copyWith(color: muted),
                ),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Wrap(
                        spacing: 12,
                        runSpacing: 4,
                        children: [
                          _Meta(icon: Icons.bed, label: room.type.label),
                          _Meta(icon: Icons.square_foot, label: room.size),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'RM${room.price + addOnTotal}',
                          style: text.headlineSmall?.copyWith(
                            color: AppColors.coral,
                          ),
                        ),
                        Text(
                          'per night incl. taxes',
                          style: TextStyle(color: muted, fontSize: 11),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${room.name} selected')),
                  ),
                  child: const Text('Book Now'),
                ),
              ],
            ),
          ),
          ExpansionPanelList(
            elevation: 0,
            expandedHeaderPadding: EdgeInsets.zero,
            expansionCallback: (panelIndex, isExpanded) => setState(() {
              if (isExpanded) {
                _expanded.remove(index);
              } else {
                _expanded.add(index);
              }
            }),
            children: [
              ExpansionPanel(
                backgroundColor: surface,
                canTapOnHeader: true,
                isExpanded: _expanded.contains(index),
                headerBuilder: (context, isExpanded) => const ListTile(
                  leading: Icon(Icons.info_outline),
                  title: Text('Room details & facilities'),
                ),
                body: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${room.size}  •  ${room.beds}'),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final f in [...room.includes, ..._selected])
                            Chip(
                              avatar: const Icon(Icons.check, size: 16),
                              label: Text(f),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final muted = AppTheme.muted(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: muted),
        const SizedBox(width: 4),
        Text(label, style: TextStyle(color: muted)),
      ],
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({this.left});

  final int? left;

  @override
  Widget build(BuildContext context) {
    final low = left != null;
    final color = low ? AppColors.warning : AppColors.success;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        low ? 'Only $left left' : 'Available',
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
