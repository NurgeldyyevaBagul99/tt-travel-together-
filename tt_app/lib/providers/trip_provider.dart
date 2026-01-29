import 'package:flutter/material.dart';
import '../models/trip.dart';

class TripProvider extends ChangeNotifier {
  final List<Trip> _trips = [];

  List<Trip> get trips => _trips;

  void addTrip(Trip trip) {
    _trips.add(
      Trip(
        id: DateTime.now().toString(),
        title: trip.title,
        country: trip.country,
        date: trip.date,
        imageUrl: '',
      ),
    );
    notifyListeners();
  }

  void removeTrip(String id) {
    _trips.removeWhere((trip) => trip.id == id);
    notifyListeners();
  }
}