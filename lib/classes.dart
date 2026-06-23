enum Semester {
  spring('Spring'),
  summer('Summer'),
  fall('Fall'),
  winter('Winter');

  const Semester(this.label);

  final String label;
}

class Plan {
  Semester? _semester;
  String? _semesterLabel;
  int? _year;

  Plan(this._semester, this._year) {
    if (_semester == null) {
      _semesterLabel = '';
    } else {
      _semesterLabel = _semester!.label;
    }
  }

  Semester? get semester => _semester;

  String? get semesterLabel => _semesterLabel;

  int? get year => _year;
}