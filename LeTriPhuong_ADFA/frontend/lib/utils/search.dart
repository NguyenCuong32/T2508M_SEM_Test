const Map<String, String> _accented = {
  'a': 'àáạảãâầấậẩẫăằắặẳẵ',
  'd': 'đ',
  'e': 'èéẹẻẽêềếệểễ',
  'i': 'ìíịỉĩ',
  'o': 'òóọỏõôồốộổỗơờớợởỡ',
  'u': 'ùúụủũưừứựửữ',
  'y': 'ỳýỵỷỹ',
};

/// Lower case, without Vietnamese accents or spaces.
String _simplify(String text) {
  var result = text.toLowerCase().replaceAll(RegExp(r'\s'), '');
  _accented.forEach((plain, variants) {
    result = result.replaceAll(RegExp('[$variants]'), plain);
  });
  return result;
}

/// Whether [name] contains what the user typed.
bool matchesSearch(String name, String query) =>
    _simplify(name).contains(_simplify(query));
