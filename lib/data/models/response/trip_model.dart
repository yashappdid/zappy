// To parse this JSON data, do
//
//     final tripModel = tripModelFromJson(jsonString);

import 'dart:convert';

TripModel tripModelFromJson(String str) => TripModel.fromJson(json.decode(str));

String tripModelToJson(TripModel data) => json.encode(data.toJson());

class TripModel {
  int? todayTrips;
  int? ongoingTrips;
  int? closedTrips;
  String? totalTravelledDistance;

  TripModel({
    this.todayTrips,
    this.ongoingTrips,
    this.closedTrips,
    this.totalTravelledDistance,
  });

  factory TripModel.fromJson(Map<String, dynamic> json) => TripModel(
        todayTrips: json["today_trips"],
        ongoingTrips: json["ongoing_trips"],
        closedTrips: json["closed_trips"],
        totalTravelledDistance: json["total_travelled_distance"],
      );

  Map<String, dynamic> toJson() => {
        "today_trips": todayTrips,
        "ongoing_trips": ongoingTrips,
        "closed_trips": closedTrips,
        "total_travelled_distance": totalTravelledDistance,
      };
}
