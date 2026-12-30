import 'package:material_ui/material_ui.dart';

class Concert {
  final String artist;
  final String venue;
  final String date;
  final String price;
  final String image;

  const Concert(this.artist, this.venue, this.date, this.price, this.image);
}

const concerts = [
  Concert(
    'Beyoncé',
    'Accor Arena',
    '22 October, 2025',
    'From Rs 5000',
    'assets/images/dashboard/beyonce.jpg',
  ),
  Concert(
    'Billie Eilish',
    'Accor Arena',
    '22 October, 2025',
    'From Rs 4500',
    'assets/images/dashboard/billie.jpg',
  ),
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> _locations = [
    'Kathmandu',
    'Pokhara',
    'Lalitpur',
    'Bharatpur',
    'Biratnagar',
    'Birgunj',
    'Dharan',
    'Butwal',
    'Nepalgunj',
    'Hetauda',
  ];

  String _selectedLocation = 'Kathmandu';

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Find your next\nlive moment.',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(Icons.location_on_outlined, size: 18),
            const SizedBox(width: 6),
            const Text('Events near'),
            const SizedBox(width: 4),
            DropdownButton<String>(
              value: _selectedLocation,
              underline: const SizedBox(),
              icon: const Icon(Icons.keyboard_arrow_down),
              items: _locations.map((location) {
                return DropdownMenuItem<String>(
                  value: location,
                  child: Text(location),
                );
              }).toList(),
              onChanged: (location) {
                if (location != null) {
                  setState(() {
                    _selectedLocation = location;
                  });
                }
              },
            ),
          ],
        ),
        const SizedBox(height: 24),
        const Text(
          'Popular concerts',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        for (final concert in concerts) ConcertCard(concert: concert),
      ],
    );
  }
}

class ConcertCard extends StatelessWidget {
  final Concert concert;

  const ConcertCard({super.key, required this.concert});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            concert.image,
            height: 190,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return const SizedBox(
                height: 190,
                child: ColoredBox(
                  color: Color(0xFFE3E1DC),
                  child: Center(child: Icon(Icons.music_note, size: 48)),
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  concert.artist,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text('${concert.venue} · ${concert.date}'),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      concert.price,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    FilledButton(
                      onPressed: () {},
                      child: const Text('Get tickets'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
