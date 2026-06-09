import 'package:drift/drift.dart';
import 'package:drift/wasm.dart';
import 'package:flutter/foundation.dart';

QueryExecutor openConnection() {
  return LazyDatabase(() async {
    final result = await WasmDatabase.open(
      databaseName: 'categoria_db',
      sqlite3Uri: Uri.parse('sqlite3.wasm'),
      driftWorkerUri: Uri.parse('drift_worker.js'),
      moveExistingIndexedDbToOpfs: true,
    );

    debugPrint(
      'Drift web storage: ${result.chosenImplementation.name}. '
      'Missing features: ${result.missingFeatures.map((e) => e.name).join(', ')}',
    );

    return result.resolvedExecutor;
  });
}
