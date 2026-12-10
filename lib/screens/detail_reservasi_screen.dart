import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/room_booking.dart';
import '../services/lbs_service.dart';

class DetailReservasiScreen extends StatefulWidget {
  final RoomBooking room;

  const DetailReservasiScreen({super.key, required this.room});

  @override
  State<DetailReservasiScreen> createState() => _DetailReservasiScreenState();
}

class _DetailReservasiScreenState extends State<DetailReservasiScreen> {
  final TextEditingController bookerCtrl = TextEditingController();
  late double lat;
  late double lng;
  bool isLoadingLbs = false;

  @override
  void initState() {
    super.initState();
    bookerCtrl.text = widget.room.bookerName;
    lat = widget.room.latitude;
    lng = widget.room.longitude;
  }

  Future<void> _ambilLokasiLbs() async {
    setState(() => isLoadingLbs = true);
    final coords = await LbsService.getCurrentCoordinates();
    setState(() {
      lat = coords['latitude']!;
      lng = coords['longitude']!;
      isLoadingLbs = false;
    });
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('LBS Updated: $lat, $lng')),
    );
  }

  Future<void> _konfirmasiBooking() async {
    final l10n = AppLocalizations.of(context)!;
    if (bookerCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.redAccent,
          content: Text(l10n.enterBookerName),
        ),
      );
      return;
    }

    setState(() => isLoadingLbs = true);
    final coords = await LbsService.getCurrentCoordinates();
    lat = coords['latitude']!;
    lng = coords['longitude']!;
    setState(() => isLoadingLbs = false);

    if (!mounted) return;
    final updated = widget.room.copyWith(
      bookerName: bookerCtrl.text.trim(),
      isBooked: true,
      latitude: lat,
      longitude: lng,
    );
    Navigator.pop(context, updated);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.bookRoom)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${l10n.roomName}: ${widget.room.roomName}',
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text('${l10n.notes}: ${widget.room.notes}'),
                    const SizedBox(height: 8),
                    Text('${l10n.location}: $lat, $lng'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              key: const Key('input_booker_name'),
              controller: bookerCtrl,
              decoration: InputDecoration(
                labelText: l10n.bookerName,
                hintText: l10n.enterBookerName,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: isLoadingLbs ? null : _ambilLokasiLbs,
              icon: const Icon(Icons.my_location),
              label: Text('${l10n.location}: $lat, $lng'),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              key: const Key('btn_confirm_book'),
              onPressed: isLoadingLbs ? null : _konfirmasiBooking,
              icon: isLoadingLbs
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2))
                  : const Icon(Icons.check),
              label: Text(l10n.bookRoom),
            ),
          ],
        ),
      ),
    );
  }
}