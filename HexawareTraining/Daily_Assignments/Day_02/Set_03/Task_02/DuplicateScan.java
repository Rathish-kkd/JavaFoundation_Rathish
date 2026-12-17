package com.hexaware;


import java.util.HashMap;
import java.util.ArrayList;

public class ParcelTracking {

    public static void main(String[] args) {

        HashMap<String, ArrayList<String>> parcels = new HashMap<>();

        String[] trackingNumbers = {
            "P101", "P102", "P103", "P101", "P101", "P102"
        };

        String[] hubs = {
            "Chennai", "Coimbatore", "Bangalore",
            "Chennai", "Hyderabad", "Coimbatore"
        };

        System.out.println("===== PARCEL TRACKING SYSTEM =====");

        for (int i = 0; i < trackingNumbers.length; i++) {

            String tracking = trackingNumbers[i];
            String hub = hubs[i];

            if (parcels.containsKey(tracking)) {

                ArrayList<String> hubList = parcels.get(tracking);

                
                if (hubList.contains(hub)) {

                    System.out.println("Duplicate Scan: "
                            + tracking + " at " + hub);
                }

                else {

                    hubList.add(hub);

                    System.out.println("New Scan: "
                            + tracking + " at " + hub);
                }
            }

            else {

                
                ArrayList<String> hubList = new ArrayList<>();

                hubList.add(hub);

                parcels.put(tracking, hubList);

                System.out.println("New Parcel: "
                        + tracking + " at " + hub);
            }
        }

        System.out.println("\n===== PARCEL DETAILS =====");

        for (String tracking : parcels.keySet()) {

            System.out.println(tracking + " : " + parcels.get(tracking));
        }
    }
}

/*
Sample Output:

===== PARCEL TRACKING SYSTEM =====
New Parcel: P101 at Chennai
New Parcel: P102 at Coimbatore
New Parcel: P103 at Bangalore
Duplicate Scan: P101 at Chennai
New Scan: P101 at Hyderabad
Duplicate Scan: P102 at Coimbatore

===== PARCEL DETAILS =====
P101 : [Chennai, Hyderabad]
P102 : [Coimbatore]
P103 : [Bangalore]

Explanation:

HashMap is used to store parcel tracking numbers
as keys and their scanned hub details as values.

The containsKey() method checks whether the
tracking number already exists.

The get() method retrieves the list of hubs
associated with a tracking number.

The contains() method checks whether the parcel
was already scanned at the same hub.

If the same parcel is scanned again at the same
hub, it reports a duplicate scan.

If the parcel is scanned at a different hub,
the new hub is added to its list.

Time Complexity:

HashMap Lookup: O(1) average
HashMap Insertion: O(1) average
Hub List Search: O(k)

Here, k represents the number of hubs associated
with a tracking number.

Space Complexity: O(n + u)

Here, n represents the number of unique tracking
numbers and u represents the total unique
parcel-hub combinations.

Conclusion:

HashMap provides fast parcel tracking lookup
using tracking numbers as keys.

It avoids repeatedly scanning the complete list
of parcel records and helps detect duplicate
scans efficiently.
*/
