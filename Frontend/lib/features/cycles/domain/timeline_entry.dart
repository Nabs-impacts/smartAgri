import 'activity.dart';
import 'harvest.dart';

sealed class TimelineEntry {
  const TimelineEntry({required this.id, required this.date});

  final String id;
  final DateTime date;

  @override
  bool operator ==(Object other) {
    return other is TimelineEntry &&
        other.runtimeType == runtimeType &&
        other.id == id &&
        other.date == date;
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, date);
}

class ActivityTimelineEntry extends TimelineEntry {
  ActivityTimelineEntry({required this.activity})
    : super(id: activity.id, date: activity.performedOn);

  final Activity activity;

  @override
  bool operator ==(Object other) {
    return other is ActivityTimelineEntry &&
        super == other &&
        other.activity == activity;
  }

  @override
  int get hashCode => Object.hash(super.hashCode, activity);
}

class HarvestTimelineEntry extends TimelineEntry {
  HarvestTimelineEntry({required this.harvest})
    : super(id: harvest.id, date: harvest.harvestedOn);

  final Harvest harvest;

  @override
  bool operator ==(Object other) {
    return other is HarvestTimelineEntry &&
        super == other &&
        other.harvest == harvest;
  }

  @override
  int get hashCode => Object.hash(super.hashCode, harvest);
}
