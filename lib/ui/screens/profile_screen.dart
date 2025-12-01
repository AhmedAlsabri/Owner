import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:intl/intl.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/models/user_model.dart';
import '../../core/repositories/wholesaler_repository.dart';
import '../../core/view_models/user_data_provider.dart';
int idwhwhoseler=0;

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  
Future<void> retrieveuserInfo() async {
    //WidgetsFlutterBinding.ensureInitialized();
    SharedPreferences prefs1 = await SharedPreferences.getInstance();
   
      idwhwhoseler  = prefs1.getInt('idwhoseler')??0;

    // subjectname = prefs1.getString('subjectName').toString() ?? "0";
    // form_name = prefs1.getString('formname').toString() ?? "0";
  }
  @override
  Widget build(BuildContext context) {
    retrieveuserInfo();
    // الحصول على بيانات المستخدم وبيانات التجار من الـ Provider
    final userDataProvider = Provider.of<UserDataProvider>(context);
    final wholesalerProvider1 = Provider.of<WholesalerProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('ملفي الشخصي'),
        centerTitle: true,
      ),
      body: FutureBuilder<List<WholesalerModel>>(
        future: wholesalerProvider1.fetchWholesalers(idwhwhoseler),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('حدث خطأ: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('لا توجد بيانات للنشاط التجاري.'));
          }

          // استرجاع القائمة من التجار
          final wholesalers = snapshot.data!;

          return SingleChildScrollView(
            child: Column(
              children: wholesalers.map((wholesaler) {
                // إذا لم يكن في نموذج التاجر إحداثيات، نستعمل قيم افتراضية
                double latitude = 51.509364;
                double longitude = -0.128928;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildProfileHeader(wholesaler),
                    _buildUserInformationSection(wholesaler),
                    _buildUserFullDetailsSection(wholesaler),
                    _buildMapSection(context, latitude, longitude, wholesaler.nametrading),
                    const Divider(thickness: 1), // فاصل بين كل تاجر وآخر
                  ],
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProfileHeader(WholesalerModel wholesaler) {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        image: wholesaler.logo.isNotEmpty
            ? DecorationImage(
                image: CachedNetworkImageProvider(wholesaler.fullLogoUrl),
                fit: BoxFit.cover,
              )
            : null,
      ),
      child: Center(
        child: wholesaler.logo.isEmpty
            ? const Icon(Icons.business, size: 80, color: Colors.grey)
            : null,
      ),
    );
  }

  Widget _buildUserInformationSection(WholesalerModel wholesaler) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Card(
        child: Column(
          children: [
            _userInformationListTile(
                'اسم النشاط التجاري: ${wholesaler.nametrading}', Icons.business),
            _userInformationListTile(
                'رقم الهاتف: ${wholesaler.phone}', Icons.phone),
            _userInformationListTile(
                'العنوان: ${wholesaler.address}', Icons.location_on),
            _userInformationListTile(
                'معرف المستخدم: ${wholesaler.userId}', Icons.perm_identity),
            _userInformationListTile(
                'القطاع: ${wholesaler.idSector}', Icons.category),
          ],
        ),
      ),
    );
  }

  Widget _buildUserFullDetailsSection(WholesalerModel wholesaler) {
    // عرض تفاصيل إضافية عن التاجر إن وجدت
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'تفاصيل إضافية',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  _userDetailRow('معرف النشاط التجاري', wholesaler.idWho.toString()),
                  const Divider(),
                  _userDetailRow('القطاع', wholesaler.idSector.toString()),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapSection(
      BuildContext context, double latitude, double longitude, String name) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'موقع النشاط التجاري',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 200,
            child: FlutterMap(
              options: MapOptions(
                initialCenter: LatLng(latitude, longitude),
                initialZoom: 11,
                interactionOptions: const InteractionOptions(flags: 0),
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      'https://{s}.basemaps.cartocdn.com/light_all/{z}/{x}/{y}{r}.png',
                  subdomains: const ['a', 'b', 'c', 'd'],
                  userAgentPackageName: 'com.example.app',
                ),
                MarkerLayer(
                  markers: [
                    Marker(
                      child: const Icon(
                        Icons.location_pin,
                        color: Colors.red,
                        size: 40,
                      ),
                      point: LatLng(latitude, longitude),
                      width: 80,
                      height: 80,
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

  Widget _userInformationListTile(String title, IconData icon) {
    return ListTile(
      title: Text(title),
      leading: Icon(icon),
    );
  }

  Widget _userDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

extension on String {
  String formattedDate() {
    try {
      DateTime dateTime = DateTime.parse(this);
      return DateFormat('d MMMM y', 'ar').format(dateTime);
    } catch (e) {
      return 'تاريخ غير صالح';
    }
  }
}
