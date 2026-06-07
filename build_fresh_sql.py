import os
import re
import sys
from bs4 import BeautifulSoup

# Paths relative to the script's directory
current_dir = os.path.dirname(os.path.abspath(__file__))
# Resolve two levels up to reach "wordpres backup" directory
parent_dir = os.path.dirname(os.path.dirname(current_dir))
dir_path = os.path.join(parent_dir, "Copy of Courses_fresh_new.xlsx")
output_sql_path = os.path.join(current_dir, "allcoursestructure-import-pqme.sql")

def clean_text(text):
    if not text:
        return ""
    text = text.strip()
    # Strip (menu) and (category) suffixes
    text = re.sub(r'\s*\(\s*menu\s*\)', '', text, flags=re.IGNORECASE)
    text = re.sub(r'\s*\(\s*category\s*\)', '', text, flags=re.IGNORECASE)
    text = re.sub(r':\s*$', '', text)
    return text.strip()

def make_slug(name, prefix):
    # Normalize slug
    cleaned = re.sub(r'[^a-zA-Z0-9\s-]', '', name.lower())
    cleaned = re.sub(r'[\s-]+', '-', cleaned).strip('-')
    return f"{prefix}-{cleaned}"[:150]

# Mapping sheets to their shortcodes and program details (ordered for desired database term ID insertion sequence)
sheets_info = [
    # Instructor Led - Online pathways
    {"file": "AI & Data Science Pathway .html", "prog_name": "AI & Data Science Pathway", "slug": "acs-ai-ds-pathway", "idx": 0},
    {"file": "AI Bootcamp Series.html", "prog_name": "AI Bootcamp Series", "slug": "acs-ai-bootcamp-series", "idx": 2},
    {"file": "AI Professional Cert.html", "prog_name": "AI Professional Cert", "slug": "acs-ai-prof-cert", "idx": 4},
    
    # Self-Pace Online pathways (ordered: Foundation Courses first, then AI Skill Pathway, then AI Hybrid Series)
    {"file": "Foundation Courses.html", "prog_name": "Foundation Courses", "slug": "acs-foundation-courses", "idx": 5},
    {"file": "AI Skill Pathway.html", "prog_name": "AI Skill Pathway", "slug": "acs-ai-skill-pathway", "idx": 3},
    {"file": "AI Hybrid Series.html", "prog_name": "AI Hybrid Series", "slug": "acs-ai-hybrid-series", "idx": 1}
]

sql = []
sql.append("-- ============================================================")
sql.append("--  All Course Structure — PATHWAYS FRESH IMPORT")
sql.append("--  Generated dynamically from HTML sheet exports")
sql.append("-- ============================================================")
sql.append("")
sql.append("SET NAMES utf8mb4;")
sql.append("")
sql.append("-- ============================================================")
sql.append("-- PART 1: CREATE TABLE & DELETE ALL OLD TAXONOMY DATA")
sql.append("-- ============================================================")
sql.append("DROP TABLE IF EXISTS `pQme_allcoursestructure_courses`;")
sql.append("CREATE TABLE `pQme_allcoursestructure_courses` (")
sql.append("  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,")
sql.append("  `course_name` VARCHAR(255) NOT NULL,")
sql.append("  `course_url` TEXT NOT NULL,")
sql.append("  `learndash_course_id` INT UNSIGNED NOT NULL DEFAULT 0,")
sql.append("  `category_id` INT UNSIGNED NOT NULL DEFAULT 0,")
sql.append("  `sort_order` INT UNSIGNED NOT NULL DEFAULT 0,")
sql.append("  `is_hidden` TINYINT UNSIGNED NOT NULL DEFAULT 0,")
sql.append("  `course_badge` VARCHAR(50) NOT NULL DEFAULT '',")
sql.append("  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,")
sql.append("  PRIMARY KEY (`id`)")
sql.append(") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;")
sql.append("")
sql.append("DELETE FROM `pQme_term_taxonomy` WHERE taxonomy = 'allcoursestructure_cat';")
sql.append("DELETE FROM `pQme_terms` WHERE slug LIKE 'acs-%';")
sql.append("")
sql.append("-- ============================================================")
sql.append("-- PART 2: INSERT PATHWAY TAXONOMIES")
sql.append("-- ============================================================")
sql.append("")
sql.append("-- Format: Instructor Led - Online")
sql.append("INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Instructor Led - Online', 'acs-format-instructor-led', 1);")
sql.append("SET @f_instructor_led = LAST_INSERT_ID();")
sql.append("INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_instructor_led, 'allcoursestructure_cat', '', 0, 0);")
sql.append("")
sql.append("-- Format: Self-Pace Online")
sql.append("INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Self-Pace Online', 'acs-format-self-pace', 2);")
sql.append("SET @f_self_pace = LAST_INSERT_ID();")
sql.append("INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_self_pace, 'allcoursestructure_cat', '', 0, 0);")
sql.append("")

for info in sheets_info:
    file_name = info["file"]
    prog_name = info["prog_name"]
    slug = info["slug"]
    idx = info["idx"]
    
    file_path = os.path.join(dir_path, file_name)
    if not os.path.exists(file_path):
        print(f"Warning: File not found: {file_path}", file=sys.stderr)
        continue
        
    with open(file_path, "r", encoding="utf-8") as f:
        html = f.read()
        
    soup = BeautifulSoup(html, "html.parser")
    table = soup.find("table", class_="waffle")
    if not table:
        print(f"Warning: No table found in {file_name}", file=sys.stderr)
        continue
        
    rows = table.find_all("tr")
    num_rows = len(rows)
    # Estimate columns
    num_cols = 0
    for r in rows:
        cols = r.find_all(["td", "th"])
        num_cols = max(num_cols, len(cols))
        
    # Build 2D grid
    grid = [[None for _ in range(num_cols + 20)] for _ in range(num_rows)]
    
    for r_idx, row in enumerate(rows):
        c_idx = 0
        tds = row.find_all("td")
        for td in tds:
            while c_idx < len(grid[r_idx]) and grid[r_idx][c_idx] is not None:
                c_idx += 1
                
            colspan = int(td.get("colspan", 1))
            rowspan = int(td.get("rowspan", 1))
            text = td.get_text().strip()
            
            for dr in range(rowspan):
                for dc in range(colspan):
                    curr_r = r_idx + dr
                    curr_c = c_idx + dc
                    if curr_r < len(grid) and curr_c < len(grid[curr_r]):
                        grid[curr_r][curr_c] = text
            c_idx += colspan

    # Find Format
    format_cell = None
    for c in range(len(grid[0])):
        val = clean_text(grid[0][c])
        if val in ["Instructor Led - Online", "Self-Pace Online"]:
            format_cell = val
            break
            
    if not format_cell:
        # Fallback based on typical sheet structure
        if "Bootcamp" in file_name or "Professional" in file_name or "Science" in file_name or "Cert" in file_name:
            format_cell = "Instructor Led - Online"
        else:
            format_cell = "Self-Pace Online"
            
    format_var = "@f_instructor_led" if format_cell == "Instructor Led - Online" else "@f_self_pace"
    
    sql.append(f"-- ══════════════ SHEET: {prog_name} ══════════════")
    sql.append(f"  -- Program Name: {prog_name}")
    sql.append(f"  INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('{prog_name}', '{slug}', 1);")
    pathway_var = f"@f_{idx}_p"
    sql.append(f"  SET {pathway_var} = LAST_INSERT_ID();")
    sql.append(f"  INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES ({pathway_var}, 'allcoursestructure_cat', '', {format_var}, 0);")
    sql.append("")
    
    # Process columns
    g_idx = 0
    for c in range(len(grid[0])):
        # Get Group name from row 1
        if len(grid) <= 1:
            continue
        group_raw = grid[1][c]
        if not group_raw:
            continue
        group_name = clean_text(group_raw)
        if not group_name:
            continue
            
        g_idx += 1
        group_var = f"{pathway_var}_g_{g_idx}"
        group_slug = make_slug(group_name, f"acs-g-{idx}-{g_idx}")
        
        group_name_esc = group_name.replace("'", "\\'")
        sql.append(f"    -- Group: {group_name}")
        sql.append(f"    INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('{group_name_esc}', '{group_slug}', {g_idx});")
        sql.append(f"    SET {group_var} = LAST_INSERT_ID();")
        sql.append(f"    INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES ({group_var}, 'allcoursestructure_cat', '', {pathway_var}, 0);")
        sql.append("")
        
        # Scan for subgroups and courses
        s_idx = 0
        current_subgroup_var = None
        course_counter = 0
        
        for r in range(2, len(grid)):
            cell_val = grid[r][c]
            if not cell_val:
                continue
            cleaned_cell = cell_val.strip()
            if not cleaned_cell:
                continue
                
            # Check if this cell is a subgroup
            is_subgroup = "(category)" in cell_val.lower() or "(category" in cell_val.lower()
            
            # Special check for single-column sheets (like Foundation Courses) where row 1 is the group and we have no subgroups.
            # In single column sheets, there are no other category rows.
            # In multi-column sheets, subgroups will be marked with (category).
            if is_subgroup:
                s_idx += 1
                subgroup_name = clean_text(cell_val)
                subgroup_name_esc = subgroup_name.replace("'", "\\'")
                current_subgroup_var = f"{group_var}_s_{s_idx}"
                subgroup_slug = make_slug(subgroup_name, f"acs-s-{idx}-{g_idx}-{s_idx}")
                
                sql.append(f"      -- Subgroup: {subgroup_name}")
                sql.append(f"      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('{subgroup_name_esc}', '{subgroup_slug}', {s_idx});")
                sql.append(f"      SET {current_subgroup_var} = LAST_INSERT_ID();")
                sql.append(f"      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES ({current_subgroup_var}, 'allcoursestructure_cat', '', {group_var}, 0);")
                sql.append("")
            else:
                # It is a course name
                course_name = cleaned_cell
                course_name_esc = course_name.replace("'", "\\'")
                course_counter += 1
                active_category_var = current_subgroup_var if current_subgroup_var else group_var
                
                sql.append(f"      -- Course: {course_name}")
                sql.append(f"      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('{course_name_esc}', '#', 0, {active_category_var}, {course_counter}, 0, '');")
                
        sql.append("")

# Write output SQL file
with open(output_sql_path, "w", encoding="utf-8") as f:
    f.write("\n".join(sql))
    
print(f"Successfully generated new SQL import file at {output_sql_path}")