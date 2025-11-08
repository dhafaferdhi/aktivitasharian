import 'package:flutter/material.dart';

class CuacaPage extends StatefulWidget {
  const CuacaPage({super.key});

  @override
  _CuacaPageState createState() => _CuacaPageState();
}

class _CuacaPageState extends State<CuacaPage> {
  final String _cityName = "Bandung";
  final String _weatherDescription = "Cerah Berawan";
  final double _temperature = 22.0;
  final int _humidity = 72;
  final double _wind = 3.2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF0F2027),
              Color(0xFF203A43),
              Color(0xFF2C5364),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Prakiraan Cuaca', style: TextStyle(color: Colors.white70)),
                        const SizedBox(height: 4),
                        Text(_cityName, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const Icon(Icons.location_on, color: Colors.white70),
                  ],
                ),
                const SizedBox(height: 16),
                _heroWeatherCard(),
                const SizedBox(height: 16),
                const Text('Per Jam', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                SizedBox(
                  height: 90,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: 8,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      final hours = [
                        'Now','+1h','+2h','+3h','+4h','+5h','+6h','+7h'
                      ];
                      final temps = [22,23,23,24,24,23,22,21];
                      final icons = [
                        Icons.wb_sunny, Icons.wb_sunny, Icons.wb_cloudy, Icons.cloud,
                        Icons.cloud, Icons.grain, Icons.nights_stay, Icons.nights_stay
                      ];
                      return _hourChip(hours[index], temps[index], icons[index]);
                    },
                  ),
                ),
                const SizedBox(height: 16),
                const Text('7 Hari Ke Depan', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                Expanded(
                  child: _sevenDayList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  Widget _infoChip(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: Colors.white),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.white70)),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _heroWeatherCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [Colors.lightBlueAccent.withOpacity(0.35), Colors.white24],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: Colors.white24),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 12, offset: Offset(0, 6)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(Icons.wb_sunny, color: Colors.yellow.shade300, size: 64),
          const SizedBox(height: 8),
          Text(_weatherDescription, style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 8),
          Text('${_temperature.toStringAsFixed(1)}°C', style: const TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _miniStat(Icons.opacity, 'Kelembapan', '$_humidity%'),
              _miniStat(Icons.air, 'Angin', '${_wind.toStringAsFixed(1)} m/s'),
              _miniStat(Icons.thermostat, 'Feels Like', '${(_temperature-0.3).toStringAsFixed(1)}°C'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _miniStat(IconData icon, String label, String value) {
    return Column(
      children: [
        Row(children: [Icon(icon, color: Colors.white70, size: 18), const SizedBox(width: 6), Text(label, style: const TextStyle(color: Colors.white70))]),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _hourChip(String label, int temp, IconData icon) {
    return Container(
      width: 80,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white24),
      ),
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label, style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 6),
          Icon(icon, color: Colors.white, size: 22),
          const SizedBox(height: 6),
          Text('$temp°C', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _sevenDayList() {
    final days = ['Sen','Sel','Rab','Kam','Jum','Sab','Min'];
    final highs = [26,27,28,29,27,26,25];
    final lows = [20,21,21,22,21,20,19];
    final icons = [
      Icons.wb_sunny, Icons.wb_sunny, Icons.wb_cloudy, Icons.cloud,
      Icons.cloud, Icons.grain, Icons.nights_stay
    ];
    return ListView.separated(
      itemCount: 7,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, i) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.06),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white24),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Expanded(
                child: Text(days[i], style: const TextStyle(color: Colors.white)),
              ),
              Icon(icons[i], color: Colors.white70, size: 20),
              const SizedBox(width: 12),
              Text('${highs[i]}°', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
              const SizedBox(width: 6),
              Text('/ ${lows[i]}°', style: const TextStyle(color: Colors.white70)),
            ],
          ),
        );
      },
    );
  }
}