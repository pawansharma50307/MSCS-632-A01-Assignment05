# Ride Sharing System

## Overview

This project implements a class-based Ride Sharing System in both C++ and Smalltalk. The system demonstrates key Object-Oriented Programming (OOP) concepts including encapsulation, inheritance, and polymorphism. Users can create rides, assign rides to drivers, maintain rider histories, and calculate fares based on ride type.

## Features

* Base `Ride` class containing ride information.
* `StandardRide` and `PremiumRide` subclasses with customized fare calculations.
* Driver management with ride assignment tracking.
* Rider management with ride request history.
* Fare calculation based on ride category.
* Polymorphic processing of multiple ride types within a single collection.
* Driver earnings calculation.
* Premium ride luxury fee support.

## Object-Oriented Concepts Demonstrated

### Encapsulation

* Driver ride assignments are stored in a private collection.
* Rider ride requests are stored in a private collection.
* Access to ride data occurs through public methods.

### Inheritance

* `StandardRide` inherits from `Ride`.
* `PremiumRide` inherits from `Ride`.

### Polymorphism

* Multiple ride types are stored in a single collection.
* The system automatically invokes the correct `fare()` and `rideDetails()` methods depending on the ride type.