-- ============================================================
--  All Course Structure — PATHWAYS FRESH IMPORT
--  Generated dynamically for the [allcoursestructure] plugin
-- ============================================================

SET NAMES utf8mb4;

-- ============================================================
-- PART 1: CREATE TABLE & DELETE ALL OLD TAXONOMY DATA
-- ============================================================
DROP TABLE IF EXISTS `wp_allcoursestructure_courses`;
CREATE TABLE `wp_allcoursestructure_courses` (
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

DELETE FROM `wp_term_taxonomy` WHERE taxonomy = 'allcoursestructure_cat';
DELETE FROM `wp_terms` WHERE slug LIKE 'acs-%';

-- ============================================================
-- PART 2: INSERT PATHWAY TAXONOMIES
-- ============================================================

-- ══════════════ SHEET: AI & Data Science Pathway ══════════════
INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('Instructor Led - Online', 'acs-format-instructor-led-1', 1);
SET @f_0 = LAST_INSERT_ID();
INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_0, 'allcoursestructure_cat', 0, 0);

  -- Program Name: AI & Data Science Pathway
  INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('AI & Data Science Pathway', 'acs-ai-ds-pathway', 1);
  SET @f_0_p = LAST_INSERT_ID();
  INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_0_p, 'allcoursestructure_cat', @f_0, 0);

    -- Group: Level 1 -Data Foundations
    INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('Level 1 -Data Foundations', 'acs-ai-ds-level-1-foundations', 1);
    SET @f_0_p_g_0 = LAST_INSERT_ID();
    INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_0_p_g_0, 'allcoursestructure_cat', @f_0_p, 0);

      -- Subgroup: Data Analysts
      INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('Data Analysts', 'acs-ai-ds-data-analysts', 1);
      SET @f_0_p_g_0_s_0 = LAST_INSERT_ID();
      INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_0_p_g_0_s_0, 'allcoursestructure_cat', @f_0_p_g_0, 0);

      -- Courses for Subgroup: Data Analysts
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('SQL, data cleaning, analysis', '#', 0, @f_0_p_g_0_s_0, 1, 0, 'FOUNDATION');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Business insights', '#', 0, @f_0_p_g_0_s_0, 2, 0, 'INTERMEDIATE');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Entry-level analytics', '#', 0, @f_0_p_g_0_s_0, 3, 0, 'BEGINNER');

      -- Subgroup: Business Intelligence
      INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('Business Intelligence', 'acs-ai-ds-business-intelligence', 2);
      SET @f_0_p_g_0_s_1 = LAST_INSERT_ID();
      INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_0_p_g_0_s_1, 'allcoursestructure_cat', @f_0_p_g_0, 0);

      -- Courses for Subgroup: Business Intelligence
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Dashboards (Power BI, Tableau)', '#', 0, @f_0_p_g_0_s_1, 1, 0, 'FOUNDATION');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Reporting systems', '#', 0, @f_0_p_g_0_s_1, 2, 0, 'INTERMEDIATE');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Decision support', '#', 0, @f_0_p_g_0_s_1, 3, 0, 'BEGINNER');

    -- Group: Level  2- Data Systems
    INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('Level  2- Data Systems', 'acs-ai-ds-level-2-systems', 2);
    SET @f_0_p_g_1 = LAST_INSERT_ID();
    INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_0_p_g_1, 'allcoursestructure_cat', @f_0_p, 0);

      -- Subgroup: Data Engineering
      INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('Data Engineering', 'acs-ai-ds-data-engineering', 1);
      SET @f_0_p_g_1_s_0 = LAST_INSERT_ID();
      INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_0_p_g_1_s_0, 'allcoursestructure_cat', @f_0_p_g_1, 0);

      -- Courses for Subgroup: Data Engineering
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Data pipelines', '#', 0, @f_0_p_g_1_s_0, 1, 0, 'FOUNDATION');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Cloud systems', '#', 0, @f_0_p_g_1_s_0, 2, 0, 'INTERMEDIATE');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Data infrastructure', '#', 0, @f_0_p_g_1_s_0, 3, 0, 'BEGINNER');

    -- Group: Level 3 - Advance Analytics
    INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('Level 3 - Advance Analytics', 'acs-ai-ds-level-3-advance', 3);
    SET @f_0_p_g_2 = LAST_INSERT_ID();
    INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_0_p_g_2, 'allcoursestructure_cat', @f_0_p, 0);

      -- Subgroup: Machine Learning
      INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('Machine Learning', 'acs-ai-ds-machine-learning', 1);
      SET @f_0_p_g_2_s_0 = LAST_INSERT_ID();
      INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_0_p_g_2_s_0, 'allcoursestructure_cat', @f_0_p_g_2, 0);

      -- Courses for Subgroup: Machine Learning
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Predictive models', '#', 0, @f_0_p_g_2_s_0, 1, 0, 'FOUNDATION');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Regression, classification', '#', 0, @f_0_p_g_2_s_0, 2, 0, 'INTERMEDIATE');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Model evaluation', '#', 0, @f_0_p_g_2_s_0, 3, 0, 'BEGINNER');

      -- Subgroup: Microsoft AI/ML Certificate
      INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('Microsoft AI/ML Certificate', 'acs-ai-ds-ms-ai-ml-cert', 2);
      SET @f_0_p_g_2_s_1 = LAST_INSERT_ID();
      INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_0_p_g_2_s_1, 'allcoursestructure_cat', @f_0_p_g_2, 0);

      -- Courses for Subgroup: Microsoft AI/ML Certificate
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI & ML fundamentals', '#', 0, @f_0_p_g_2_s_1, 1, 0, 'FOUNDATION');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Model building', '#', 0, @f_0_p_g_2_s_1, 2, 0, 'INTERMEDIATE');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Cloud AI tools (Azure)', '#', 0, @f_0_p_g_2_s_1, 3, 0, 'BEGINNER');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Real-world AI skills', '#', 0, @f_0_p_g_2_s_1, 4, 0, 'BEGINNER');

-- ══════════════ SHEET: AI Hybrid Series ══════════════
INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('Self-Pace Online', 'acs-format-self-pace-1', 2);
SET @f_1 = LAST_INSERT_ID();
INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_1, 'allcoursestructure_cat', 0, 0);

  -- Program Name: AI Hybrid Series
  INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('AI Hybrid Series', 'acs-ai-hybrid-series', 1);
  SET @f_1_p = LAST_INSERT_ID();
  INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_1_p, 'allcoursestructure_cat', @f_1, 0);

    -- Group: Applied AI Professional Program (6 months)
    INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('Applied AI Professional Program (6 months)', 'acs-hybrid-applied-ai-professional', 1);
    SET @f_1_p_g_0 = LAST_INSERT_ID();
    INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_1_p_g_0, 'allcoursestructure_cat', @f_1_p, 0);

      -- Subgroup: AI Engineering Program
      INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('AI Engineering Program', 'acs-hybrid-engineering-program', 1);
      SET @f_1_p_g_0_s_0 = LAST_INSERT_ID();
      INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_1_p_g_0_s_0, 'allcoursestructure_cat', @f_1_p_g_0, 0);

      -- Courses for Subgroup: AI Engineering Program
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Foundations of AI, LLMs, prompts', '#', 0, @f_1_p_g_0_s_0, 1, 0, 'FOUNDATION');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Business applications', '#', 0, @f_1_p_g_0_s_0, 2, 0, 'INTERMEDIATE');

      -- Subgroup: AI Systems Builder
      INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('AI Systems Builder', 'acs-hybrid-systems-builder', 2);
      SET @f_1_p_g_0_s_1 = LAST_INSERT_ID();
      INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_1_p_g_0_s_1, 'allcoursestructure_cat', @f_1_p_g_0, 0);

      -- Courses for Subgroup: AI Systems Builder
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('RAG systems', '#', 0, @f_1_p_g_0_s_1, 1, 0, 'FOUNDATION');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Agents', '#', 0, @f_1_p_g_0_s_1, 2, 0, 'INTERMEDIATE');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Automation workflows', '#', 0, @f_1_p_g_0_s_1, 3, 0, 'BEGINNER');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI tools (Zapier, Dify, etc.)', '#', 0, @f_1_p_g_0_s_1, 4, 0, 'BEGINNER');

      -- Subgroup: Applied AI Generalist
      INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('Applied AI Generalist', 'acs-hybrid-applied-generalist', 3);
      SET @f_1_p_g_0_s_2 = LAST_INSERT_ID();
      INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_1_p_g_0_s_2, 'allcoursestructure_cat', @f_1_p_g_0, 0);

      -- Courses for Subgroup: Applied AI Generalist
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Multi-agent systems', '#', 0, @f_1_p_g_0_s_2, 1, 0, 'FOUNDATION');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Infrastructure', '#', 0, @f_1_p_g_0_s_2, 2, 0, 'INTERMEDIATE');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Scaling AI', '#', 0, @f_1_p_g_0_s_2, 3, 0, 'BEGINNER');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Production-level workflows', '#', 0, @f_1_p_g_0_s_2, 4, 0, 'BEGINNER');

      -- Subgroup: AI Productivity
      INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('AI Productivity', 'acs-hybrid-productivity', 4);
      SET @f_1_p_g_0_s_3 = LAST_INSERT_ID();
      INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_1_p_g_0_s_3, 'allcoursestructure_cat', @f_1_p_g_0, 0);

      -- Courses for Subgroup: AI Productivity
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI for Daily Work', '#', 0, @f_1_p_g_0_s_3, 1, 0, 'FOUNDATION');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Prompting for Control', '#', 0, @f_1_p_g_0_s_3, 2, 0, 'INTERMEDIATE');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI for Research & Thinking', '#', 0, @f_1_p_g_0_s_3, 3, 0, 'BEGINNER');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Workflow Automation', '#', 0, @f_1_p_g_0_s_3, 4, 0, 'BEGINNER');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI in Business Functions', '#', 0, @f_1_p_g_0_s_3, 5, 0, 'BEGINNER');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Critical Thinking & AI Limits', '#', 0, @f_1_p_g_0_s_3, 6, 0, 'BEGINNER');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Personal AI System', '#', 0, @f_1_p_g_0_s_3, 7, 0, 'BEGINNER');

-- ══════════════ SHEET: AI Bootcamp Series ══════════════
INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('Instructor Led - Online', 'acs-format-instructor-led-2', 3);
SET @f_2 = LAST_INSERT_ID();
INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_2, 'allcoursestructure_cat', 0, 0);

  -- Program Name: AI Bootcamp Series
  INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('AI Bootcamp Series', 'acs-ai-bootcamp-series', 1);
  SET @f_2_p = LAST_INSERT_ID();
  INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_2_p, 'allcoursestructure_cat', @f_2, 0);

    -- Group: AI Engineering for Non - Engineers
    INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('AI Engineering for Non - Engineers', 'acs-bootcamp-non-engineers', 1);
    SET @f_2_p_g_0 = LAST_INSERT_ID();
    INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_2_p_g_0, 'allcoursestructure_cat', @f_2_p, 0);

    -- Courses for Group: AI Engineering for Non - Engineers
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Foundations of AI, LLMs, prompts', '#', 0, @f_2_p_g_0, 1, 0, 'FOUNDATION');
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Business applications', '#', 0, @f_2_p_g_0, 2, 0, 'INTERMEDIATE');

    -- Group: AI Systems Builder
    INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('AI Systems Builder', 'acs-bootcamp-systems-builder', 2);
    SET @f_2_p_g_1 = LAST_INSERT_ID();
    INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_2_p_g_1, 'allcoursestructure_cat', @f_2_p, 0);

    -- Courses for Group: AI Systems Builder
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('RAG systems', '#', 0, @f_2_p_g_1, 1, 0, 'FOUNDATION');
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Agents', '#', 0, @f_2_p_g_1, 2, 0, 'INTERMEDIATE');
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Automation workflows', '#', 0, @f_2_p_g_1, 3, 0, 'BEGINNER');
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI tools (Zapier, Dify, etc.)', '#', 0, @f_2_p_g_1, 4, 0, 'BEGINNER');

    -- Group: Applied Generative AI
    INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('Applied Generative AI', 'acs-bootcamp-applied-gen-ai', 3);
    SET @f_2_p_g_2 = LAST_INSERT_ID();
    INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_2_p_g_2, 'allcoursestructure_cat', @f_2_p, 0);

    -- Courses for Group: Applied Generative AI
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Multi-agent systems', '#', 0, @f_2_p_g_2, 1, 0, 'FOUNDATION');
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Infrastructure', '#', 0, @f_2_p_g_2, 2, 0, 'INTERMEDIATE');
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Scaling AI', '#', 0, @f_2_p_g_2, 3, 0, 'BEGINNER');
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Production-level workflows', '#', 0, @f_2_p_g_2, 4, 0, 'BEGINNER');

    -- Group: AI Productivity
    INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('AI Productivity', 'acs-bootcamp-productivity', 4);
    SET @f_2_p_g_3 = LAST_INSERT_ID();
    INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_2_p_g_3, 'allcoursestructure_cat', @f_2_p, 0);

    -- Courses for Group: AI Productivity
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI for Daily Work', '#', 0, @f_2_p_g_3, 1, 0, 'FOUNDATION');
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Prompting for Control', '#', 0, @f_2_p_g_3, 2, 0, 'INTERMEDIATE');
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI for Research & Thinking', '#', 0, @f_2_p_g_3, 3, 0, 'BEGINNER');
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Workflow Automation', '#', 0, @f_2_p_g_3, 4, 0, 'BEGINNER');
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI in Business Functions', '#', 0, @f_2_p_g_3, 5, 0, 'BEGINNER');
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Critical Thinking & AI Limits', '#', 0, @f_2_p_g_3, 6, 0, 'BEGINNER');
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Personal AI System', '#', 0, @f_2_p_g_3, 7, 0, 'BEGINNER');

-- ══════════════ SHEET: AI Skill Pathway ══════════════
INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('Self-Pace Online', 'acs-format-self-pace-2', 4);
SET @f_3 = LAST_INSERT_ID();
INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_3, 'allcoursestructure_cat', 0, 0);

  -- Program Name: AI Skill Pathway
  INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('AI Skill Pathway', 'acs-ai-skill-pathway', 1);
  SET @f_3_p = LAST_INSERT_ID();
  INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_3_p, 'allcoursestructure_cat', @f_3, 0);

    -- Group: Stage 1: Foundations AI
    INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('Stage 1: Foundations AI', 'acs-skill-stage-1-foundations', 1);
    SET @f_3_p_g_0 = LAST_INSERT_ID();
    INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_3_p_g_0, 'allcoursestructure_cat', @f_3_p, 0);

    -- Courses for Group: Stage 1: Foundations AI
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('LLMs Foundation', '#', 0, @f_3_p_g_0, 1, 0, 'FOUNDATION');
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Agentic AI Foundations', '#', 0, @f_3_p_g_0, 2, 0, 'INTERMEDIATE');
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('RAG Foundation', '#', 0, @f_3_p_g_0, 3, 0, 'BEGINNER');
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('NLP Foundations', '#', 0, @f_3_p_g_0, 4, 0, 'BEGINNER');
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Prompt Engineering Foundations', '#', 0, @f_3_p_g_0, 5, 0, 'BEGINNER');

    -- Group: Stage 2: Core AI Skills
    INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('Stage 2: Core AI Skills', 'acs-skill-stage-2-core', 2);
    SET @f_3_p_g_1 = LAST_INSERT_ID();
    INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_3_p_g_1, 'allcoursestructure_cat', @f_3_p, 0);

    -- Courses for Group: Stage 2: Core AI Skills
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Agentic AI - Intermediate', '#', 0, @f_3_p_g_1, 1, 0, 'FOUNDATION');
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('RAG Intermediate', '#', 0, @f_3_p_g_1, 2, 0, 'INTERMEDIATE');
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('NLP Intermediate', '#', 0, @f_3_p_g_1, 3, 0, 'BEGINNER');
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Prompt Engineering - Intermediate', '#', 0, @f_3_p_g_1, 4, 0, 'BEGINNER');

    -- Group: Advance AI
    INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('Advance AI', 'acs-skill-advance-ai', 3);
    SET @f_3_p_g_2 = LAST_INSERT_ID();
    INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_3_p_g_2, 'allcoursestructure_cat', @f_3_p, 0);

    -- Courses for Group: Advance AI
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Agentic AI - Advance', '#', 0, @f_3_p_g_2, 1, 0, 'FOUNDATION');
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('RAG Advance', '#', 0, @f_3_p_g_2, 2, 0, 'INTERMEDIATE');
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('NLP Advance (with codes)', '#', 0, @f_3_p_g_2, 3, 0, 'BEGINNER');
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Prompt Engineering - Advancce', '#', 0, @f_3_p_g_2, 4, 0, 'BEGINNER');

    -- Group: AI Systems and Infrastructure
    INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('AI Systems and Infrastructure', 'acs-skill-systems-infra', 4);
    SET @f_3_p_g_3 = LAST_INSERT_ID();
    INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_3_p_g_3, 'allcoursestructure_cat', @f_3_p, 0);

    -- Courses for Group: AI Systems and Infrastructure
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Data Engineering', '#', 0, @f_3_p_g_3, 1, 0, 'FOUNDATION');
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Databricks + AWS', '#', 0, @f_3_p_g_3, 2, 0, 'INTERMEDIATE');
    INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('DevOps', '#', 0, @f_3_p_g_3, 3, 0, 'BEGINNER');

-- ══════════════ SHEET: AI Professional Cert ══════════════
INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('Instructor Led - Online', 'acs-format-instructor-led-3', 5);
SET @f_4 = LAST_INSERT_ID();
INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_4, 'allcoursestructure_cat', 0, 0);

  -- Program Name: AI Professional Cert
  INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('AI Professional Cert', 'acs-ai-prof-cert', 1);
  SET @f_4_p = LAST_INSERT_ID();
  INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_4_p, 'allcoursestructure_cat', @f_4, 0);

    -- Group: AI Professional Certificate Programs (3 months)
    INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('AI Professional Certificate Programs (3 months)', 'acs-cert-programs-3-months', 1);
    SET @f_4_p_g_0 = LAST_INSERT_ID();
    INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_4_p_g_0, 'allcoursestructure_cat', @f_4_p, 0);

      -- Subgroup: AI Engineering Program
      INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('AI Engineering Program', 'acs-cert-engineering-program', 1);
      SET @f_4_p_g_0_s_0 = LAST_INSERT_ID();
      INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_4_p_g_0_s_0, 'allcoursestructure_cat', @f_4_p_g_0, 0);

      -- Courses for Subgroup: AI Engineering Program
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Foundations of AI, LLMs, prompts', '#', 0, @f_4_p_g_0_s_0, 1, 0, 'FOUNDATION');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Business applications', '#', 0, @f_4_p_g_0_s_0, 2, 0, 'INTERMEDIATE');

      -- Subgroup: AI Systems Builder
      INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('AI Systems Builder', 'acs-cert-systems-builder', 2);
      SET @f_4_p_g_0_s_1 = LAST_INSERT_ID();
      INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_4_p_g_0_s_1, 'allcoursestructure_cat', @f_4_p_g_0, 0);

      -- Courses for Subgroup: AI Systems Builder
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('RAG systems', '#', 0, @f_4_p_g_0_s_1, 1, 0, 'FOUNDATION');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Agents', '#', 0, @f_4_p_g_0_s_1, 2, 0, 'INTERMEDIATE');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Automation workflows', '#', 0, @f_4_p_g_0_s_1, 3, 0, 'BEGINNER');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI tools (Zapier, Dify, etc.)', '#', 0, @f_4_p_g_0_s_1, 4, 0, 'BEGINNER');

      -- Subgroup: Applied AI Generalist
      INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('Applied AI Generalist', 'acs-cert-applied-generalist', 3);
      SET @f_4_p_g_0_s_2 = LAST_INSERT_ID();
      INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_4_p_g_0_s_2, 'allcoursestructure_cat', @f_4_p_g_0, 0);

      -- Courses for Subgroup: Applied AI Generalist
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Multi-agent systems', '#', 0, @f_4_p_g_0_s_2, 1, 0, 'FOUNDATION');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Infrastructure', '#', 0, @f_4_p_g_0_s_2, 2, 0, 'INTERMEDIATE');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Scaling AI', '#', 0, @f_4_p_g_0_s_2, 3, 0, 'BEGINNER');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Production-level workflows', '#', 0, @f_4_p_g_0_s_2, 4, 0, 'BEGINNER');

      -- Subgroup: AI Productivity
      INSERT INTO `wp_terms` (`name`, `slug`, `term_group`) VALUES ('AI Productivity', 'acs-cert-productivity', 4);
      SET @f_4_p_g_0_s_3 = LAST_INSERT_ID();
      INSERT INTO `wp_term_taxonomy` (`term_id`, `taxonomy`, `parent`, `count`) VALUES (@f_4_p_g_0_s_3, 'allcoursestructure_cat', @f_4_p_g_0, 0);

      -- Courses for Subgroup: AI Productivity
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI for Daily Work', '#', 0, @f_4_p_g_0_s_3, 1, 0, 'FOUNDATION');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Prompting for Control', '#', 0, @f_4_p_g_0_s_3, 2, 0, 'INTERMEDIATE');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI for Research & Thinking', '#', 0, @f_4_p_g_0_s_3, 3, 0, 'BEGINNER');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Workflow Automation', '#', 0, @f_4_p_g_0_s_3, 4, 0, 'BEGINNER');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI in Business Functions', '#', 0, @f_4_p_g_0_s_3, 5, 0, 'BEGINNER');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Critical Thinking & AI Limits', '#', 0, @f_4_p_g_0_s_3, 6, 0, 'BEGINNER');
      INSERT INTO `wp_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Personal AI System', '#', 0, @f_4_p_g_0_s_3, 7, 0, 'BEGINNER');



-- ============================================================
-- VERIFY — confirm everything inserted correctly
-- ============================================================
SELECT
    c.id,
    c.course_name,
    c.course_badge,
    t.name  AS category,
    t2.name AS parent_category,
    c.sort_order
FROM wp_allcoursestructure_courses c
JOIN wp_terms t  ON c.category_id = t.term_id
JOIN wp_term_taxonomy tt ON t.term_id = tt.term_id
LEFT JOIN wp_terms t2 ON tt.parent = t2.term_id
ORDER BY t2.term_group ASC, t.term_group ASC, c.sort_order ASC;