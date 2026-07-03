class TodoModel {
  int? _id;
  String _title;
  String? _descripton;
  String _date;
  int _priority;

  TodoModel(this._title, this._date, this._priority, [this._descripton]);

  TodoModel.withId(
    this._id,
    this._title,
    this._date,
    this._priority, [
    this._descripton,
  ]);

  // Getter methods for id, title, description, priorities, date
  int? get id => _id;

  String get title => _title;

  String? get description => _descripton;

  int get priority => _priority;

  String get date => _date;

  // setter methods for title, description, date, priority
  set title(String newTitle) {
    if (newTitle.length <= 255) {
      this._title = newTitle;
    }
  }

  set description(String newDescription) {
    if (newDescription.length <= 255) {
      this._descripton = newDescription;
    }
  }

  set date(String newDate) {
    this._date = newDate;
  }

  set priority(int newPriority) {
    if (newPriority >= 1 && newPriority <= 2) {
      this._priority = newPriority;
    }
  }

  //Convert a Note object into a Map object
  Map<String, dynamic> toMap() {
    var map = Map<String, dynamic>();
    if (id != null) {
      map['id'] = _id;
    }

    map['title'] = _title;
    map['description'] = _descripton;
    map['priority'] = _priority;
    map['date'] = _date;

    return map;
  }

  //Extract a Note object from a Map object
  TodoModel.fromMapObject(Map<String, dynamic> map)
    : _id = map['id'],
      _title = map['title'],
      _descripton = map['descripton'],
      _priority = map['priority'],
      _date = map['date'];
}
