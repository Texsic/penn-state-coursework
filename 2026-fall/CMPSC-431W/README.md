# CMPSC 431W: Database Management Systems
*Fall 2026*

Relational database design and use: ER modeling, SQL, triggers and views, JDBC, and normalization, all in Apache Derby inside NetBeans.

| Project | What Mohammad built | Tools |
|---|---|---|
| Project 2: We Are Tours | A tour company database built from written requirements through ER design, 3NF normalization and an eight-table build, plus a menu-driven Java program that books tours and enforces rules the tables cannot, such as seat capacity and no overlapping tours. | SQL, Java, JDBC, Java DB |
| Project 1: Valley Manufacturing | An ER diagram with a weak entity, the relational schema, and a six-table database with named constraints, test data and SQL for twelve business questions. | SQL, Java DB, NetBeans |
| Assignment 10: JDBC programs | Two Java programs that query faculty salaries with a `PreparedStatement` and update a department record. | Java, JDBC |
| Assignment 9: Assertions, triggers and views | An enrollment cap assertion, a notification trigger, and two views with queries rewritten to use them. | SQL |
| Assignment 11: Normalization | A grant agency universal relation taken from 1NF to 3NF, ending with six relations. | Relational theory |

**Code:** [code/project-1-vm](code/project-1-vm/) (schema, test data, constraint checks and 12 queries) and [code/project-2-wearetours](code/project-2-wearetours/) (SQL build steps, 15 role queries and the Java/JDBC app). The app reads `DB_URL`, `DB_USER` and `DB_PASSWORD` from environment variables.

Notes: Project 2 was set up as a team project; Mohammad did it solo.

## Figures

Valley Manufacturing ER diagram (Project 1).

![Valley Manufacturing ER diagram](figures/project-1-vm-er-diagram.png)
