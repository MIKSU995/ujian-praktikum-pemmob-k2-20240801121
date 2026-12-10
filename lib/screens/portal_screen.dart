import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/room_booking.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';
import 'detail_reservasi_screen.dart';

class PortalUtamaScreen extends StatefulWidget {
  final bool isDarkMode;
  final Locale currentLocale;
  final VoidCallback onToggleTheme;
  final VoidCallback onToggleLocale;

  const PortalUtamaScreen({
    super.key,
    required this.isDarkMode,
    required this.currentLocale,
    required this.onToggleTheme,
    required this.onToggleLocale,
  });

  @override
  State<PortalUtamaScreen> createState() => _PortalUtamaScreenState();
}

class _PortalUtamaScreenState extends State<PortalUtamaScreen> {
  int _drawerIndex = 0;
  bool isLoading = true;
  List<RoomBooking> rooms = [];

  @override
  void initState() {
    super.initState();
    _syncData();
  }

  Future<void> _syncData() async {
    setState(() => isLoading = true);
    final saved = await StorageService.loadRooms();
    if (saved.isNotEmpty) {
      setState(() {
        rooms = saved;
        isLoading = false;
      });
    } else {
      final fetched = await ApiService.getInitialRooms();
      await StorageService.saveRooms(fetched);
      setState(() {
        rooms = fetched;
        isLoading = false;
      });
    }
  }

  Future<void> _bukaDetailReservasi(int index) async {
    final result = await Navigator.push<RoomBooking>(
      context,
      MaterialPageRoute(
        builder: (context) => DetailReservasiScreen(room: rooms[index]),
      ),
    );

    if (result != null) {
      setState(() {
        rooms[index] = result;
        _drawerIndex = 1;
      });
      await StorageService.saveRooms(rooms);
      await ApiService.postBooking(result);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(
                '${result.roomName} - ${AppLocalizations.of(context)!.bookedRooms}')),
      );
    }
  }

  Future<void> _batalkanReservasi(RoomBooking room) async {
    final idx = rooms.indexWhere((r) => r.id == room.id);
    if (idx != -1) {
      setState(() {
        rooms[idx] = rooms[idx].copyWith(bookerName: '', isBooked: false);
      });
      await StorageService.saveRooms(rooms);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.cancelBooking)),
      );
    }
  }

  Future<void> _hapusItemApi(int index) async {
    final id = rooms[index].id;
    setState(() => rooms.removeAt(index));
    await StorageService.saveRooms(rooms);
    await ApiService.deleteRoom(id);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('HTTP DELETE ID #$id')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bookedList = rooms.where((r) => r.isBooked).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          IconButton(
            tooltip: 'ID / EN',
            onPressed: widget.onToggleLocale,
            icon: Text(
              widget.currentLocale.languageCode.toUpperCase(),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          IconButton(
            tooltip: l10n.darkMode,
            onPressed: widget.onToggleTheme,
            icon: Icon(widget.isDarkMode ? Icons.light_mode : Icons.dark_mode),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              accountName: Text('Fahmi Hartanto'),
              accountEmail: Text('NIM: 20240801121 (#121)'),
              currentAccountPicture: CircleAvatar(child: Icon(Icons.person)),
            ),
            ListTile(
              leading: const Icon(Icons.grid_view),
              title: Text(l10n.roomName),
              selected: _drawerIndex == 0,
              onTap: () {
                setState(() => _drawerIndex = 0);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.bookmark),
              title: Text('${l10n.bookingSummary} (${bookedList.length})'),
              selected: _drawerIndex == 1,
              onTap: () {
                setState(() => _drawerIndex = 1);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: Text(l10n.bookedRooms),
              selected: _drawerIndex == 2,
              onTap: () {
                setState(() => _drawerIndex = 2);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : _drawerIndex == 0
              ? _buildGridRuang(l10n)
              : _drawerIndex == 1
                  ? _buildRingkasan(l10n, bookedList)
                  : _buildProfil(l10n, bookedList.length),
    );
  }

  Widget _buildGridRuang(AppLocalizations l10n) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: rooms.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.72,
      ),
      itemBuilder: (context, index) {
        final room = rooms[index];
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('#${room.id}',
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      icon: const Icon(Icons.delete_outline,
                          color: Colors.redAccent, size: 20),
                      onPressed: () => _hapusItemApi(index),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(room.roomName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(room.notes,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 11, color: Colors.grey)),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => _bukaDetailReservasi(index),
                    child: Text(
                      room.isBooked ? l10n.bookedRooms : l10n.bookRoom,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildRingkasan(AppLocalizations l10n, List<RoomBooking> bookedList) {
    if (bookedList.isEmpty) {
      return Center(child: Text('${l10n.bookedRooms}: 0'));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: bookedList.length,
      itemBuilder: (context, index) {
        final item = bookedList[index];
        return Card(
          child: ListTile(
            title: Text(item.roomName,
                style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(
              '${l10n.bookerName}: ${item.bookerName}\n'
              '${l10n.location}: ${item.latitude}, ${item.longitude}',
            ),
            isThreeLine: true,
            trailing: TextButton.icon(
              onPressed: () => _batalkanReservasi(item),
              icon: const Icon(Icons.cancel, color: Colors.redAccent),
              label: Text(l10n.cancelBooking),
            ),
          ),
        );
      },
    );
  }

  Widget _buildProfil(AppLocalizations l10n, int totalBooked) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: ListTile(
            leading: const CircleAvatar(child: Icon(Icons.school)),
            title: const Text('Fahmi Hartanto'),
            subtitle: Text('NIM: 20240801121 • ${l10n.bookedRooms}: $totalBooked'),
          ),
        ),
        SwitchListTile(
          title: Text(l10n.darkMode),
          value: widget.isDarkMode,
          onChanged: (_) => widget.onToggleTheme(),
        ),
        ListTile(
          title: const Text('Bahasa / Language (ID / EN)'),
          trailing: ElevatedButton(
            onPressed: widget.onToggleLocale,
            child: Text(widget.currentLocale.languageCode.toUpperCase()),
          ),
        ),
      ],
    );
  }
}