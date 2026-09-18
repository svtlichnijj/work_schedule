typedef DeletedAtDecoder = DateTime? Function(dynamic value);

final List<DeletedAtDecoder> _deletedAtDecoders = <DeletedAtDecoder>[
  (v) => v == null ? null : null,
  (v) => v is DateTime ? v : null,
  (v) {
    if (v is int) {
      final ms = v >= 1000000000000 ? v : v * Duration.millisecondsPerSecond;
      return DateTime.fromMillisecondsSinceEpoch(ms);
    }
    if (v is num) {
      final ms = v >= 1000000000000 ? v.toInt() : (v * Duration.millisecondsPerSecond).round();
      return DateTime.fromMillisecondsSinceEpoch(ms);
    }
    return null;
  },
  (v) {
    if (v is String) {
      final t = v.trim();
      final asNum = num.tryParse(t);
      if (asNum != null) {
        final ms = asNum >= 1000000000000 ? asNum.toInt() : (asNum * Duration.millisecondsPerSecond).round();
        return DateTime.fromMillisecondsSinceEpoch(ms);
      }
      return DateTime.tryParse(t);
    }
    return null;
  },
];

void registerDeletedAtDecoder(DeletedAtDecoder decoder, {bool first = false}) {
  if (first) {
    _deletedAtDecoders.insert(0, decoder);
  } else {
    _deletedAtDecoders.add(decoder);
  }
}

DateTime? parseDeletedAt(dynamic value) {
  for (final d in _deletedAtDecoders) {
    final dt = d(value);
    if (dt != null || value == null) return dt;
  }
  return null;
}
