# Day 2 – Set 2 – Task 2: Duplicate Claim Detection Using Hashing

## 1. Problem Description

An insurance company needs to identify duplicate claims before processing them.

Sometimes the same policy number may be entered with different letter cases or extra spaces. To avoid treating these as different claims, we normalize the policy number and incident date before checking duplicates.

In this task, we use a `HashSet` to identify repeated combinations of policy numbers and incident dates.

## 2. Java Code

**File Name:** `DuplicateClaims.java`

```java
import java.util.HashSet;

public class DuplicateClaims {

    public static void findDuplicateClaims(String[] policies, String[] dates) {

        HashSet<String> claimRecords = new HashSet<>();

        for (int i = 0; i < policies.length; i++) {

            String cleanPolicy = policies[i]
                    .replaceAll("\\s+", "")
                    .toUpperCase();

            String cleanDate = dates[i]
                    .replaceAll("\\s+", "")
                    .toUpperCase();

            String claimKey = cleanPolicy + "-" + cleanDate;

            if (claimRecords.contains(claimKey)) {

                System.out.println("Duplicate Claim Found: " + policies[i]);

            } else {

                claimRecords.add(claimKey);
            }
        }
    }

    public static void main(String[] args) {

        String[] policyList = {
            "POL-101",
            "POL-102",
            "pol-101",
            " POL-103 ",
            "POL-102"
        };

        String[] dateList = {
            "2026-12-10",
            "2026-12-11",
            "2026-12-10",
            "2026-12-12",
            "2026-12-11"
        };

        System.out.println("Checking Claims:");

        findDuplicateClaims(policyList, dateList);

        System.out.println("\nChecking Empty Input:");

        findDuplicateClaims(new String[0], new String[0]);
    }
}
```

## 3. Sample Output

```text
Checking Claims:
Duplicate Claim Found: pol-101
Duplicate Claim Found: POL-102

Checking Empty Input:
```

## 4. Explanation

### 1. Using HashSet

We use a `HashSet` to store the unique combinations of policy numbers and incident dates.

It does not allow duplicate elements, so it helps us identify repeated claims.

### 2. Data Normalization

Before checking duplicates, we clean the input values.

- `replaceAll("\\s+", "")` removes unnecessary spaces.
- `toUpperCase()` converts all letters into uppercase.
- The same process is applied to the incident date.

This ensures that different formats of the same policy number are treated equally.

### 3. Creating a Unique Key

We combine the cleaned policy number and incident date into a single string.

For example:

```text
POL-101-2026-12-10
```

This combination is used to identify each claim.

### 4. Checking Duplicates

We use the `contains()` method to check whether the combination already exists in the HashSet.

- If the key is already present, the claim is identified as a duplicate.
- Otherwise, the key is added to the HashSet.

In our example, `POL-101` appears again with the same incident date, so it is identified as a duplicate.

## 5. Example

| Original Policy Number | Incident Date | Normalized Key |
|---|---|---|
| POL-101 | 2026-12-10 | POL-101-2026-12-10 |
| pol-101 | 2026-12-10 | POL-101-2026-12-10 |
| POL-102 | 2026-12-11 | POL-102-2026-12-11 |

The first and second records have the same normalized key. Therefore, the second record is identified as a duplicate.

## 6. How Hash Collisions Are Handled

A hash collision happens when two different keys produce the same hash value.

Java's HashSet handles this internally:

- It uses `hashCode()` to identify where an element should be stored.
- It uses `equals()` to compare elements when necessary.
- If two keys have the same hash value but are different, both can be stored.
- If two keys are equal, the duplicate is not added.

Therefore, different claims are not treated as duplicates just because they have the same hash value.

## 7. Time and Space Complexity

Let `n` represent the number of claims and `k` represent the average length of the policy number and date strings.

| Operation | Complexity |
|---|---|
| Normalization and key creation | O(k) per claim |
| HashSet insertion | O(1) average |
| HashSet lookup | O(1) average |
| Overall Time Complexity | O(n × k) average |
| Space Complexity | O(n × k) |

If string lengths are considered bounded, the overall average time complexity becomes O(n) and space complexity becomes O(n).

## 8. Conclusion

HashSet provides an efficient way to identify duplicate insurance claims.

By normalizing policy numbers and incident dates, we can identify repeated claims even when the input contains different letter cases or unnecessary spaces.

It also avoids unnecessary repeated comparisons and is suitable for handling large numbers of claim records.
