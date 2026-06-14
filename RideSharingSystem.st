"==========================================================
 Ride Sharing System - Smalltalk
=========================================================="

"-----------------------------------------
 Ride - base class
-----------------------------------------"
Object subclass: #Ride
    instanceVariableNames: 'rideID pickupLocation dropoffLocation distance'
    classVariableNames: ''
    poolDictionaries: ''
    category: 'RideSharing'.

!Ride class methodsFor: 'creating'!
rideID: anID pickup: pickupLoc dropoff: dropoffLoc distance: aDistance
    | newRide |
    newRide := self new.
    newRide setRideID: anID pickup: pickupLoc dropoff: dropoffLoc distance: aDistance.
    ^ newRide
! !

!Ride methodsFor: 'setup'!
setRideID: anID pickup: pickupLoc dropoff: dropoffLoc distance: aDistance
    "basically the constructor"
    rideID := anID.
    pickupLocation := pickupLoc.
    dropoffLocation := dropoffLoc.
    distance := aDistance.
! !

!Ride methodsFor: 'getters'!
rideID
    ^ rideID
!
pickupLocation
    ^ pickupLocation
!
dropoffLocation
    ^ dropoffLocation
!
distance
    ^ distance
! !

!Ride methodsFor: 'fare'!
fare
    "default fare formula, subclasses override this for their own pricing"
    ^ distance * 1.5
! !

!Ride methodsFor: 'printing'!
rideDetails
    Transcript showCr: 'Ride ID: ', rideID printString.
    Transcript showCr: 'Pickup: ', pickupLocation.
    Transcript showCr: 'Dropoff: ', dropoffLocation.
    Transcript showCr: 'Distance: ', distance printString, ' miles'.
    Transcript showCr: 'Fare: $', self fare printString.
! !


"-----------------------------------------
 StandardRide - just a normal ride
-----------------------------------------"
Ride subclass: #StandardRide
    instanceVariableNames: ''
    classVariableNames: ''
    poolDictionaries: ''
    category: 'RideSharing'.

!StandardRide methodsFor: 'fare'!
fare
    "$1.50/mile plus a small $2 booking fee"
    ^ (distance * 1.5) + 2.0
! !

!StandardRide methodsFor: 'printing'!
rideDetails
    Transcript showCr: '--- Standard Ride ---'.
    super rideDetails.
! !


"-----------------------------------------
 PremiumRide - nicer car, costs more
-----------------------------------------"
Ride subclass: #PremiumRide
    instanceVariableNames: 'luxuryFee'
    classVariableNames: ''
    poolDictionaries: ''
    category: 'RideSharing'.

!PremiumRide class methodsFor: 'creating'!
rideID: anID pickup: pickupLoc dropoff: dropoffLoc distance: aDistance luxuryFee: aFee
    | newRide |
    newRide := self new.
    newRide setRideID: anID pickup: pickupLoc dropoff: dropoffLoc distance: aDistance.
    newRide setLuxuryFee: aFee.
    ^ newRide
! !

!PremiumRide methodsFor: 'setup'!
setLuxuryFee: aFee
    luxuryFee := aFee.
! !

!PremiumRide methodsFor: 'getters'!
luxuryFee
    ^ luxuryFee
! !

!PremiumRide methodsFor: 'fare'!
fare
    "premium rides are $3/mile + $4 booking fee + whatever the luxury fee is"
    ^ (distance * 3.0) + 4.0 + luxuryFee
! !

!PremiumRide methodsFor: 'printing'!
rideDetails
    Transcript showCr: '--- Premium Ride ---'.
    super rideDetails.
    Transcript showCr: 'Luxury Fee: $', luxuryFee printString.
! !


"-----------------------------------------
 Driver
-----------------------------------------"
Object subclass: #Driver
    instanceVariableNames: 'driverID name rating assignedRides'
    classVariableNames: ''
    poolDictionaries: ''
    category: 'RideSharing'.

!Driver class methodsFor: 'creating'!
id: anID name: aName rating: aRating
    | d |
    d := self new.
    d setDriverID: anID name: aName rating: aRating.
    ^ d
! !

!Driver methodsFor: 'setup'!
setDriverID: anID name: aName rating: aRating
    driverID := anID.
    name := aName.
    rating := aRating.
    "keeping this private, only addRide can touch it"
    assignedRides := OrderedCollection new.
! !

!Driver methodsFor: 'getters'!
driverID
    ^ driverID
!
name
    ^ name
!
rating
    ^ rating
! !

!Driver methodsFor: 'rides'!
addRide: aRide
    "only way to add to assignedRides from outside this class"
    assignedRides add: aRide.
! !

!Driver methodsFor: 'printing'!
getDriverInfo
    | total |
    total := 0.
    assignedRides do: [ :r | total := total + r fare ].

    Transcript showCr: 'Driver ID: ', driverID printString.
    Transcript showCr: 'Name: ', name.
    Transcript showCr: 'Rating: ', rating printString.
    Transcript showCr: 'Rides completed: ', assignedRides size printString.
    Transcript showCr: 'Total earnings: $', total printString.
! !


"-----------------------------------------
 Rider
-----------------------------------------"
Object subclass: #Rider
    instanceVariableNames: 'riderID name requestedRides'
    classVariableNames: ''
    poolDictionaries: ''
    category: 'RideSharing'.

!Rider class methodsFor: 'creating'!
id: anID name: aName
    | r |
    r := self new.
    r setRiderID: anID name: aName.
    ^ r
! !

!Rider methodsFor: 'setup'!
setRiderID: anID name: aName
    riderID := anID.
    name := aName.
    requestedRides := OrderedCollection new.
! !

!Rider methodsFor: 'getters'!
riderID
    ^ riderID
!
name
    ^ name
! !

!Rider methodsFor: 'rides'!
requestRide: aRide
    requestedRides add: aRide.
! !

!Rider methodsFor: 'printing'!
viewRides
    Transcript showCr: 'Rider ID: ', riderID printString.
    Transcript showCr: 'Name: ', name.
    Transcript showCr: 'Ride history:'.

    requestedRides isEmpty
        ifTrue: [ Transcript showCr: '  (no rides yet)' ]
        ifFalse: [
            requestedRides do: [ :r |
                r rideDetails.
                Transcript showCr: '----------------------'.
            ]
        ]
! !


"-----------------------------------------
 main - just testing everything out
-----------------------------------------"
| ride1 ride2 ride3 allRides driver1 rider1 |

Transcript showCr: '===== Ride Sharing System ====='.
Transcript showCr: ''.

"a couple test rides, mixing standard and premium"
ride1 := StandardRide rideID: 101 pickup: 'Downtown' dropoff: 'Airport' distance: 12.5.
ride2 := PremiumRide rideID: 102 pickup: 'Mall' dropoff: 'Stadium' distance: 8.0 luxuryFee: 5.0.
ride3 := StandardRide rideID: 103 pickup: 'Library' dropoff: 'University' distance: 3.2.

allRides := OrderedCollection new.
allRides add: ride1; add: ride2; add: ride3.

Transcript showCr: '-- all rides --'.
allRides do: [ :r |
    r rideDetails.
    Transcript showCr: ''.
].

"give the driver a couple rides"
driver1 := Driver id: 1 name: 'Alice Johnson' rating: 4.9.
driver1 addRide: ride1.
driver1 addRide: ride2.

Transcript showCr: '-- driver info --'.
driver1 getDriverInfo.
Transcript showCr: ''.

"and a rider with some ride history"
rider1 := Rider id: 501 name: 'Bob Smith'.
rider1 requestRide: ride1.
rider1 requestRide: ride3.

Transcript showCr: '-- rider history --'.
rider1 viewRides.