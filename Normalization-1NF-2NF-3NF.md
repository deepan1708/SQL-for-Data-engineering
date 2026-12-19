#SQL Database Normalization
Designing Efficient, Consistent, and Scalable Relational Databases
SQLDatabase DesignLearning

#Overview
Database normalization is a fundamental concept in relational database design.

It is the process of organizing data into well-structured tables to minimize redundancy, improve data integrity, and prevent database anomalies.

This repository documents my understanding of SQL normalization through theoretical explanations, practical examples, and database design concepts.

#Learning Objectives
Understand the purpose of database normalization.
Identify and eliminate redundant data.
Understand functional dependencies.
Differentiate between partial and transitive dependencies.
Apply normalization techniques from 1NF to 5NF.
Understand database anomalies.
Design efficient relational database structures.
Strengthen SQL and data engineering fundamentals.
📚 Table of Contents
Introduction to Normalization
Why Normalization Is Important
Database Anomalies
Functional Dependencies
First Normal Form (1NF)
Second Normal Form (2NF)
Third Normal Form (3NF)
Boyce-Codd Normal Form (BCNF)
Fourth Normal Form (4NF)
Fifth Normal Form (5NF)
Normalization vs. Denormalization
Interview Preparation
1. Introduction to Normalization
Normalization is a database design technique used to organize data into related tables.

Primary Objectives
✅ Minimize data redundancy

✅ Improve data consistency

✅ Maintain data integrity

✅ Prevent insertion anomalies

✅ Prevent update anomalies

✅ Prevent deletion anomalies

2. Why Is Normalization Important?
Consider the following EMPLOYEE table.

Emp_ID	Emp_Name	Dept_ID	Dept_Name
101	Deepan	10	IT
102	Rahul	20	HR
103	Arun	10	IT
104	Kumar	10	IT
Problems
Department information is repeated.
Updating department details requires modifying multiple records.
Inconsistent department information may occur.
Deleting employee records could remove important department information.
Solution: Normalize the Database
EMPLOYEE

Emp_ID	Emp_Name	Dept_ID
101	Deepan	10
102	Rahul	20
103	Arun	10
104	Kumar	10
DEPARTMENT

Dept_ID	Dept_Name
10	IT
20	HR
Benefits
Department information is stored once.
Data duplication is reduced.
Updates become easier.
Data consistency improves.
3. Database Anomalies
Database anomalies are problems that occur when data is poorly organized.

3.1 Insertion Anomaly
An insertion anomaly occurs when new information cannot be inserted without adding unrelated information.

Example:

A new department cannot be inserted into a table that requires an employee ID.

3.2 Update Anomaly
An update anomaly occurs when the same information exists in multiple records and must be updated separately.

Example:

Changing the IT department name requires updating several employee records.

3.3 Deletion Anomaly
A deletion anomaly occurs when deleting one record unintentionally removes other important information.

Example:

Deleting the only employee in a department also removes that department's details.

4. Functional Dependencies
A functional dependency describes the relationship between attributes in a relational table.

Syntax
A → B

This means attribute A uniquely determines attribute B.

Example
Emp_ID → Emp_Name

Each employee ID determines one employee name.

Important Dependency Types
Dependency	Description
Functional Dependency	One attribute determines another
Full Functional Dependency	Depends on the complete candidate key
Partial Dependency	Depends on part of a composite candidate key
Transitive Dependency	An indirect dependency through another attribute
Multivalued Dependency	One attribute determines a set of independent values
5. First Normal Form (1NF)
Definition
A table satisfies First Normal Form when:

Each column contains atomic values.
Repeating groups are eliminated.
Each row can be uniquely identified.
Before 1NF
Student_ID	Student_Name	Courses
101	Deepan	SQL, Python
102	Rahul	Java, SQL
Problem:

The Courses column contains| Student_ID | Student_Name | Course | |------------|--------------|--------| | 101 | Deepan | SQL | | 101 | Deepan | Python | | 102 | Rahul | Java | | 102 | Rahul | SQL |

Result:

Each course is represented individually.

The combination of Student_ID and Course can uniquely identify each enrollment, assuming a student enrolls in each course only once.

6. Second Normal Form (2NF)
Definition
A table satisfies Second Normal Form when:

It satisfies 1NF.
Every non-prime attribute depends on the entire candidate key.
Important Concept
Partial Dependency

A partial dependency occurs when a non-prime attribute depends on only part of a composite candidate key.

Example
ENROLLMENT

Student_ID	Course_ID	Student_Name	Course_Name
101	C01	Deepan	SQL
102	C02	Rahul	Python
Composite Key:

(Student_ID, Course_ID)

Dependencies:

Student_ID → Student_Name

Course_ID → Course_Name

Problem:

Student_Name depends only on Student_ID.

Course_Name depends only on Course_ID.

These are partial dependencies.

After 2NF
STUDENT

Student_ID	Student_Name
101	Deepan
102	Rahul
COURSE

Course_ID	Course_Name
C01	SQL
C02	Python
ENROLLMENT

Student_ID	Course_ID
101	C01
102	C02
Result:

Partial dependencies are eliminated.

7. Third Normal Form (3NF)
Definition
A table satisfies Third Normal Form when:

It satisfies 2NF.
It contains no transitive dependency of non-prime attributes on candidate keys.
Example
EMPLOYEE

Emp_ID	Emp_Name	Dept_ID	Dept_Name
101	Deepan	10	IT
102	Rahul	20	HR
Dependencies:

Emp_ID → Dept_ID

Dept_ID → Dept_Name

Therefore:

Emp_ID → Dept_Name

Problem:

Dept_Name depends indirectly on Emp_ID through Dept_ID.

This creates a transitive dependency.

After 3NF
EMPLOYEE

Emp_ID	Emp_Name	Dept_ID
101	Deepan	10
102	Rahul	20
DEPARTMENT

Dept_ID	Dept_Name
10	IT
20	HR
Result:

The transitive dependency is eliminated.

8. Boyce-Codd Normal Form (BCNF)
BCNF is a stricter version of 3NF.

Rule
For every non-trivial functional dependency:

A → B

A must be a superkey.

Key Concept
Every determinant must be a superkey.

BCNF addresses certain dependency-related problems that can remain in tables satisfying 3NF.

9. Fourth Normal Form (4NF)
Definition
A table satisfies Fourth Normal Form when:

It satisfies BCNF.
It has no non-trivial multivalued dependencies unless the determinant is a superkey.
Key Concept
Multivalued Dependency

A →→ B

Fourth Normal Form helps eliminate redundancy caused by independent multivalued relationships.

10. Fifth Normal Form (5NF)
Definition
A table satisfies Fifth Normal Form when:

It satisfies 4NF.
Every non-trivial join dependency is implied by candidate keys.
Key Concept
Join Dependency

5NF addresses redundancy that can occur when relationships are decomposed into multiple tables.

11. Normalization vs. Denormalization
Normalization	Denormalization
Reduces redundancy	May introduce redundancy
Improves consistency	Can improve read performance
Separates related entities	May combine related information
Common in transactional systems	Common in analytical systems
Data Engineering Perspective
Normalization plays an important role in transactional database design.

Denormalization is frequently used in analytical data models, including star schemas, where efficient reporting and querying are priorities.

Both approaches have their place in data engineering.

12. SQL Interview Preparation
Fundamental Questions
What is database normalization?
Why is normalization important?
What are the different normal forms?
What is a functional dependency?
What is a partial dependency?
What is a transitive dependency?
What is the difference between 2NF and 3NF?
What is BCNF?
What is the difference between normalization and denormalization?
Why is denormalization used in data warehouses?
# Key Takeaways
1NF eliminates repeating groups.
2NF eliminates partial dependencies.
3NF addresses transitive dependencies.
BCNF requires every determinant to be a superkey.
4NF addresses multivalued dependencies.
5NF addresses join dependencies.
👨‍💻 About Me
Deepan Saravanan

Aspiring Data Engineer | SQL | Python | Data Engineering

I am continuously strengthening my knowledge of SQL, database design, Python, and data engineering concepts through structured learning and hands-on practice.

This repository is part of my SQL learning journey.

⭐ Support
If you find this repository helpful, consider giving it a star!

Learning SQL one concept at a time.
