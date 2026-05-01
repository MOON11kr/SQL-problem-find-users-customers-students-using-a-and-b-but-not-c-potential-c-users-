# SQL Problem: Customers Interested in Product C

## 📌 Problem Statement

Your company wants to promote **Product C** to customers who have already shown interest in related products **A** and **B**, but have **not purchased C yet**.

These customers are considered **high-potential targets** for marketing campaigns.

---

## 🧱 Database Schema

### **Customers Table**

| Column Name   | Type     |
| ------------- | -------- |
| customer_id   | INT (PK) |
| customer_name | VARCHAR  |

* `customer_id` is the primary key
* Contains basic customer information

---

### **Orders Table**

| Column Name  | Type     |
| ------------ | -------- |
| order_id     | INT (PK) |
| customer_id  | INT (FK) |
| product_name | VARCHAR  |

* `order_id` is the primary key
* `customer_id` references `Customers`
* `product_name` stores the product purchased

---

## 🎯 Objective

Write an SQL query to return:

* `customer_id`
* `customer_name`

### ✅ Conditions:

A customer must:

* Have purchased **Product 'A'**
* Have purchased **Product 'B'**
* **NOT** have purchased **Product 'C'**

---

## 📤 Output Requirements

* Return results **ordered by `customer_id`**
* Only include customers satisfying all conditions

---

## 🧪 Example

### Input

#### Customers

| customer_id | customer_name |
| ----------- | ------------- |
| 1           | Daniel        |
| 2           | Diana         |
| 3           | Elizabeth     |
| 4           | John          |

#### Orders

| order_id | customer_id | product_name |
| -------- | ----------- | ------------ |
| 10       | 1           | A            |
| 20       | 1           | B            |
| 30       | 1           | D            |
| 40       | 1           | C            |
| 50       | 2           | A            |
| 60       | 3           | A            |
| 70       | 3           | B            |
| 80       | 3           | D            |
| 90       | 4           | C            |

---

### Output

| customer_id | customer_name |
| ----------- | ------------- |
| 3           | Elizabeth     |

---

## 🧠 Approach

This problem is best solved using:

* `EXISTS` → to check if a product was purchased
* `NOT EXISTS` → to ensure a product was not purchased

### Pattern:

```
EXISTS (Product A)
AND EXISTS (Product B)
AND NOT EXISTS (Product C)
```

---

## ✅ Solution Query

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

## 💡 Key Takeaways

* Use `EXISTS` for **presence checks**
* Use `NOT EXISTS` for **absence checks**
* Always link subquery with outer query using:

  ```
  o.customer_id = c.customer_id
  ```
* Use aliases (`c`, `o`) to keep queries clean and readable

---

## 🚀 Skill Learned

This is a **core SQL interview pattern** used in:

* product recommendation systems
* user behavior analysis
* filtering based on multiple conditions

Mastering this pattern will help you solve **many real-world SQL problems**.
