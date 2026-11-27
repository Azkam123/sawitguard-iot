// lib/screens/dashboard/widgets/analytics_tab_widget.dart
import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../data/models/device_model.dart';

class AnalyticsTabWidget extends StatelessWidget {
  final List<DeviceModel> devices;

  const AnalyticsTabWidget({super.key, required this.devices});

  String _cleanStatus(String? raw) {
    if (raw == null || raw.isEmpty) return 'Normal';
    final clean = raw
        .replaceAll('(Normal)', '')
        .replaceAll('(Panas Tubuh)', '')
        .replaceAll('(Pergerakan Doppler)', '')
        .trim();
    return clean.isNotEmpty ? clean : 'Normal';
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Card (Metrik Riil)
          _buildHeroMetricCard(),

          const SizedBox(height: 18),

          // Status Pemantauan Riil
          _buildMonitoringStatusCard(),

          const SizedBox(height: 18),

          // Node Telemetry Comparison Matrix
          _buildNodeComparisonMatrix(),

          const SizedBox(height: 18),

          // System Specifications & Health (Sesuai Metodologi Penelitian Riil)
          _buildSystemHealthCard(),
        ],
      ),
    );
  }

  Widget _buildHeroMetricCard() {
    final totalNodes = devices.length;
    final onlineNodes = devices.where((d) => d.isOnline).length;
    final intrusionNodes = devices.where((d) => d.isIntrusi).length;
    final avgBattery = totalNodes > 0
        ? (devices.map((d) => d.baterai).reduce((a, b) => a + b) / totalNodes).round()
        : 0;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: intrusionNodes > 0
              ? AppColors.danger.withAlpha(120)
              : AppColors.safe.withAlpha(80),
        ),
        boxShadow: [
          BoxShadow(
            color: (intrusionNodes > 0 ? AppColors.danger : AppColors.safe).withAlpha(30),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Icon(
                      intrusionNodes > 0 ? Icons.warning_amber_rounded : Icons.insights_rounded,
                      color: intrusionNodes > 0 ? AppColors.danger : AppColors.safe,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'Telemetri Riil Perimeter',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: (intrusionNodes > 0 ? AppColors.danger : AppColors.safe).withAlpha(35),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  intrusionNodes > 0 ? 'ALERT AKTIF' : 'SIAGA 24/7',
                  style: TextStyle(
                    color: intrusionNodes > 0 ? AppColors.danger : AppColors.safe,
                    fontSize: 9.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildMetricStat(
                  'Node Aktif',
                  '$onlineNodes / $totalNodes',
                  Icons.sensors_rounded,
                  onlineNodes > 0 ? AppColors.safe : AppColors.textSecondary,
                ),
              ),
              Expanded(
                child: _buildMetricStat(
                  'Keamanan',
                  intrusionNodes > 0 ? '$intrusionNodes BAHAYA' : 'AMAN',
                  intrusionNodes > 0 ? Icons.fmd_bad_rounded : Icons.verified_user_rounded,
                  intrusionNodes > 0 ? AppColors.danger : AppColors.safe,
                ),
              ),
              Expanded(
                child: _buildMetricStat(
                  'Rata Baterai',
                  totalNodes > 0 ? '$avgBattery%' : '-',
                  Icons.battery_charging_full_rounded,
                  avgBattery > 20 ? AppColors.safe : AppColors.warning,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetricStat(String label, String value, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 6),
        Text(
          value,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 15,
            fontWeight: FontWeight.w800,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 10.5,
            fontWeight: FontWeight.w500,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Widget _buildMonitoringStatusCard() {
    final anyIntrusion = devices.any((d) => d.isIntrusi);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(
                child: Text(
                  'Status Pemantauan Perimeter',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: (anyIntrusion ? AppColors.danger : AppColors.safe).withAlpha(30),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  anyIntrusion ? 'Perlu Tindakan' : 'Kondisi Terkendali',
                  style: TextStyle(
                    color: anyIntrusion ? AppColors.danger : AppColors.safe,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            anyIntrusion
                ? 'Terdeteksi anomali pada salah satu sensor perimeter. Alarm darurat aktif pada perangkat.'
                : 'Semua node yang terhubung melaporkan kondisi steril tanpa deteksi simultan PIR dan Radar Microwave.',
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 4),
                child: Icon(Icons.circle, size: 7, color: AppColors.safe),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Terhubung langsung ke Firebase Realtime Database via WebSocket',
                  style: TextStyle(
                    color: AppColors.textSecondary.withAlpha(200),
                    fontSize: 10.5,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNodeComparisonMatrix() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Matriks Kesehatan Node',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                '${devices.length} Terdaftar',
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (devices.isEmpty)
            Container(
              padding: const EdgeInsets.all(16),
              alignment: Alignment.center,
              child: const Text(
                'Belum ada node perimeter yang terdaftar di Firebase Realtime Database.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
            )
          else
            ...devices.map((device) {
              final isOnline = device.isOnline;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F172A),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: device.isIntrusi
                          ? AppColors.danger.withAlpha(120)
                          : AppColors.borderSubtle.withAlpha(80),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Baris 1: Arah, Nama Lokasi, Baterai, RSSI
                      Row(
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: (device.isIntrusi ? AppColors.danger : AppColors.safe).withAlpha(30),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(
                              child: Text(
                                device.directionCode,
                                style: TextStyle(
                                  color: device.isIntrusi ? AppColors.danger : AppColors.safe,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  device.namaLokasi,
                                  style: const TextStyle(
                                    color: AppColors.textPrimary,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12.5,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 2),
                                Row(
                                  children: [
                                    Flexible(
                                      child: Text(
                                        '${device.id} • ${device.directionName}',
                                        style: const TextStyle(
                                          color: AppColors.textSecondary,
                                          fontSize: 10.5,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                                      decoration: BoxDecoration(
                                        color: (isOnline ? AppColors.safe : AppColors.warning).withAlpha(30),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Text(
                                        isOnline ? 'ONLINE' : 'OFFLINE',
                                        style: TextStyle(
                                          color: isOnline ? AppColors.safe : AppColors.warning,
                                          fontSize: 8.5,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          // Telemetri: Baterai & RSSI
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.battery_std_rounded,
                                size: 15,
                                color: device.baterai > 50
                                    ? AppColors.safe
                                    : (device.baterai > 20 ? AppColors.warning : AppColors.danger),
                              ),
                              const SizedBox(width: 2),
                              Text(
                                '${device.baterai}%',
                                style: const TextStyle(
                                  color: AppColors.textPrimary,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 11.5,
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Icon(Icons.wifi_rounded, size: 14, color: AppColors.accentBlue),
                              const SizedBox(width: 2),
                              Text(
                                device.sinyalRssi != null ? '${device.sinyalRssi} dBm' : '-',
                                style: const TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Divider(height: 1, color: Color(0xFF1E293B)),
                      const SizedBox(height: 8),
                      // Baris 2: Detail Sensor & Waktu Ping
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'PIR: ${_cleanStatus(device.pirStatus)} • Radar: ${_cleanStatus(device.radarStatus)}',
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 10.5,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            device.lastUpdated > 0
                                ? DateFormatter.toRelative(device.lastUpdated)
                                : 'Belum update',
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }

  Widget _buildSystemHealthCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Infrastruktur IoT & Spesifikasi Penelitian',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 14),
          _buildSpecRow('Topologi Jaringan', 'Point-to-Point LoRa (SX1278 433 MHz)'),
          _buildSpecRow('Sensor Deteksi', 'Fusi Boolean AND: PIR (HC-SR501) & Radar Microwave (RCWL-0516)'),
          _buildSpecRow('Edge Gateway', 'ESP32 Gateway (LoRa RX -> Wi-Fi RTDB)'),
          _buildSpecRow('Database Cloud', 'Firebase Realtime Database (WebSocket Push)'),
          _buildSpecRow('Background Daemon', 'Android Foreground Service (mediaPlayback) 24/7'),
          _buildSpecRow('Push Notification', 'Koneksi Persisten Mandiri (Bebas FCM / Spark Tier)'),
        ],
      ),
    );
  }

  Widget _buildSpecRow(String title, String val) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              title,
              style: const TextStyle(color: AppColors.textSecondary, fontSize: 11.5),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 3,
            child: Text(
              val,
              textAlign: TextAlign.end,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
