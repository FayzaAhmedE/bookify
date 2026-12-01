String? getMainSubject(List<String>? subjects) {
  if (subjects == null || subjects.isEmpty) {
    return null;
  }

  final subject = subjects.first
      .split(',')
      .first
      .trim();

  return subject.isEmpty ? null : subject;
}