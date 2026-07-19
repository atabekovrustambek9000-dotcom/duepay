bool isImage(dynamic value) {
  if (value == null) return false;

  final v = value.toString().toLowerCase();
  return v.startsWith('http') &&
      (v.endsWith('.png') ||
          v.endsWith('.jpg') ||
          v.endsWith('.jpeg') ||
          v.endsWith('.webp'));
}
