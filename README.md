# SQL Practice – EXISTS / NOT EXISTS Pattern

## 📌 Overview

This repository contains three SQL problems that demonstrate a core filtering pattern used in real-world data querying and technical interviews:

* Checking **presence** of records (`EXISTS`)
* Checking **absence** of records (`NOT EXISTS`)

These problems model common business scenarios such as:

* Customer targeting
* User behavior analysis
* Academic/course filtering

---

## 🧠 Key Concept

The pattern used across all problems is:

```sql
EXISTS (condition_1)
AND EXISTS (condition_2)
AND NOT EXISTS (condition_3)
```

### Interpretation:

* `EXISTS` → at least one matching record is present
* `NOT EXISTS` → no matching record is present

This approach is preferred when:

* You only need to check existence (not counts)
* You want efficient filtering
* You want clean, readable logic

---

# 📂 Problem 1: Customers & Orders

## 🎯 Objective

Retrieve customers who:

* Purchased product **A**
* Purchased product **B**
* Did **not** purchase product **C**

---

## 🧱 Schema

### Customers

| Column Name   | Type     |
| ------------- | -------- |
| customer_id   | INT (PK) |
| customer_name | VARCHAR  |

### Orders

| Column Name  | Type     |
| ------------ | -------- |
| order_id     | INT (PK) |
| customer_id  | INT (FK) |
| product_name | VARCHAR  |

---

## ✅ Solution

```sql
SELECT c.customer_id, c.customer_name
FROM Customers c
WHERE 
    EXISTS (
        SELECT 1
        FROM Orders o
        WHERE o.customer_id = c.customer_id
          AND o.product_name = 'A'
    )
AND EXISTS (
        SELECT 1
        FROM Orders o
        WHERE o.customer_id = c.customer_id
          AND o.product_name = 'B'
    )
AND NOT EXISTS (
        SELECT 1
        FROM Orders o
        WHERE o.customer_id = c.customer_id
          AND o.product_name = 'C'
    )
ORDER BY c.customer_id;
```

---

# 📂 Problem 2: Users & Activity

## 🎯 Objective

Retrieve users who:

* Used feature **A**
* Used feature **B**
* Did **not** use feature **C**

---

## 🧱 Schema

### Users

| Column Name | Type     |
| ----------- | -------- |
| user_id     | INT (PK) |
| user_name   | VARCHAR  |

### UserActivity

| Column Name  | Type     |
| ------------ | -------- |
| user_id      | INT (FK) |
| feature_name | VARCHAR  |

---

## ✅ Solution

```sql
SELECT u.user_id, u.user_name
FROM Users u
WHERE 
    EXISTS (
        SELECT 1
        FROM UserActivity a
        WHERE a.user_id = u.user_id
          AND a.feature_name = 'A'
    )
AND EXISTS (
        SELECT 1
        FROM UserActivity a
        WHERE a.user_id = u.user_id
          AND a.feature_name = 'B'
    )
AND NOT EXISTS (
        SELECT 1
        FROM UserActivity a
        WHERE a.user_id = u.user_id
          AND a.feature_name = 'C'
    )
ORDER BY u.user_id;
```

---

# 📂 Problem 3: Students & Enrollments

## 🎯 Objective

Retrieve students who:

* Enrolled in course **101**
* Enrolled in course **102**
* Did **not** enroll in course **103**

---

## 🧱 Schema

### Students

| Column Name  | Type     |
| ------------ | -------- |
| student_id   | INT (PK) |
| student_name | VARCHAR  |

### Enrollments

| Column Name | Type     |
| ----------- | -------- |
| student_id  | INT (FK) |
| course_id   | INT      |

---

## ✅ Solution

```sql
SELECT s.student_id, s.student_name
FROM Students s
WHERE 
    EXISTS (
        SELECT 1
        FROM Enrollments e
        WHERE e.student_id = s.student_id
          AND e.course_id = 101
    )
AND EXISTS (
        SELECT 1
        FROM Enrollments e
        WHERE e.student_id = s.student_id
          AND e.course_id = 102
    )
AND NOT EXISTS (
        SELECT 1
        FROM Enrollments e
        WHERE e.student_id = s.student_id
          AND e.course_id = 103
    )
ORDER BY s.student_id;
```

---

## 🔍 How It Works

Each query:

1. Iterates over the main table (Customers / Users / Students)
2. Uses correlated subqueries to:

   * Confirm required records exist
   * Ensure unwanted records do not exist
3. Filters results accordingly

---

## ⚠️ Common Pitfalls

* Incorrect alias usage
* Missing correlation condition (`outer.id = inner.id`)
* Misplacing `NOT EXISTS` inside another subquery
* Case sensitivity issues in table names
* Referencing inner aliases in `ORDER BY`

---

## 🚀 When to Use This Pattern

Use `EXISTS / NOT EXISTS` when:

* You are checking **presence/absence**
* You want **efficient filtering**
* You want to avoid aggregation (`GROUP BY`)

---

## 🏁 Summary

This pattern is widely used in:

* Recommendation systems
* Behavioral analytics
* Data filtering tasks

Mastering it improves both:

* Query performance
* Problem-solving clarity

---

