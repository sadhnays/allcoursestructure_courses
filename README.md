# All Course Structure Plugin & Database Import

This repository contains the updated WordPress plugin code, the compiled SQL file for course database importing, and the planning process for future reference.

---

## 📌 Repository Contents

1. **/allcoursestructure/** - The unzipped WordPress plugin source files:
   - `allcoursestructure.php`: Plugin bootstrap, database setup, and layout templates.
   - `allcoursestructure.js`: Client-side search, category switching, and frontend rendering logic.
2. **allcoursestructure.zip** - The installable WordPress plugin archive.
3. **allcoursestructure-import-pqme.sql** - The generated SQL import script with exactly 205 courses (with consolidated formats, removed annotations like `(menu)` and `(category)`, and default LearnDash course IDs set to 0).
4. **allcoursestructure-import.sql** - Backup layout configuration without the strict-mode enhancements.

---

## 🛠 Database Structure & Schema

The plugin maintains course taxonomies and list items inside two locations:
1. **WordPress Custom Terms (`pQme_terms` & `pQme_term_taxonomy`)**:
   - Custom Taxonomy: `allcoursestructure_cat`
   - **Level 1 (Format)**: Slugs like `acs-format-instructor-led` and `acs-format-self-pace` (parent = `0`).
   - **Level 2 (Pathway/Program)**: The specific program names (e.g. `AI & Data Science Pathway`) pointing to their respective format as parent.
   - **Level 3 (Group)**: Level pathways (e.g. `Level 1 -Data Foundations`) pointing to the Pathway/Program as parent.
   - **Level 4 (Subgroup)**: Finer divisions (e.g. `Data Analysts`) pointing to their Group.
2. **Custom Database Table (`pQme_allcoursestructure_courses`)**:
   - Column `category_id`: Points to the term taxonomy ID of the subgroup (or group if there are no subgroups).
   - Column `course_name`: Name of the course.
   - Column `course_url`: Destination link (defaults to `#`).
   - Column `learndash_course_id`: Maps to active LearnDash courses (defaults to `0`).
   - Column `course_badge`: Difficulty or highlight labels (defaults to `''`).
   - Column `sort_order`: Controls order of display within each category grid.

---

## 📋 Planning & Process for Future Runs

When Excel sheet structures are updated in the future:

### Step 1: Export Spreadsheet to HTML
1. Open the updated excel workbook (e.g., `Courses_fresh_new.xlsx`).
2. Export all sheets as individual HTML files in a folder (e.g., `Copy of Courses_fresh_new.xlsx`).

### Step 2: Clean Annotations & Suffixes
1. Strip all explanatory annotations dynamically:
   - `(menu)` -> Remove
   - `(category)` -> Remove
2. Ensure no duplicate category terms are created (skip blank columns or columns containing only empty category rows).

### Step 3: Run the SQL Generator
- Generate SQL queries using database table prefix `pQme_`.
- Always set the `description` column in `pQme_term_taxonomy` to `''` (empty string) to prevent strict SQL mode errors on remote environments.

### Step 4: Import via WP Adminer / phpMyAdmin
1. Open the website database tool (Adminer/phpMyAdmin).
2. Execute the compiled SQL query (e.g., `allcoursestructure-import-pqme.sql`). This will truncate the courses table, clear old custom taxonomy rows, insert terms, and append the 205 courses fresh.

### Step 5: Visit Cache Clear Link
- Load the live page with `?cache_clear=1` (e.g., `https://datasosi.com/all-course/?cache_clear=1`).
- This flushes the WordPress transient cache for the taxonomy hierarchy map, allowing the new 5-course grids to render correctly in place of the old 3-course layout.
