import 'package:flutter/material.dart';
import 'package:flutter_iot_cake_fast_app/models/Cake_shop.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

class CakeShopDetailUi extends StatefulWidget {
  CakeShop? cakeShopDetail;
  CakeShopDetailUi({super.key, this.cakeShopDetail});

  @override
  State<CakeShopDetailUi> createState() => _CakeShopDetailUiState();
}

class _CakeShopDetailUiState extends State<CakeShopDetailUi> {
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
    await launchUrl(launchUri);
  }

  Future<void> _launchInBrowser(Uri url) async {
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  MapController? mapController;
  @override
  void initState() {
    super.initState();
    mapController = MapController();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xffFFB6C1),
        title: Text(
          widget.cakeShopDetail!.name!,
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(45.0),
          child: Center(
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10.0),
                  child: Image.asset(
                    //'assets/images/' + widget.cakeShopDetail!.image1!,
                    'assets/images/${widget.cakeShopDetail!.image1!}',
                    width: 150,
                    height: 150,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 10.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10.0),
                      child: Row(
                        children: [
                          Image.asset(
                            'assets/images/${widget.cakeShopDetail!.image2!}',
                            width: 150,
                            height: 150,
                            fit: BoxFit.cover,
                          ),
                          SizedBox(width: 10.0),
                          Image.asset(
                            'assets/images/${widget.cakeShopDetail!.image3!}',
                            width: 150,
                            height: 150,
                            fit: BoxFit.cover,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 50.0),
                Card(
                  child: Padding(
                    padding: EdgeInsets.all(3.0),
                    child: Column(
                      children: [
                        ListTile(
                          leading: Icon(FontAwesomeIcons.shop),
                          title: Text(widget.cakeShopDetail!.name!),
                        ),
                        SizedBox(height: 10.0),
                        ListTile(
                          leading: Icon(FontAwesomeIcons.addressBook),
                          title: Text(widget.cakeShopDetail!.address!),
                        ),
                        SizedBox(height: 10.0),
                        ListTile(
                          onTap: () {
                            _makePhoneCall(widget.cakeShopDetail!.phone!);
                          },
                          leading: Icon(
                            FontAwesomeIcons.phone,
                            color: Colors.green,
                          ),
                          title: Text(widget.cakeShopDetail!.phone!),
                        ),
                        SizedBox(height: 10.0),
                        ListTile(
                          onTap: () {
                            _launchInBrowser(
                              Uri.parse(widget.cakeShopDetail!.website!),
                            );
                          },
                          leading: Icon(
                            FontAwesomeIcons.globe,
                            color: Colors.pink,
                          ),
                          title: Text(widget.cakeShopDetail!.website!),
                        ),
                        SizedBox(height: 10.0),
                        ListTile(
                          onTap: () {
                            _launchInBrowser(
                              Uri.parse(widget.cakeShopDetail!.facebook!),
                            );
                          },
                          leading: Icon(
                            FontAwesomeIcons.facebook,
                            color: Colors.blue,
                          ),
                          title: Text(widget.cakeShopDetail!.facebook!),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 50.0),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 300.0,
                  child: FlutterMap(
                    mapController: mapController,
                    options: MapOptions(
                      initialCenter: LatLng(
                        double.parse(widget.cakeShopDetail!.latitude!),
                        double.parse(widget.cakeShopDetail!.longitude!),
                      ),
                      initialZoom: 15.0,
                    ),
                    children: [
                      TileLayer(
                        urlTemplate:
                            'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                        userAgentPackageName: 'com.example.app',
                      ),
                      RichAttributionWidget(
                        attributions: [
                          TextSourceAttribution(
                            'OpenStreetMap contributors',
                            onTap: () {
                              _launchInBrowser(
                                Uri.parse(
                                  'https://www.openstreetmap.org/copyright',
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                      MarkerLayer(
                        markers: [
                          Marker(
                            point: LatLng(
                              double.parse(widget.cakeShopDetail!.latitude!),
                              double.parse(widget.cakeShopDetail!.longitude!),
                            ),
                            child: InkWell(
                              onTap: () {
                                String googleMapUrl =
                                    'https://www.google.com/maps/search/?api=1&query=${widget.cakeShopDetail!.latitude},${widget.cakeShopDetail!.longitude}';
                                _launchInBrowser(Uri.parse(googleMapUrl));
                              },
                              child: Icon(
                                FontAwesomeIcons.locationPin,
                                color: Colors.red,
                                size: 30.0,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
