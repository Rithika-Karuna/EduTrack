# EduTrack — Student Management System

![EduTrack Banner](https://img.shields.io/badge/EduTrack-Student%20Management%20System-14b8a6?style=for-the-badge&logo=graduation-cap&logoColor=white)
![HTML5](https://img.shields.io/badge/HTML5-E34F26?style=flat&logo=html5&logoColor=white)
![CSS3](https://img.shields.io/badge/CSS3-1572B6?style=flat&logo=css3&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?style=flat&logo=javascript&logoColor=black)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=flat&logo=mysql&logoColor=white)

A fully functional, professional-grade **Student Management System** built with pure HTML5, CSS3, and Vanilla JavaScript — no frameworks or libraries required. Includes a complete SQL database script for backend integration.

---

## 🗂 Project Structure

```
student-management-system/
│
├── index.html       ← Main HTML page (semantic structure)
├── style.css        ← All styles (responsive, dark theme)
├── script.js        ← All JavaScript logic (CRUD, validation, LocalStorage)
├── database.sql     ← Full MySQL schema + sample data + queries
├── README.md        ← This file
└── screenshots/     ← (Add your own screenshots here)
```

---

## ✨ Features

### Frontend
- **Register Student** — Add new students with full form validation
- **Edit Student** — Inline editing with pre-filled form fields
- **Delete Student** — Confirm-before-delete modal to prevent accidents
- **Live Search** — Instantly filter records by name, email, department, or phone
- **CSV Export** — Download the current records as a `.csv` file
- **Student Count** — Real-time badge showing total record count
- **Demo Data** — Pre-seeded with 3 sample students on first load
- **Toast Notifications** — Non-intrusive feedback for every action
- **Responsive Design** — Works on mobile, tablet, and desktop
- **No dependencies** — Pure HTML, CSS, JavaScript only

### Data Persistence
- All student records are saved in **LocalStorage** — data survives page refreshes

### SQL Backend (database.sql)
- Complete `CREATE DATABASE` + `CREATE TABLE` statements
- 4 related tables: `students`, `departments`, `courses`, `enrollments`
- Primary keys, foreign keys, unique constraints, indexes
- 10 sample students + departments + courses + enrollments
- SELECT, UPDATE, DELETE, INSERT queries
- 5 JOIN examples (INNER, LEFT, three-table, aggregate)
- 2 convenience VIEWs

---

## 🖥 How to Run

### Option A — Open directly in browser (simplest)
1. Download or clone the project folder
2. Open `index.html` in any modern browser (Chrome, Firefox, Edge, Safari)
3. That's it — no server or install needed!

### Option B — Local development server (recommended)
Using VS Code with the **Live Server** extension:
1. Open the project folder in VS Code
2. Right-click `index.html` → **Open with Live Server**
3. The app opens at `http://127.0.0.1:5500`

Using Python's built-in server:
```bash
cd student-management-system
python -m http.server 8080
# Open http://localhost:8080 in your browser
```

### Setting up the Database (MySQL)
1. Open MySQL Workbench or your terminal MySQL client
2. Run the SQL script:
   ```sql
   SOURCE /path/to/database.sql;
   ```
   Or paste the contents directly into MySQL Workbench and execute.
3. Verify with:
   ```sql
   USE edutrack_db;
   SELECT * FROM students;
   ```

---

## 🔧 Technologies Used

| Technology | Purpose |
|---|---|
| **HTML5** | Semantic page structure (`<main>`, `<section>`, `<header>`, `<footer>`) |
| **CSS3** | Styling, animations, responsive layout, CSS variables |
| **JavaScript (ES6+)** | DOM manipulation, form validation, LocalStorage, CSV export |
| **LocalStorage API** | Client-side data persistence (no backend required) |
| **MySQL 8** | Relational database schema and queries (via `database.sql`) |

---

## 📐 Form Validation Rules

| Field | Rule |
|---|---|
| Full Name | 2–80 characters, letters/spaces/dots/hyphens only |
| Email | Valid email format, must be unique across all records |
| Department | Must select one from the dropdown |
| Phone | 7–15 digits (numbers only) |

---

## 🗄 SQL Concepts Covered

- `CREATE DATABASE` / `CREATE TABLE` with character set
- **Primary Key** (`AUTO_INCREMENT`)
- **Foreign Keys** with `ON DELETE SET NULL` / `CASCADE`
- **UNIQUE** constraints (email, course_code)
- **Indexes** for performance (`idx_student_name`, etc.)
- `INSERT INTO` with multiple rows
- `SELECT` with `WHERE`, `LIKE`, `GROUP BY`, `ORDER BY`
- `UPDATE` with conditions
- **Soft delete** vs **Hard delete** patterns
- `INNER JOIN`, `LEFT JOIN`, multi-table JOINs
- `COALESCE` for null handling
- **Aggregate functions**: `COUNT`, `AVG`, `CASE`
- **Views** (`CREATE OR REPLACE VIEW`)

---

## 📱 Responsive Breakpoints

| Breakpoint | Layout |
|---|---|
| `>768px` | Two-column form grid, full table |
| `≤768px` | Single-column form, scrollable table, stacked toolbar |
| `≤480px` | Full-width buttons, stacked modal actions |

---

## 🔮 Future Improvements

- [ ] Connect to a real backend (Node.js + Express + MySQL)
- [ ] User authentication (login/logout with JWT)
- [ ] Pagination for large datasets
- [ ] Sort table columns by clicking headers
- [ ] Profile photos for students (file upload)
- [ ] Department analytics dashboard with charts (Chart.js)
- [ ] Dark/Light mode toggle
- [ ] Print-friendly student report cards
- [ ] REST API integration with fetch/axios
- [ ] Unit tests (Jest)

---

## 🧑‍💻 Author

Built as a portfolio/internship-ready project demonstrating:
- Semantic HTML5 and accessibility
- Modern CSS techniques (variables, grid, flexbox, animations)
- Vanilla JavaScript CRUD with LocalStorage
- Relational database design with SQL

---

## 📄 License

This project is open source and free to use for educational and portfolio purposes.
