import 'package:flutter/material.dart';
import '../services/firebase_service.dart';
import 'package:geolocator/geolocator.dart';

class AddPlaceScreen extends StatefulWidget {
  const AddPlaceScreen({super.key});

  @override
  State<AddPlaceScreen> createState() => _AddPlaceScreenState();
}

class _AddPlaceScreenState extends State<AddPlaceScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController latController = TextEditingController();
  final TextEditingController lngController = TextEditingController();

  bool hasRamp = false;
  bool hasLift = false;
  bool hasAccessibleToilet = false;
  bool hasParking = false;
  bool independentEntry = false;

  bool isSaving = false;

  String selectedCategory = 'Shifoxona';

  final FirebaseService _firebaseService = FirebaseService();

  final List<String> categories = [
    'Shifoxona',
    'Ta’lim',
    'Bank',
    'Davlat idorasi',
    'Kutubxona',
    'Boshqa',
  ];

  Future<void> _savePlace() async {
    final name = nameController.text.trim();
    final address = addressController.text.trim();
    final description = descriptionController.text.trim();
    final latText = latController.text.trim();
    final lngText = lngController.text.trim();

    if (name.isEmpty ||
        address.isEmpty ||
        description.isEmpty ||
        latText.isEmpty ||
        lngText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Barcha maydonlarni to‘ldiring')),
      );
      return;
    }

    final lat = double.tryParse(latText);
    final lng = double.tryParse(lngText);

    if (lat == null || lng == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Koordinatalarni to‘g‘ri kiriting')),
      );
      return;
    }

    setState(() {
      isSaving = true;
    });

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
        lat: lat,
        lng: lng,
      );

      if (!mounted) return;

      nameController.clear();
      addressController.clear();
      descriptionController.clear();
      latController.clear();
      lngController.clear();

      setState(() {
        hasRamp = false;
        hasLift = false;
        hasAccessibleToilet = false;
        hasParking = false;
        independentEntry = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Obyekt Firestore ga saqlandi')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Saqlashda xato: $e')),
      );
    } finally {
      if (mounted) {
        setState(() {
          isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),
      appBar: AppBar(
        title: const Text('Yangi obyekt qo‘shish'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Obyekt ma’lumotlari',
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
                  items: categories.map((category) {
                    return DropdownMenuItem(
                      value: category,
                      child: Text(category),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedCategory = value!;
                    });
                  },
                ),
                const SizedBox(height: 14),
                _buildTextField(
                  controller: descriptionController,
                  label: 'Izoh',
                  icon: Icons.description_outlined,
                  maxLines: 4,
                ),
                const SizedBox(height: 14),
                _buildTextField(
                  controller: latController,
                  label: 'Latitude',
                  icon: Icons.map_outlined,
                ),
                const SizedBox(height: 14),
                _buildTextField(
                  controller: lngController,
                  label: 'Longitude',
                  icon: Icons.map_outlined,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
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
                  (value) => setState(() => hasRamp = value),
                ),
                _buildSwitchTile(
                  'Lift mavjud',
                  hasLift,
                  (value) => setState(() => hasLift = value),
                ),
                _buildSwitchTile(
                  'Moslashtirilgan hojatxona',
                  hasAccessibleToilet,
                  (value) => setState(() => hasAccessibleToilet = value),
                ),
                _buildSwitchTile(
                  'Avtoturargoh mavjud',
                  hasParking,
                  (value) => setState(() => hasParking = value),
                ),
                _buildSwitchTile(
                  'Mustaqil kirish mumkin',
                  independentEntry,
                  (value) => setState(() => independentEntry = value),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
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
        ],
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
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
        ),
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
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      contentPadding: EdgeInsets.zero,
    );
  }
}