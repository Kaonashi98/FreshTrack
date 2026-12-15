import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('la versione sorgente è 1.0.2+15', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    expect(pubspec, contains('version: 1.0.2+15'));
  });

  test('la privacy pubblicabile copre entrambe le lingue e i fornitori', () {
    final policy = File('docs/privacy-site/index.html').readAsStringSync();

    expect(policy, contains('id="english"'));
    expect(policy, contains('id="italiano"'));
    expect(policy, contains('October 20, 2026'));
    expect(policy, contains('20 ottobre 2026'));
    expect(policy, contains('Open Food Facts'));
    expect(policy, contains('Open Beauty Facts'));
    expect(policy, contains('Open Pet Food Facts'));
    expect(policy, contains('Open Products Facts'));
    expect(policy, contains('Google ML Kit'));
    expect(policy, contains('per-installation identifiers'));
    expect(policy, contains('identificatori per installazione'));
    expect(policy, contains('auto zoom'));
    expect(policy, contains('zoom automatico'));
    expect(policy, contains('bounding-box coordinates'));
    expect(policy, contains('coordinate previste'));
    expect(policy, isNot(contains('not a medical device')));
    expect(policy, isNot(contains('Non è un dispositivo medico')));
  });

  test('la scheda Play italiana contiene i tre testi nei limiti previsti', () {
    final listing = File('docs/play_store_listing_it.md').readAsStringSync();
    expect(_field(listing, 'Nome', 30), 'FreshTrack: Gestione scadenze');
    expect(_field(listing, 'Descrizione breve', 80), contains('scadenza'));
    final description = _field(listing, 'Descrizione completa', 4000);
    expect(description, contains('italiano e inglese'));
    expect(description, contains('30 giorni'));
    expect(description, contains('Google ML Kit'));
  });

  test('la scheda Play inglese contiene i tre testi nei limiti previsti', () {
    final listing = File('docs/play_store_listing_en.md').readAsStringSync();
    expect(_field(listing, 'App name', 30), 'FreshTrack: Expiration Tracker');
    expect(_field(listing, 'Short description', 80), contains('expiration'));
    final description = _field(listing, 'Full description', 4000);
    expect(description, contains('English and Italian'));
    expect(description, contains('30 days'));
    expect(description, contains('Google ML Kit'));
    expect(description, isNot(contains('medicines')));
  });
}

String _field(String document, String heading, int limit) {
  final sections = document.replaceAll('\r\n', '\n').split('\n## ');
  final field = sections.singleWhere((s) => s.startsWith('$heading\n'));
  final text = field.substring(heading.length).trim();
  expect(text.length, inInclusiveRange(1, limit), reason: heading);
  return text;
}
