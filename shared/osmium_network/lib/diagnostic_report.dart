import 'server_probe.dart' show EdgeMetrics;

enum NetworkCheck {
  access,
  signal,
  dns,
  security,
  mainlandLatency,
  internationalLatency,
  mainlandHealth,
  internationalHealth,
  relays,
}

enum NetworkVerdict { running, passed, partial, failed, skipped }

class DiagnosticReport {
  const DiagnosticReport(this.verdict, this.label, this.log, {this.value, this.total, this.edge});

  final NetworkVerdict verdict;
  final String label;
  final String log;
  final int? value;
  final int? total;
  final EdgeMetrics? edge;

  bool get problem => verdict == NetworkVerdict.failed || verdict == NetworkVerdict.partial;
  bool get running => verdict == NetworkVerdict.running;
}

class RelayDiagnosticResult {
  const RelayDiagnosticResult(
    this.index,
    this.name,
    this.region,
    this.candidate,
    this.report, {
    this.expected = 0,
  });

  final int index;
  final int expected;
  final String name;
  final String region;
  final bool candidate;
  final DiagnosticReport report;
}
