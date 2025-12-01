import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:intl/intl.dart';
import 'package:latlong2/latlong.dart';
import 'package:owner/core/models/user_model.dart';
import 'package:owner/ui/routes/route_name.dart';
import 'package:shimmer/shimmer.dart';

class WholesalerDetails extends StatefulWidget {
  final WholesalerModel wholesaler;
  const WholesalerDetails({super.key, required this.wholesaler});

  @override
  State<WholesalerDetails> createState() => _WholesalerDetailsState();
}

class _WholesalerDetailsState extends State<WholesalerDetails> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    WholesalerModel wholesaler = widget.wholesaler;
    // يمكنك إضافة إحداثيات الموقع إذا كانت متوفرة في النموذج
    double latitude = 51.509364; // قم بتحديد القيمة المناسبة
    double longitude = -0.128928; // قم بتحديد القيمة المناسبة

    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            CustomScrollView(
              controller: _scrollController,
              slivers: [
                SliverAppBar(
                  expandedHeight: 250,
                  pinned: true,
                  elevation: 0,
                  flexibleSpace: FlexibleSpaceBar(
                    background: wholesaler.logo.isNotEmpty && !kIsWeb
                        ? Hero(
                            tag: wholesaler.logo,
                            child: CachedNetworkImage(
                              imageUrl: wholesaler.fullLogoUrl, // استخدام الدالة المساعدة
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Shimmer.fromColors(
                                baseColor: Colors.grey[300]!,
                                highlightColor: Colors.grey[100]!,
                                child: Container(
                                  color: Colors.white,
                                  width: double.infinity,
                                  height: 200,
                                ),
                              ),
                              errorWidget: (context, url, error) =>
                                  const Icon(Icons.error),
                            ),
                          )
                        : Image.asset(
                            'assets/images/profile_placeholder.png',
                            fit: BoxFit.cover,
                          ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 28.0, horizontal: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Wholesaler information section
                        _sectionTitle('تفاصيل تاجر الجملة'),
                        Card(
                          child: Column(
                            children: [
                              _wholesalerInformationListTile(
                                wholesaler.nametrading,
                                Icons.store,
                                context,
                              ),
                              // _wholesalerInformationListTile(
                              //   wholesaler.userId,
                              //   Icons.person,
                              //   context,
                              // ),
                              // _wholesalerInformationListTile(
                              //   wholesaler.phone,
                              //   Icons.phone,
                              //   context,
                              // ),
                              _wholesalerInformationListTile(
                                wholesaler.address,
                                Icons.location_on,
                                context,
                              ),
                              _wholesalerInformationListTile(
                                _getSectorName(wholesaler.idSector),
                                Icons.category,
                                context,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Commercial record image
                SliverToBoxAdapter(
                  child: _commercialRecordSection(wholesaler),
                ),
                // Map section (if location is available)
                SliverToBoxAdapter(
                  child: _buildMapSection(
                      latitude: latitude,
                      longitude: longitude,
                      name: wholesaler.nametrading),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMapSection(
      {required double latitude,
      required double longitude,
      required String name}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _sectionTitle('موقع المتجر'),
        SizedBox(
          height: 200,
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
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
                      retinaMode: RetinaMode.isHighDensity(context),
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
              Positioned.fill(
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      Navigator.of(context).pushNamed(
                        RouteName.usersLocation,
                        arguments: {
                          'lat': latitude,
                          'lon': longitude,
                          'name': name
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _wholesalerInformationListTile(
      String title, IconData icon, BuildContext context) {
    return ListTile(
      title: Text(title),
      leading: _customIcon(icon),
      onTap: () {},
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 16, 0, 0),
      child: Text(
        title.toUpperCase(),
        style: Theme.of(context).textTheme.titleLarge,
      ),
    );
  }

  Widget _customIcon(IconData icon) {
    return Icon(
      icon,
      color: Theme.of(context).iconTheme.color,
    );
  }

  Widget _commercialRecordSection(WholesalerModel wholesaler) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 28.0, horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('السجل التجاري'),
          Card(
            elevation: 2,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Center(
                child: CachedNetworkImage(
                  imageUrl: wholesaler.fullRecordImgUrl,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.contain,
                  placeholder: (context, url) => Shimmer.fromColors(
                    baseColor: Colors.grey[300]!,
                    highlightColor: Colors.grey[100]!,
                    child: Container(
                      color: Colors.white,
                      width: double.infinity,
                      height: 200,
                    ),
                  ),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getSectorName(int idSector) {
    // يمكنك استبدال هذا ببيانات القطاعات الفعلية من قاعدة البيانات
    switch (idSector) {
      case 1:
        return 'قطاع الأغذية';
      case 2:
        return 'قطاع الملابس';
      default:
        return 'قطاع غير محدد';
    }
  }
}