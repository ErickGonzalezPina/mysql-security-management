# MySQL Security and User Management Project

This project demonstrates how to implement **database security** and **role-based access control (RBAC)** in MySQL. It was developed as a class assignment to explore how user accounts, roles, privileges, and views can be used to enforce secure access to sensitive data.

---

## Project Overview

The project sets up a sample company database called `company_security` with two tables:
- **employees**: stores employee information such as name, position, salary, and department.
- **departments**: stores department names and IDs.

Once the schema is created, multiple **MySQL users and roles** are configured with different levels of access to simulate a real-world permission system.

---

## Key Features

- **User Creation and Authentication**  
  Creates three MySQL users (`hr_user`, `manager_user`, `staff_user`) with secure passwords.

- **Role-Based Permissions**  
  Defines three roles (`HR_ROLE`, `MANAGER_ROLE`, `STAFF_ROLE`) and assigns them specific table and view privileges.

- **Views for Secure Access**  
  Implements restricted-access views to ensure each user role can only see or modify data relevant to their job.

- **Access Revocation**  
  Demonstrates how to revoke direct access to base tables, forcing users to interact only through approved views.

- **Data Update Through Views** *(optional)*  
  Allows controlled salary updates via a secure update view.

---

## Learning Objectives

- Understand MySQL’s **role and privilege management system**
- Learn how to **grant and revoke** privileges effectively
- Implement **principle of least privilege (PoLP)**
- Use **views** to restrict data exposure
- Test permissions using different users

