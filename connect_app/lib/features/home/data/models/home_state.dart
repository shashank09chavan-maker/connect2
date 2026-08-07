import 'connect_pulse_data.dart';
import 'home_header_data.dart';

class HomeState {
  final HomeHeaderData header;
  final ConnectPulseData pulse;

  const HomeState({
    required this.header,
    required this.pulse,
  });
}