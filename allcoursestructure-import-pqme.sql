-- ============================================================
--  All Course Structure — PATHWAYS FRESH IMPORT
--  Generated dynamically from HTML sheet exports
-- ============================================================

SET NAMES utf8mb4;

-- ============================================================
-- PART 1: CREATE TABLE & DELETE ALL OLD TAXONOMY DATA
-- ============================================================
DROP TABLE IF EXISTS `pQme_allcoursestructure_courses`;
CREATE TABLE `pQme_allcoursestructure_courses` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `course_name` VARCHAR(255) NOT NULL,
  `course_url` TEXT NOT NULL,
  `learndash_course_id` INT UNSIGNED NOT NULL DEFAULT 0,
  `category_id` INT UNSIGNED NOT NULL DEFAULT 0,
  `sort_order` INT UNSIGNED NOT NULL DEFAULT 0,
  `is_hidden` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `course_badge` VARCHAR(50) NOT NULL DEFAULT '',
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DELETE FROM `pQme_term_taxonomy` WHERE taxonomy = 'allcoursestructure_cat';
DELETE FROM `pQme_terms` WHERE slug LIKE 'acs-%';

-- ============================================================
-- PART 2: INSERT PATHWAY TAXONOMIES
-- ============================================================

-- Format: Instructor Led - Online
INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Instructor Led - Online', 'acs-format-instructor-led', 1);
SET @f_instructor_led = LAST_INSERT_ID();
INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_instructor_led, 'allcoursestructure_cat', '', 0, 0);

-- Format: Self-Pace Online
INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Self-Pace Online', 'acs-format-self-pace', 2);
SET @f_self_pace = LAST_INSERT_ID();
INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_self_pace, 'allcoursestructure_cat', '', 0, 0);
