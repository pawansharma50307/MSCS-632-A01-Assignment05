#include <iostream>
#include <vector>
#include <string>
#include <memory>

using namespace std;

// ---------------------------------------------------------
// Base Class: Ride
// ---------------------------------------------------------
class Ride {
protected:
    int rideID;
    string pickupLocation;
    string dropoffLocation;
    double distance; // in miles

public:
    Ride(int id, string pickup, string dropoff, double dist)
        : rideID(id), pickupLocation(pickup), dropoffLocation(dropoff), distance(dist) {}

    virtual ~Ride() {}

    // Virtual method to be overridden by subclasses (polymorphism)
    virtual double fare() const {
        double baseRate = 1.5; // base rate per mile
        return distance * baseRate;
    }

    // Virtual method to display ride information
    virtual void rideDetails() const {
        cout << "Ride ID: " << rideID << endl;
        cout << "Pickup: " << pickupLocation << endl;
        cout << "Dropoff: " << dropoffLocation << endl;
        cout << "Distance: " << distance << " miles" << endl;
        cout << "Fare: $" << fare() << endl;
    }

    int getRideID() const { return rideID; }
    double getDistance() const { return distance; }
};

// ---------------------------------------------------------
// Derived Class: StandardRide (inheritance + polymorphism)
// ---------------------------------------------------------
class StandardRide : public Ride {
public:
    StandardRide(int id, string pickup, string dropoff, double dist)
        : Ride(id, pickup, dropoff, dist) {}

    // Override fare()
    double fare() const override {
        double ratePerMile = 1.5;
        double bookingFee = 2.0;
        return (distance * ratePerMile) + bookingFee;
    }

    void rideDetails() const override {
        cout << "--- Standard Ride ---" << endl;
        Ride::rideDetails();
    }
};

// ---------------------------------------------------------
// Derived Class: PremiumRide (inheritance + polymorphism)
// ---------------------------------------------------------
class PremiumRide : public Ride {
private:
    double luxuryFee;

public:
    PremiumRide(int id, string pickup, string dropoff, double dist, double luxFee = 5.0)
        : Ride(id, pickup, dropoff, dist), luxuryFee(luxFee) {}

    // Override fare()
    double fare() const override {
        double ratePerMile = 3.0; // premium rides cost more per mile
        double bookingFee = 4.0;
        return (distance * ratePerMile) + bookingFee + luxuryFee;
    }

    void rideDetails() const override {
        cout << "--- Premium Ride ---" << endl;
        Ride::rideDetails();
        cout << "Luxury Fee: $" << luxuryFee << endl;
    }
};

// ---------------------------------------------------------
// Driver Class (encapsulation)
// ---------------------------------------------------------
class Driver {
private:
    int driverID;
    string name;
    double rating;
    vector<shared_ptr<Ride>> assignedRides; // private, encapsulated

public:
    Driver(int id, string driverName, double driverRating)
        : driverID(id), name(driverName), rating(driverRating) {}

    // Public method to add a ride to the private list
    void addRide(shared_ptr<Ride> ride) {
        assignedRides.push_back(ride);
    }

    // Public method to display driver info
    void getDriverInfo() const {
        cout << "Driver ID: " << driverID << endl;
        cout << "Name: " << name << endl;
        cout << "Rating: " << rating << endl;
        cout << "Total Rides Completed: " << assignedRides.size() << endl;

        double totalEarnings = 0.0;
        for (const auto& ride : assignedRides) {
            totalEarnings += ride->fare();
        }
        cout << "Total Earnings: $" << totalEarnings << endl;
    }

    int getAssignedRideCount() const {
        return assignedRides.size();
    }
};

// ---------------------------------------------------------
// Rider Class (encapsulation)
// ---------------------------------------------------------
class Rider {
private:
    int riderID;
    string name;
    vector<shared_ptr<Ride>> requestedRides; // private, encapsulated

public:
    Rider(int id, string riderName)
        : riderID(id), name(riderName) {}

    // Public method to add a ride request to the private list
    void requestRide(shared_ptr<Ride> ride) {
        requestedRides.push_back(ride);
    }

    // Public method to display ride history
    void viewRides() const {
        cout << "Rider ID: " << riderID << endl;
        cout << "Name: " << name << endl;
        cout << "Ride History:" << endl;

        if (requestedRides.empty()) {
            cout << "  No rides requested yet." << endl;
            return;
        }

        for (const auto& ride : requestedRides) {
            ride->rideDetails();
            cout << "----------------------" << endl;
        }
    }
};

// ---------------------------------------------------------
// Main: Demonstrate System Functionality
// ---------------------------------------------------------
int main() {
    cout << "===== RIDE SHARING SYSTEM (C++) =====\n\n";

    // Create rides of different types (polymorphism)
    shared_ptr<Ride> ride1 = make_shared<StandardRide>(101, "Downtown", "Airport", 12.5);
    shared_ptr<Ride> ride2 = make_shared<PremiumRide>(102, "Mall", "Stadium", 8.0);
    shared_ptr<Ride> ride3 = make_shared<StandardRide>(103, "Library", "University", 3.2);

    // Store different ride types in a single collection
    vector<shared_ptr<Ride>> rides = { ride1, ride2, ride3 };

    cout << "----- All Ride Details (Polymorphism) -----\n";
    for (const auto& ride : rides) {
        ride->rideDetails(); // calls correct overridden method
        cout << endl;
    }

    // Create a driver and assign rides (encapsulation)
    Driver driver1(1, "Alice Johnson", 4.9);
    driver1.addRide(ride1);
    driver1.addRide(ride2);

    cout << "----- Driver Info -----\n";
    driver1.getDriverInfo();
    cout << endl;

    // Create a rider and request rides (encapsulation)
    Rider rider1(501, "Bob Smith");
    rider1.requestRide(ride1);
    rider1.requestRide(ride3);

    cout << "----- Rider Ride History -----\n";
    rider1.viewRides();

    return 0;
}
