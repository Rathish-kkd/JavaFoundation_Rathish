
# Day 07 - Set 01 - Task 05

**Name:** Rathish M  
**Batch:** 9

## Join Type Selection - Logistics Shipment Analysis

| Query | Business Question | Join Type | Reason |
|---|---|---|---|
| 1 | Display shipments with customer and carrier names | INNER JOIN | Returns only shipments having matching customer and carrier records. |
| 2 | Find shipments delayed by more than 2 days | INNER JOIN | Combines shipment and carrier details for delayed shipments. |
| 3 | Display origin and destination hubs | INNER JOIN | Matches each shipment with its origin and destination hubs. |
| 4 | Find customers without shipments | LEFT JOIN | Includes all customers and identifies those without matching shipments using NULL. |
| 5 | Find hubs without outbound shipments | LEFT JOIN | Includes all hubs and identifies hubs without outgoing shipments. |
| 6 | Display all hubs and their outbound shipments | LEFT JOIN | Displays every hub, even if it has no outbound shipments. |
| 7 | Display all carriers and their shipments | RIGHT JOIN | Includes every carrier, even if it has no shipments. |
| 8 | Display all customers and their shipment details | RIGHT JOIN | Includes every customer, even if they have not made shipments. |
| 9 | Display employees with their supervisors | SELF JOIN | Joins the employees table with itself to find supervisor details. |
| 10 | Display delivery events with shipment and carrier details | INNER JOIN | Returns delivery events with matching shipment and carrier information. |

## Conclusion

Different JOIN types are used depending on the business requirement. INNER JOIN retrieves matching records, LEFT JOIN and RIGHT JOIN preserve unmatched records from one table, and SELF JOIN is used to retrieve relationships within the same table.
