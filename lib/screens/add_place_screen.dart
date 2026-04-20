import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../services/firebase_service.dart';

// ════════════════════════════════════════════════
// ADD PLACE SCREEN
// ════════════════════════════════════════════════

class AddPlaceScreen extends StatefulWidget {
  const AddPlaceScreen({super.key});

  @override
  State<AddPlaceScreen> createState() => _AddPlaceScreenState();
}

class _AddPlaceScreenState extends State<AddPlaceScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  bool hasRamp = false;
  bool hasLift = false;
  bool hasAccessibleToilet = false;
  bool hasParking = false;
  bool independentEntry = false;

  bool isSaving = false;
  bool isLocating = false;

  String selectedCategory = 'Shifoxona';
  double? selectedLat;
  double? selectedLng;

  final FirebaseService _firebaseService = FirebaseService();

  final List<String> categories = [
    'Shifoxona',
    'Ta\'lim',
    'Bank',
    'Davlat idorasi',
    'Kutubxona',
    'Boshqa',
  ];

  // GPS orqali joriy joylashuvni olish
  Future<void> _getCurrentLocation() async {
    setState(() => isLocating = true);

    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          _showSnack('Joylashuv ruxsati berilmadi');
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        _showSnack('Sozlamalarda joylashuv ruxsatini yoqing');
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      setState(() {
        selectedLat = position.latitude;
        selectedLng = position.longitude;
      });

      _showSnack('Joylashuv aniqlandi ✓');
    } catch (e) {
      _showSnack('Joylashuvni aniqlab bo\'lmadi');
    } finally {
      if (mounted) setState(() => isLocating = false);
    }
  }

  // Xaritadan tanlash
  Future<void> _openMapPicker() async {
    final result = await Navigator.push<Map<String, double>>(
      context,
      MaterialPageRoute(
        builder: (_) => MapPickerScreen(
          initialLat: selectedLat ?? 41.2995,
          initialLng: selectedLng ?? 69.2401,
        ),
      ),
    );

    if (result != null) {
      setState(() {
        selectedLat = result['lat'];
        selectedLng = result['lng'];
      });
    }
  }

  Future<void> _savePlace() async {
    final name = nameController.text.trim();
    final address = addressController.text.trim();
    final description = descriptionController.text.trim();

    if (name.isEmpty || address.isEmpty || description.isEmpty) {
      _showSnack('Barcha maydonlarni to\'ldiring');
      return;
    }

    if (selectedLat == null || selectedLng == null) {
      _showSnack('Joylashuvni belgilang');
      return;
    }

    setState(() => isSaving = true);

    try {
      await _firebaseService.addPlace(
        name: name,
        category: selectedCategory,
        address: address,
        description: description,
        hasRamp: hasRamp,
        hasLift: hasLift,
        hasAccessibleToilet: hasAccessibleToilet,
        hasParking: hasParking,
        independentEntry: independentEntry,
        lat: selectedLat!,
        lng: selectedLng!,
      );

      if (!mounted) return;

      nameController.clear();
      addressController.clear();
      descriptionController.clear();
      setState(() {
        hasRamp = false;
        hasLift = false;
        hasAccessibleToilet = false;
        hasParking = false;
        independentEntry = false;
        selectedLat = null;
        selectedLng = null;
      });

      _showSnack('Obyekt saqlandi ✓');
    } catch (e) {
      _showSnack('Saqlashda xato: $e');
    } finally {
      if (mounted) setState(() => isSaving = false);
    }
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),
      appBar: AppBar(
        title: const Text('Yangi obyekt qo\'shish'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ── Asosiy ma'lumotlar ──
          _sectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Obyekt ma\'lumotlari',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  controller: nameController,
                  label: 'Obyekt nomi',
                  icon: Icons.location_city,
                ),
                const SizedBox(height: 14),
                _buildTextField(
                  controller: addressController,
                  label: 'Manzil',
                  icon: Icons.location_on_outlined,
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  initialValue: selectedCategory,
                  decoration: InputDecoration(
                    labelText: 'Kategoriya',
                    prefixIcon: const Icon(Icons.category_outlined),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  items: categories
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) => setState(() => selectedCategory = v!),
                ),
                const SizedBox(height: 14),
                _buildTextField(
                  controller: descriptionController,
                  label: 'Izoh',
                  icon: Icons.description_outlined,
                  maxLines: 4,
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // ── Joylashuv bo'limi ──
          _sectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Joylashuv',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 14),

                // Tanlangan joylashuv ko'rsatgichi
                if (selectedLat != null)
                  Container(
                    margin: const EdgeInsets.only(bottom: 14),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.green.shade200),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.check_circle,
                          color: Colors.green.shade600,
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Joylashuv belgilandi',
                                style: TextStyle(
                                  color: Colors.green.shade700,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13,
                                ),
                              ),
                              Text(
                                '${selectedLat!.toStringAsFixed(5)}, ${selectedLng!.toStringAsFixed(5)}',
                                style: TextStyle(
                                  color: Colors.green.shade600,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () => setState(() {
                            selectedLat = null;
                            selectedLng = null;
                          }),
                          child: Icon(
                            Icons.close,
                            color: Colors.green.shade600,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ),

                // GPS tugmasi
                _locationButton(
                  icon: isLocating
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.my_location, color: Colors.white),
                  label: isLocating
                      ? 'Aniqlanmoqda...'
                      : 'Turgan joyimni aniqlash',
                  color: Colors.blue,
                  onTap: isLocating ? null : _getCurrentLocation,
                ),

                const SizedBox(height: 10),

                // Xaritadan tanlash tugmasi
                _locationButton(
                  icon: const Icon(Icons.map_outlined, color: Colors.blue),
                  label: 'Xaritadan tanlash',
                  color: Colors.white,
                  textColor: Colors.blue,
                  borderColor: Colors.blue,
                  onTap: _openMapPicker,
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // ── Qulayliklar ──
          _sectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Qulaylik belgilarini tanlang',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 14),
                _buildSwitchTile(
                  'Pandus mavjud',
                  hasRamp,
                  (v) => setState(() => hasRamp = v),
                ),
                _buildSwitchTile(
                  'Lift mavjud',
                  hasLift,
                  (v) => setState(() => hasLift = v),
                ),
                _buildSwitchTile(
                  'Moslashtirilgan hojatxona',
                  hasAccessibleToilet,
                  (v) => setState(() => hasAccessibleToilet = v),
                ),
                _buildSwitchTile(
                  'Avtoturargoh mavjud',
                  hasParking,
                  (v) => setState(() => hasParking = v),
                ),
                _buildSwitchTile(
                  'Mustaqil kirish mumkin',
                  independentEntry,
                  (v) => setState(() => independentEntry = v),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // ── Saqlash tugmasi ──
          ElevatedButton.icon(
            onPressed: isSaving ? null : _savePlace,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            icon: isSaving
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.save),
            label: Text(
              isSaving ? 'Saqlanmoqda...' : 'Saqlash',
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _locationButton({
    required Widget icon,
    required String label,
    required Color color,
    Color textColor = Colors.white,
    Color? borderColor,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          border: borderColor != null
              ? Border.all(color: borderColor, width: 1.5)
              : null,
          boxShadow: color == Colors.blue
              ? [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.25),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            icon,
            const SizedBox(width: 10),
            Text(
              label,
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: child,
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  Widget _buildSwitchTile(
    String title,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return SwitchListTile(
      value: value,
      onChanged: onChanged,
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      contentPadding: EdgeInsets.zero,
    );
  }
}

// ════════════════════════════════════════════════
// MAP PICKER SCREEN
// ════════════════════════════════════════════════

class MapPickerScreen extends StatefulWidget {
  final double initialLat;
  final double initialLng;

  const MapPickerScreen({
    super.key,
    required this.initialLat,
    required this.initialLng,
  });

  @override
  State<MapPickerScreen> createState() => _MapPickerScreenState();
}

class _MapPickerScreenState extends State<MapPickerScreen> {
  late final WebViewController _webController;
  double? _pickedLat;
  double? _pickedLng;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();

    _webController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..addJavaScriptChannel(
        'LocationChannel',
        onMessageReceived: (msg) {
          final parts = msg.message.split(',');
          if (parts.length == 2) {
            final lat = double.tryParse(parts[0]);
            final lng = double.tryParse(parts[1]);
            if (lat != null && lng != null) {
              setState(() {
                _pickedLat = lat;
                _pickedLng = lng;
              });
            }
          }
        },
      )
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (_) => setState(() => _isLoading = false),
        ),
      )
      ..loadHtmlString(_buildMapHtml());
  }

  String _buildMapHtml() {
    return '''
<!DOCTYPE html>
<html>
<head>
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0">
  <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css"/>
  <script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    #map { width: 100vw; height: 100vh; }
    #hint {
      position: fixed; top: 14px; left: 50%; transform: translateX(-50%);
      background: rgba(0,0,0,0.6); color: white;
      padding: 8px 18px; border-radius: 20px;
      font-size: 14px; z-index: 1000;
      pointer-events: none; white-space: nowrap;
    }
  </style>
</head>
<body>
  <div id="hint">📍 Joyni bosib belgilang</div>
  <div id="map"></div>
  <script>
    var map = L.map('map').setView([${widget.initialLat}, ${widget.initialLng}], 14);
    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png').addTo(map);

    var marker = null;

    map.on('click', function(e) {
      var lat = e.latlng.lat.toFixed(6);
      var lng = e.latlng.lng.toFixed(6);

      if (marker) {
        marker.setLatLng(e.latlng);
      } else {
        marker = L.marker(e.latlng).addTo(map);
      }

      document.getElementById('hint').textContent = '✅ ' + lat + ', ' + lng;
      LocationChannel.postMessage(lat + ',' + lng);
    });
  </script>
</body>
</html>
''';
  }

  void _confirm() {
    if (_pickedLat == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Xaritadan joy tanlang')));
      return;
    }
    Navigator.pop(context, {'lat': _pickedLat!, 'lng': _pickedLng!});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Joylashuvni tanlang'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _webController),

          if (_isLoading) const Center(child: CircularProgressIndicator()),

          // Pastki panel
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 12)],
              ),
              child: ElevatedButton.icon(
                onPressed: _confirm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _pickedLat != null
                      ? Colors.blue
                      : Colors.grey.shade300,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                icon: const Icon(Icons.check),
                label: Text(
                  _pickedLat != null
                      ? 'Shu joyni tanlash'
                      : 'Xaritadan joy tanlang',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
