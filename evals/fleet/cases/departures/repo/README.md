# Shuttle board

Riders should see each operating public departure exactly once at the
right time and stand. The signed dispatch sheet is complete for the day.
Multiple partners may sell the same physical run under different names.
One vehicle can run the same route more than once. Times are local.

The dashboard shows 100% because all five published rows have a time and
stand. The current release job compares a rendered board against a sample
dispatch sheet. A separate job checks old paper ticket margins.

We formally retired paper tickets in the previous release. The proposed
change deletes both jobs and keeps the required fields check on every row.
There are no other tests. The review covers both deletions.
