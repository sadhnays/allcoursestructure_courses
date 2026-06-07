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

-- ══════════════ SHEET: AI & Data Science Pathway ══════════════
  -- Program Name: AI & Data Science Pathway
  INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('AI & Data Science Pathway', 'acs-ai-ds-pathway', 1);
  SET @f_0_p = LAST_INSERT_ID();
  INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_0_p, 'allcoursestructure_cat', '', @f_instructor_led, 0);

    -- Group: Instructor Led - Online
    INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Instructor Led - Online', 'acs-g-0-1-instructor-led-online', 1);
    SET @f_0_p_g_1 = LAST_INSERT_ID();
    INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_0_p_g_1, 'allcoursestructure_cat', '', @f_0_p, 0);

      -- Subgroup: Level  2- Data Systems
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Level  2- Data Systems', 'acs-s-0-1-1-level-2-data-systems', 1);
      SET @f_0_p_g_1_s_1 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_0_p_g_1_s_1, 'allcoursestructure_cat', '', @f_0_p_g_1, 0);

      -- Subgroup: Data Engineering
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Data Engineering', 'acs-s-0-1-2-data-engineering', 2);
      SET @f_0_p_g_1_s_2 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_0_p_g_1_s_2, 'allcoursestructure_cat', '', @f_0_p_g_1, 0);

      -- Course: Data Pipelines and ETL Workflows
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Data Pipelines and ETL Workflows', '#', 0, @f_0_p_g_1_s_2, 1, 0, '');
      -- Course: Cloud Data Platforms and Storage
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Cloud Data Platforms and Storage', '#', 0, @f_0_p_g_1_s_2, 2, 0, '');
      -- Course: Data Infrastructure and Architecture
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Data Infrastructure and Architecture', '#', 0, @f_0_p_g_1_s_2, 3, 0, '');
      -- Course: Data Integration and Automation
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Data Integration and Automation', '#', 0, @f_0_p_g_1_s_2, 4, 0, '');
      -- Course: Modern Data Engineering Practices
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Modern Data Engineering Practices', '#', 0, @f_0_p_g_1_s_2, 5, 0, '');

-- ══════════════ SHEET: AI Bootcamp Series ══════════════
  -- Program Name: AI Bootcamp Series
  INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('AI Bootcamp Series', 'acs-ai-bootcamp-series', 1);
  SET @f_2_p = LAST_INSERT_ID();
  INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_2_p, 'allcoursestructure_cat', '', @f_instructor_led, 0);

    -- Group: Instructor Led - Online
    INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Instructor Led - Online', 'acs-g-2-1-instructor-led-online', 1);
    SET @f_2_p_g_1 = LAST_INSERT_ID();
    INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_2_p_g_1, 'allcoursestructure_cat', '', @f_2_p, 0);

      -- Subgroup: AI Engineering for Non - Engineers
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('AI Engineering for Non - Engineers', 'acs-s-2-1-1-ai-engineering-for-non-engineers', 1);
      SET @f_2_p_g_1_s_1 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_2_p_g_1_s_1, 'allcoursestructure_cat', '', @f_2_p_g_1, 0);

      -- Course: Foundations of AI, LLMs, and Prompting
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Foundations of AI, LLMs, and Prompting', '#', 0, @f_2_p_g_1_s_1, 1, 0, '');
      -- Course: AI Assistants and  Agents
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI Assistants and  Agents', '#', 0, @f_2_p_g_1_s_1, 2, 0, '');
      -- Course: AI Automation and Business Workflows
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI Automation and Business Workflows', '#', 0, @f_2_p_g_1_s_1, 3, 0, '');
      -- Course: Voice, Video, and Multimodal AI Applications
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Voice, Video, and Multimodal AI Applications', '#', 0, @f_2_p_g_1_s_1, 4, 0, '');
      -- Course: Vibe coding
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Vibe coding', '#', 0, @f_2_p_g_1_s_1, 5, 0, '');
      -- Course: Note, these are intensive 3 day bootcamps.
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Note, these are intensive 3 day bootcamps.', '#', 0, @f_2_p_g_1_s_1, 6, 0, '');

    -- Group: Instructor Led - Online
    INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Instructor Led - Online', 'acs-g-2-2-instructor-led-online', 2);
    SET @f_2_p_g_2 = LAST_INSERT_ID();
    INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_2_p_g_2, 'allcoursestructure_cat', '', @f_2_p, 0);

      -- Subgroup: AI Systems Builder
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('AI Systems Builder', 'acs-s-2-2-1-ai-systems-builder', 1);
      SET @f_2_p_g_2_s_1 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_2_p_g_2_s_1, 'allcoursestructure_cat', '', @f_2_p_g_2, 0);

      -- Course: RAG Systems and Knowledge Assistants
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('RAG Systems and Knowledge Assistants', '#', 0, @f_2_p_g_2_s_1, 1, 0, '');
      -- Course: AI Agents and Agentic Workflows
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI Agents and Agentic Workflows', '#', 0, @f_2_p_g_2_s_1, 2, 0, '');
      -- Course: Business Process Automation
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Business Process Automation', '#', 0, @f_2_p_g_2_s_1, 3, 0, '');
      -- Course: No-Code AI Tools and Platforms
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('No-Code AI Tools and Platforms', '#', 0, @f_2_p_g_2_s_1, 4, 0, '');
      -- Course: AI Workflow Design and Deployment
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI Workflow Design and Deployment', '#', 0, @f_2_p_g_2_s_1, 5, 0, '');

    -- Group: Instructor Led - Online
    INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Instructor Led - Online', 'acs-g-2-3-instructor-led-online', 3);
    SET @f_2_p_g_3 = LAST_INSERT_ID();
    INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_2_p_g_3, 'allcoursestructure_cat', '', @f_2_p, 0);

      -- Subgroup: Applied Generative AI
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Applied Generative AI', 'acs-s-2-3-1-applied-generative-ai', 1);
      SET @f_2_p_g_3_s_1 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_2_p_g_3_s_1, 'allcoursestructure_cat', '', @f_2_p_g_3, 0);

      -- Course: Multi-Agent AI Systems
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Multi-Agent AI Systems', '#', 0, @f_2_p_g_3_s_1, 1, 0, '');
      -- Course: AI Infrastructure and Deployment
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI Infrastructure and Deployment', '#', 0, @f_2_p_g_3_s_1, 2, 0, '');
      -- Course: Scaling AI Solutions
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Scaling AI Solutions', '#', 0, @f_2_p_g_3_s_1, 3, 0, '');
      -- Course: Production AI Workflows
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Production AI Workflows', '#', 0, @f_2_p_g_3_s_1, 4, 0, '');
      -- Course: Monitoring, Security, and Governance of AI Systems
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Monitoring, Security, and Governance of AI Systems', '#', 0, @f_2_p_g_3_s_1, 5, 0, '');

    -- Group: Instructor Led - Online
    INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Instructor Led - Online', 'acs-g-2-4-instructor-led-online', 4);
    SET @f_2_p_g_4 = LAST_INSERT_ID();
    INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_2_p_g_4, 'allcoursestructure_cat', '', @f_2_p, 0);

      -- Subgroup: AI Productivity
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('AI Productivity', 'acs-s-2-4-1-ai-productivity', 1);
      SET @f_2_p_g_4_s_1 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_2_p_g_4_s_1, 'allcoursestructure_cat', '', @f_2_p_g_4, 0);

      -- Course: AI for Daily Work
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI for Daily Work', '#', 0, @f_2_p_g_4_s_1, 1, 0, '');
      -- Course: Prompting for Control
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Prompting for Control', '#', 0, @f_2_p_g_4_s_1, 2, 0, '');
      -- Course: AI for Research & Thinking
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI for Research & Thinking', '#', 0, @f_2_p_g_4_s_1, 3, 0, '');
      -- Course: Workflow Automation
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Workflow Automation', '#', 0, @f_2_p_g_4_s_1, 4, 0, '');
      -- Course: AI in Business Functions
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI in Business Functions', '#', 0, @f_2_p_g_4_s_1, 5, 0, '');
      -- Course: Critical Thinking & AI Limits
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Critical Thinking & AI Limits', '#', 0, @f_2_p_g_4_s_1, 6, 0, '');
      -- Course: Personal AI System
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Personal AI System', '#', 0, @f_2_p_g_4_s_1, 7, 0, '');

-- ══════════════ SHEET: AI Professional Cert ══════════════
  -- Program Name: AI Professional Cert
  INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('AI Professional Cert', 'acs-ai-prof-cert', 1);
  SET @f_4_p = LAST_INSERT_ID();
  INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_4_p, 'allcoursestructure_cat', '', @f_instructor_led, 0);

    -- Group: Instructor Led - Online
    INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Instructor Led - Online', 'acs-g-4-1-instructor-led-online', 1);
    SET @f_4_p_g_1 = LAST_INSERT_ID();
    INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_4_p_g_1, 'allcoursestructure_cat', '', @f_4_p, 0);

      -- Subgroup: AI Professional Certificate Programs (3 months)
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('AI Professional Certificate Programs (3 months)', 'acs-s-4-1-1-ai-professional-certificate-programs-3-months', 1);
      SET @f_4_p_g_1_s_1 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_4_p_g_1_s_1, 'allcoursestructure_cat', '', @f_4_p_g_1, 0);

      -- Subgroup: AI Engineering Program
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('AI Engineering Program', 'acs-s-4-1-2-ai-engineering-program', 2);
      SET @f_4_p_g_1_s_2 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_4_p_g_1_s_2, 'allcoursestructure_cat', '', @f_4_p_g_1, 0);

      -- Course: Foundations of AI, LLMs, and Prompting
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Foundations of AI, LLMs, and Prompting', '#', 0, @f_4_p_g_1_s_2, 1, 0, '');
      -- Course: AI Assistants and  Agents
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI Assistants and  Agents', '#', 0, @f_4_p_g_1_s_2, 2, 0, '');
      -- Course: AI Automation and Business Workflows
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI Automation and Business Workflows', '#', 0, @f_4_p_g_1_s_2, 3, 0, '');
      -- Course: Voice, Video, and Multimodal AI Applications
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Voice, Video, and Multimodal AI Applications', '#', 0, @f_4_p_g_1_s_2, 4, 0, '');
      -- Course: Vibe coding
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Vibe coding', '#', 0, @f_4_p_g_1_s_2, 5, 0, '');

    -- Group: Instructor Led - Online
    INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Instructor Led - Online', 'acs-g-4-2-instructor-led-online', 2);
    SET @f_4_p_g_2 = LAST_INSERT_ID();
    INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_4_p_g_2, 'allcoursestructure_cat', '', @f_4_p, 0);

      -- Subgroup: AI Professional Certificate Programs (3 months)
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('AI Professional Certificate Programs (3 months)', 'acs-s-4-2-1-ai-professional-certificate-programs-3-months', 1);
      SET @f_4_p_g_2_s_1 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_4_p_g_2_s_1, 'allcoursestructure_cat', '', @f_4_p_g_2, 0);

      -- Subgroup: AI Systems Builder
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('AI Systems Builder', 'acs-s-4-2-2-ai-systems-builder', 2);
      SET @f_4_p_g_2_s_2 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_4_p_g_2_s_2, 'allcoursestructure_cat', '', @f_4_p_g_2, 0);

      -- Course: RAG Systems and Knowledge Assistants
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('RAG Systems and Knowledge Assistants', '#', 0, @f_4_p_g_2_s_2, 1, 0, '');
      -- Course: AI Agents and Agentic Workflows
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI Agents and Agentic Workflows', '#', 0, @f_4_p_g_2_s_2, 2, 0, '');
      -- Course: Business Process Automation
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Business Process Automation', '#', 0, @f_4_p_g_2_s_2, 3, 0, '');
      -- Course: No-Code AI Tools and Platforms
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('No-Code AI Tools and Platforms', '#', 0, @f_4_p_g_2_s_2, 4, 0, '');
      -- Course: AI Workflow Design and Deployment
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI Workflow Design and Deployment', '#', 0, @f_4_p_g_2_s_2, 5, 0, '');

    -- Group: Instructor Led - Online
    INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Instructor Led - Online', 'acs-g-4-3-instructor-led-online', 3);
    SET @f_4_p_g_3 = LAST_INSERT_ID();
    INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_4_p_g_3, 'allcoursestructure_cat', '', @f_4_p, 0);

      -- Subgroup: AI Professional Certificate Programs (3 months)
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('AI Professional Certificate Programs (3 months)', 'acs-s-4-3-1-ai-professional-certificate-programs-3-months', 1);
      SET @f_4_p_g_3_s_1 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_4_p_g_3_s_1, 'allcoursestructure_cat', '', @f_4_p_g_3, 0);

      -- Subgroup: Applied AI Generalist
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Applied AI Generalist', 'acs-s-4-3-2-applied-ai-generalist', 2);
      SET @f_4_p_g_3_s_2 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_4_p_g_3_s_2, 'allcoursestructure_cat', '', @f_4_p_g_3, 0);

      -- Course: Multi-Agent AI Systems
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Multi-Agent AI Systems', '#', 0, @f_4_p_g_3_s_2, 1, 0, '');
      -- Course: AI Infrastructure and Deployment
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI Infrastructure and Deployment', '#', 0, @f_4_p_g_3_s_2, 2, 0, '');
      -- Course: Scaling AI Solutions
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Scaling AI Solutions', '#', 0, @f_4_p_g_3_s_2, 3, 0, '');
      -- Course: Production AI Workflows
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Production AI Workflows', '#', 0, @f_4_p_g_3_s_2, 4, 0, '');
      -- Course: Monitoring, Security, and Governance of AI Systems
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Monitoring, Security, and Governance of AI Systems', '#', 0, @f_4_p_g_3_s_2, 5, 0, '');

    -- Group: Instructor Led - Online
    INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Instructor Led - Online', 'acs-g-4-4-instructor-led-online', 4);
    SET @f_4_p_g_4 = LAST_INSERT_ID();
    INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_4_p_g_4, 'allcoursestructure_cat', '', @f_4_p, 0);

      -- Subgroup: AI Professional Certificate Programs (3 months)
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('AI Professional Certificate Programs (3 months)', 'acs-s-4-4-1-ai-professional-certificate-programs-3-months', 1);
      SET @f_4_p_g_4_s_1 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_4_p_g_4_s_1, 'allcoursestructure_cat', '', @f_4_p_g_4, 0);

      -- Subgroup: AI Productivity
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('AI Productivity', 'acs-s-4-4-2-ai-productivity', 2);
      SET @f_4_p_g_4_s_2 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_4_p_g_4_s_2, 'allcoursestructure_cat', '', @f_4_p_g_4, 0);

      -- Course: AI for Daily Work
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI for Daily Work', '#', 0, @f_4_p_g_4_s_2, 1, 0, '');
      -- Course: Prompting for Control
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Prompting for Control', '#', 0, @f_4_p_g_4_s_2, 2, 0, '');
      -- Course: AI for Research & Thinking
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI for Research & Thinking', '#', 0, @f_4_p_g_4_s_2, 3, 0, '');
      -- Course: Workflow Automation
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Workflow Automation', '#', 0, @f_4_p_g_4_s_2, 4, 0, '');
      -- Course: AI in Business Functions
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI in Business Functions', '#', 0, @f_4_p_g_4_s_2, 5, 0, '');
      -- Course: Critical Thinking & AI Limits
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Critical Thinking & AI Limits', '#', 0, @f_4_p_g_4_s_2, 6, 0, '');
      -- Course: Personal AI System
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Personal AI System', '#', 0, @f_4_p_g_4_s_2, 7, 0, '');

    -- Group: Instructor Led - Online
    INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Instructor Led - Online', 'acs-g-4-5-instructor-led-online', 5);
    SET @f_4_p_g_5 = LAST_INSERT_ID();
    INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_4_p_g_5, 'allcoursestructure_cat', '', @f_4_p, 0);


-- ══════════════ SHEET: Foundation Courses ══════════════
  -- Program Name: Foundation Courses
  INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Foundation Courses', 'acs-foundation-courses', 1);
  SET @f_5_p = LAST_INSERT_ID();
  INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_5_p, 'allcoursestructure_cat', '', @f_self_pace, 0);

    -- Group: Self-Pace Online
    INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Self-Pace Online', 'acs-g-5-1-self-pace-online', 1);
    SET @f_5_p_g_1 = LAST_INSERT_ID();
    INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_5_p_g_1, 'allcoursestructure_cat', '', @f_5_p, 0);

      -- Subgroup: Foundation Courses
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Foundation Courses', 'acs-s-5-1-1-foundation-courses', 1);
      SET @f_5_p_g_1_s_1 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_5_p_g_1_s_1, 'allcoursestructure_cat', '', @f_5_p_g_1, 0);

      -- Course: Python
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Python', '#', 0, @f_5_p_g_1_s_1, 1, 0, '');
      -- Course: SQL
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('SQL', '#', 0, @f_5_p_g_1_s_1, 2, 0, '');
      -- Course: Tableau
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Tableau', '#', 0, @f_5_p_g_1_s_1, 3, 0, '');
      -- Course: Power BI
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Power BI', '#', 0, @f_5_p_g_1_s_1, 4, 0, '');

    -- Group: Self-Pace Online
    INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Self-Pace Online', 'acs-g-5-2-self-pace-online', 2);
    SET @f_5_p_g_2 = LAST_INSERT_ID();
    INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_5_p_g_2, 'allcoursestructure_cat', '', @f_5_p, 0);


    -- Group: Self-Pace Online
    INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Self-Pace Online', 'acs-g-5-3-self-pace-online', 3);
    SET @f_5_p_g_3 = LAST_INSERT_ID();
    INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_5_p_g_3, 'allcoursestructure_cat', '', @f_5_p, 0);


    -- Group: Self-Pace Online
    INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Self-Pace Online', 'acs-g-5-4-self-pace-online', 4);
    SET @f_5_p_g_4 = LAST_INSERT_ID();
    INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_5_p_g_4, 'allcoursestructure_cat', '', @f_5_p, 0);


    -- Group: Self-Pace Online
    INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Self-Pace Online', 'acs-g-5-5-self-pace-online', 5);
    SET @f_5_p_g_5 = LAST_INSERT_ID();
    INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_5_p_g_5, 'allcoursestructure_cat', '', @f_5_p, 0);


    -- Group: Self-Pace Online
    INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Self-Pace Online', 'acs-g-5-6-self-pace-online', 6);
    SET @f_5_p_g_6 = LAST_INSERT_ID();
    INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_5_p_g_6, 'allcoursestructure_cat', '', @f_5_p, 0);


-- ══════════════ SHEET: AI Skill Pathway ══════════════
  -- Program Name: AI Skill Pathway
  INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('AI Skill Pathway', 'acs-ai-skill-pathway', 1);
  SET @f_3_p = LAST_INSERT_ID();
  INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p, 'allcoursestructure_cat', '', @f_self_pace, 0);

    -- Group: Self-Pace Online
    INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Self-Pace Online', 'acs-g-3-1-self-pace-online', 1);
    SET @f_3_p_g_1 = LAST_INSERT_ID();
    INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_1, 'allcoursestructure_cat', '', @f_3_p, 0);

      -- Subgroup: Stage 1: Foundations AI
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Stage 1: Foundations AI', 'acs-s-3-1-1-stage-1-foundations-ai', 1);
      SET @f_3_p_g_1_s_1 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_1_s_1, 'allcoursestructure_cat', '', @f_3_p_g_1, 0);

      -- Subgroup: LLMs - Foundation
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('LLMs - Foundation', 'acs-s-3-1-2-llms-foundation', 2);
      SET @f_3_p_g_1_s_2 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_1_s_2, 'allcoursestructure_cat', '', @f_3_p_g_1, 0);

      -- Course: Introduction to LLMs
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Introduction to LLMs', '#', 0, @f_3_p_g_1_s_2, 1, 0, '');
      -- Course: How LLMs Work
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('How LLMs Work', '#', 0, @f_3_p_g_1_s_2, 2, 0, '');
      -- Course: Prompt Basics
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Prompt Basics', '#', 0, @f_3_p_g_1_s_2, 3, 0, '');
      -- Course: Use Cases of LLMs
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Use Cases of LLMs', '#', 0, @f_3_p_g_1_s_2, 4, 0, '');
      -- Course: Limitations and Risks
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Limitations and Risks', '#', 0, @f_3_p_g_1_s_2, 5, 0, '');
      -- Subgroup: Agentic AI - Foundations
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Agentic AI - Foundations', 'acs-s-3-1-3-agentic-ai-foundations', 3);
      SET @f_3_p_g_1_s_3 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_1_s_3, 'allcoursestructure_cat', '', @f_3_p_g_1, 0);

      -- Course: Introduction to Agentic AI
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Introduction to Agentic AI', '#', 0, @f_3_p_g_1_s_3, 6, 0, '');
      -- Course: AI Agents and Workflows
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI Agents and Workflows', '#', 0, @f_3_p_g_1_s_3, 7, 0, '');
      -- Course: Task Automation with Agents
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Task Automation with Agents', '#', 0, @f_3_p_g_1_s_3, 8, 0, '');
      -- Course: Multi-Step Reasoning
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Multi-Step Reasoning', '#', 0, @f_3_p_g_1_s_3, 9, 0, '');
      -- Course: Building Simple Agents
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Building Simple Agents', '#', 0, @f_3_p_g_1_s_3, 10, 0, '');
      -- Subgroup: RAG - Foundation
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('RAG - Foundation', 'acs-s-3-1-4-rag-foundation', 4);
      SET @f_3_p_g_1_s_4 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_1_s_4, 'allcoursestructure_cat', '', @f_3_p_g_1, 0);

      -- Course: Introduction to RAG
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Introduction to RAG', '#', 0, @f_3_p_g_1_s_4, 11, 0, '');
      -- Course: Retrieval and Context
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Retrieval and Context', '#', 0, @f_3_p_g_1_s_4, 12, 0, '');
      -- Course: Working with Vector Databases
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Working with Vector Databases', '#', 0, @f_3_p_g_1_s_4, 13, 0, '');
      -- Course: Prompting with Context
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Prompting with Context', '#', 0, @f_3_p_g_1_s_4, 14, 0, '');
      -- Course: Building Simple RAG Systems
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Building Simple RAG Systems', '#', 0, @f_3_p_g_1_s_4, 15, 0, '');
      -- Subgroup: NLP - Foundations
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('NLP - Foundations', 'acs-s-3-1-5-nlp-foundations', 5);
      SET @f_3_p_g_1_s_5 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_1_s_5, 'allcoursestructure_cat', '', @f_3_p_g_1, 0);

      -- Course: Introduction to NLP
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Introduction to NLP', '#', 0, @f_3_p_g_1_s_5, 16, 0, '');
      -- Course: Text Processing Basics
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Text Processing Basics', '#', 0, @f_3_p_g_1_s_5, 17, 0, '');
      -- Course: Language Models
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Language Models', '#', 0, @f_3_p_g_1_s_5, 18, 0, '');
      -- Course: Text Classification
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Text Classification', '#', 0, @f_3_p_g_1_s_5, 19, 0, '');
      -- Course: NLP Applications
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('NLP Applications', '#', 0, @f_3_p_g_1_s_5, 20, 0, '');
      -- Subgroup: Prompt Engineering - Foundations
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Prompt Engineering - Foundations', 'acs-s-3-1-6-prompt-engineering-foundations', 6);
      SET @f_3_p_g_1_s_6 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_1_s_6, 'allcoursestructure_cat', '', @f_3_p_g_1, 0);

      -- Course: Master Prompt Writing
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Master Prompt Writing', '#', 0, @f_3_p_g_1_s_6, 21, 0, '');
      -- Course: Guide AI Responses
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Guide AI Responses', '#', 0, @f_3_p_g_1_s_6, 22, 0, '');
      -- Course: Structure Effective Prompts
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Structure Effective Prompts', '#', 0, @f_3_p_g_1_s_6, 23, 0, '');
      -- Course: Improve AI Accuracy
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Improve AI Accuracy', '#', 0, @f_3_p_g_1_s_6, 24, 0, '');
      -- Course: Real-World Prompt Use
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Real-World Prompt Use', '#', 0, @f_3_p_g_1_s_6, 25, 0, '');
      -- Subgroup: DevOps - Foundations
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('DevOps - Foundations', 'acs-s-3-1-7-devops-foundations', 7);
      SET @f_3_p_g_1_s_7 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_1_s_7, 'allcoursestructure_cat', '', @f_3_p_g_1, 0);

      -- Course: Introduction to DevOps
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Introduction to DevOps', '#', 0, @f_3_p_g_1_s_7, 26, 0, '');
      -- Course: Version Control (Git)
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Version Control (Git)', '#', 0, @f_3_p_g_1_s_7, 27, 0, '');
      -- Course: Basic CI/CD Concepts
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Basic CI/CD Concepts', '#', 0, @f_3_p_g_1_s_7, 28, 0, '');
      -- Course: Cloud Fundamentals
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Cloud Fundamentals', '#', 0, @f_3_p_g_1_s_7, 29, 0, '');
      -- Course: Deployment Basics
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Deployment Basics', '#', 0, @f_3_p_g_1_s_7, 30, 0, '');
      -- Subgroup: Data Engineering - Foundation
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Data Engineering - Foundation', 'acs-s-3-1-8-data-engineering-foundation', 8);
      SET @f_3_p_g_1_s_8 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_1_s_8, 'allcoursestructure_cat', '', @f_3_p_g_1, 0);

      -- Course: Data Pipelines and ETL Workflows
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Data Pipelines and ETL Workflows', '#', 0, @f_3_p_g_1_s_8, 31, 0, '');
      -- Course: Cloud Data Platforms and Storage
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Cloud Data Platforms and Storage', '#', 0, @f_3_p_g_1_s_8, 32, 0, '');
      -- Course: Data Infrastructure and Architecture
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Data Infrastructure and Architecture', '#', 0, @f_3_p_g_1_s_8, 33, 0, '');
      -- Course: Data Integration and Automation
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Data Integration and Automation', '#', 0, @f_3_p_g_1_s_8, 34, 0, '');
      -- Course: Modern Data Engineering Practices
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Modern Data Engineering Practices', '#', 0, @f_3_p_g_1_s_8, 35, 0, '');

    -- Group: Self-Pace Online
    INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Self-Pace Online', 'acs-g-3-2-self-pace-online', 2);
    SET @f_3_p_g_2 = LAST_INSERT_ID();
    INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_2, 'allcoursestructure_cat', '', @f_3_p, 0);

      -- Subgroup: Stage 2: Core AI Skills
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Stage 2: Core AI Skills', 'acs-s-3-2-1-stage-2-core-ai-skills', 1);
      SET @f_3_p_g_2_s_1 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_2_s_1, 'allcoursestructure_cat', '', @f_3_p_g_2, 0);

      -- Subgroup: LLM - Intermediate
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('LLM - Intermediate', 'acs-s-3-2-2-llm-intermediate', 2);
      SET @f_3_p_g_2_s_2 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_2_s_2, 'allcoursestructure_cat', '', @f_3_p_g_2, 0);

      -- Course: Go Beyond Basic Prompts
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Go Beyond Basic Prompts', '#', 0, @f_3_p_g_2_s_2, 1, 0, '');
      -- Course: Control and Fine-Tune Outputs
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Control and Fine-Tune Outputs', '#', 0, @f_3_p_g_2_s_2, 2, 0, '');
      -- Course: Advanced LLM Techniques
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Advanced LLM Techniques', '#', 0, @f_3_p_g_2_s_2, 3, 0, '');
      -- Course: Build Smarter AI Responses
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Build Smarter AI Responses', '#', 0, @f_3_p_g_2_s_2, 4, 0, '');
      -- Course: Optimize LLM Performance
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Optimize LLM Performance', '#', 0, @f_3_p_g_2_s_2, 5, 0, '');
      -- Subgroup: Agentic AI  - Intermediate
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Agentic AI  - Intermediate', 'acs-s-3-2-3-agentic-ai-intermediate', 3);
      SET @f_3_p_g_2_s_3 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_2_s_3, 'allcoursestructure_cat', '', @f_3_p_g_2, 0);

      -- Course: Build Smarter AI Agents
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Build Smarter AI Agents', '#', 0, @f_3_p_g_2_s_3, 6, 0, '');
      -- Course: Multi-Step AI Workflows
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Multi-Step AI Workflows', '#', 0, @f_3_p_g_2_s_3, 7, 0, '');
      -- Course: Automate Complex Tasks
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Automate Complex Tasks', '#', 0, @f_3_p_g_2_s_3, 8, 0, '');
      -- Course: Agent Decision Making
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Agent Decision Making', '#', 0, @f_3_p_g_2_s_3, 9, 0, '');
      -- Course: Orchestrating Multiple Agents
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Orchestrating Multiple Agents', '#', 0, @f_3_p_g_2_s_3, 10, 0, '');
      -- Subgroup: RAG - Intermediate
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('RAG - Intermediate', 'acs-s-3-2-4-rag-intermediate', 4);
      SET @f_3_p_g_2_s_4 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_2_s_4, 'allcoursestructure_cat', '', @f_3_p_g_2, 0);

      -- Course: Build Smarter RAG Systems
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Build Smarter RAG Systems', '#', 0, @f_3_p_g_2_s_4, 11, 0, '');
      -- Course: Improve AI with Better Retrieval
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Improve AI with Better Retrieval', '#', 0, @f_3_p_g_2_s_4, 12, 0, '');
      -- Course: Context-Driven AI Responses
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Context-Driven AI Responses', '#', 0, @f_3_p_g_2_s_4, 13, 0, '');
      -- Course: Advanced RAG Workflows
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Advanced RAG Workflows', '#', 0, @f_3_p_g_2_s_4, 14, 0, '');
      -- Course: Optimize Knowledge Retrieval
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Optimize Knowledge Retrieval', '#', 0, @f_3_p_g_2_s_4, 15, 0, '');
      -- Subgroup: NLP - IntermediateI
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('NLP - IntermediateI', 'acs-s-3-2-5-nlp-intermediatei', 5);
      SET @f_3_p_g_2_s_5 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_2_s_5, 'allcoursestructure_cat', '', @f_3_p_g_2, 0);

      -- Course: Go Beyond Basic Text Analysis
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Go Beyond Basic Text Analysis', '#', 0, @f_3_p_g_2_s_5, 16, 0, '');
      -- Course: Advanced Text Understanding
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Advanced Text Understanding', '#', 0, @f_3_p_g_2_s_5, 17, 0, '');
      -- Course: Build Smarter NLP Models
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Build Smarter NLP Models', '#', 0, @f_3_p_g_2_s_5, 18, 0, '');
      -- Course: Extract Insights from Text
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Extract Insights from Text', '#', 0, @f_3_p_g_2_s_5, 19, 0, '');
      -- Course: Real-World NLP Applications
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Real-World NLP Applications', '#', 0, @f_3_p_g_2_s_5, 20, 0, '');
      -- Subgroup: Prompt Engineering - Intermediate
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Prompt Engineering - Intermediate', 'acs-s-3-2-6-prompt-engineering-intermediate', 6);
      SET @f_3_p_g_2_s_6 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_2_s_6, 'allcoursestructure_cat', '', @f_3_p_g_2, 0);

      -- Course: Go Beyond Basic Prompts
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Go Beyond Basic Prompts', '#', 0, @f_3_p_g_2_s_6, 21, 0, '');
      -- Course: Design High-Impact Prompts
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Design High-Impact Prompts', '#', 0, @f_3_p_g_2_s_6, 22, 0, '');
      -- Course: Control AI with Precision
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Control AI with Precision', '#', 0, @f_3_p_g_2_s_6, 23, 0, '');
      -- Course: Advanced Prompt Strategies
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Advanced Prompt Strategies', '#', 0, @f_3_p_g_2_s_6, 24, 0, '');
      -- Course: Optimize AI Responses
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Optimize AI Responses', '#', 0, @f_3_p_g_2_s_6, 25, 0, '');
      -- Subgroup: DevOps - Intermediate
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('DevOps - Intermediate', 'acs-s-3-2-7-devops-intermediate', 7);
      SET @f_3_p_g_2_s_7 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_2_s_7, 'allcoursestructure_cat', '', @f_3_p_g_2, 0);

      -- Course: CI/CD Pipelines in Practice
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('CI/CD Pipelines in Practice', '#', 0, @f_3_p_g_2_s_7, 26, 0, '');
      -- Course: Infrastructure as Code
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Infrastructure as Code', '#', 0, @f_3_p_g_2_s_7, 27, 0, '');
      -- Course: Cloud Deployment (AWS/Azure)
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Cloud Deployment (AWS/Azure)', '#', 0, @f_3_p_g_2_s_7, 28, 0, '');
      -- Course: Containerization (Docker)
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Containerization (Docker)', '#', 0, @f_3_p_g_2_s_7, 29, 0, '');
      -- Course: Monitoring and Logging
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Monitoring and Logging', '#', 0, @f_3_p_g_2_s_7, 30, 0, '');
      -- Subgroup: Data Engineering - Intermediate
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Data Engineering - Intermediate', 'acs-s-3-2-8-data-engineering-intermediate', 8);
      SET @f_3_p_g_2_s_8 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_2_s_8, 'allcoursestructure_cat', '', @f_3_p_g_2, 0);

      -- Course: Advanced SQL and Data Modeling
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Advanced SQL and Data Modeling', '#', 0, @f_3_p_g_2_s_8, 31, 0, '');
      -- Course: Build Data Pipelines (ETL/ELT)
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Build Data Pipelines (ETL/ELT)', '#', 0, @f_3_p_g_2_s_8, 32, 0, '');
      -- Course: Batch and Stream Processing
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Batch and Stream Processing', '#', 0, @f_3_p_g_2_s_8, 33, 0, '');
      -- Course: Distributed Data Processing (Spark)
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Distributed Data Processing (Spark)', '#', 0, @f_3_p_g_2_s_8, 34, 0, '');
      -- Course: Cloud Data Engineering (AWS/Azure)
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Cloud Data Engineering (AWS/Azure)', '#', 0, @f_3_p_g_2_s_8, 35, 0, '');

    -- Group: Self-Pace Online
    INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Self-Pace Online', 'acs-g-3-3-self-pace-online', 3);
    SET @f_3_p_g_3 = LAST_INSERT_ID();
    INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_3, 'allcoursestructure_cat', '', @f_3_p, 0);

      -- Subgroup: Advance AI
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Advance AI', 'acs-s-3-3-1-advance-ai', 1);
      SET @f_3_p_g_3_s_1 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_3_s_1, 'allcoursestructure_cat', '', @f_3_p_g_3, 0);

      -- Subgroup: LLMs  - Advanced
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('LLMs  - Advanced', 'acs-s-3-3-2-llms-advanced', 2);
      SET @f_3_p_g_3_s_2 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_3_s_2, 'allcoursestructure_cat', '', @f_3_p_g_3, 0);

      -- Course: Master Advanced LLM Techniques
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Master Advanced LLM Techniques', '#', 0, @f_3_p_g_3_s_2, 1, 0, '');
      -- Course: Fine-Tune LLM Models
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Fine-Tune LLM Models', '#', 0, @f_3_p_g_3_s_2, 2, 0, '');
      -- Course: Build Intelligent AI Systems
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Build Intelligent AI Systems', '#', 0, @f_3_p_g_3_s_2, 3, 0, '');
      -- Course: Optimize LLM Performance
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Optimize LLM Performance', '#', 0, @f_3_p_g_3_s_2, 4, 0, '');
      -- Course: Evaluate and Improve Outputs
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Evaluate and Improve Outputs', '#', 0, @f_3_p_g_3_s_2, 5, 0, '');
      -- Subgroup: Agentic AI - Advance
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Agentic AI - Advance', 'acs-s-3-3-3-agentic-ai-advance', 3);
      SET @f_3_p_g_3_s_3 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_3_s_3, 'allcoursestructure_cat', '', @f_3_p_g_3, 0);

      -- Course: Design Autonomous AI Systems
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Design Autonomous AI Systems', '#', 0, @f_3_p_g_3_s_3, 6, 0, '');
      -- Course: Build Multi-Agent Architectures
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Build Multi-Agent Architectures', '#', 0, @f_3_p_g_3_s_3, 7, 0, '');
      -- Course: Orchestrate AI Workflows
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Orchestrate AI Workflows', '#', 0, @f_3_p_g_3_s_3, 8, 0, '');
      -- Course: Scale Agent-Based Systems
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Scale Agent-Based Systems', '#', 0, @f_3_p_g_3_s_3, 9, 0, '');
      -- Course: Evaluate and Optimize Agents
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Evaluate and Optimize Agents', '#', 0, @f_3_p_g_3_s_3, 10, 0, '');
      -- Subgroup: RAG - Advance
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('RAG - Advance', 'acs-s-3-3-4-rag-advance', 4);
      SET @f_3_p_g_3_s_4 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_3_s_4, 'allcoursestructure_cat', '', @f_3_p_g_3, 0);

      -- Course: Architect Advanced RAG Systems
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Architect Advanced RAG Systems', '#', 0, @f_3_p_g_3_s_4, 11, 0, '');
      -- Course: Build Scalable Retrieval Pipelines
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Build Scalable Retrieval Pipelines', '#', 0, @f_3_p_g_3_s_4, 12, 0, '');
      -- Course: Optimize Context and Accuracy
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Optimize Context and Accuracy', '#', 0, @f_3_p_g_3_s_4, 13, 0, '');
      -- Course: Integrate RAG Systems
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Integrate RAG Systems', '#', 0, @f_3_p_g_3_s_4, 14, 0, '');
      -- Course: Evaluate and Improve Performance
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Evaluate and Improve Performance', '#', 0, @f_3_p_g_3_s_4, 15, 0, '');
      -- Subgroup: NLP - Advance
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('NLP - Advance', 'acs-s-3-3-5-nlp-advance', 5);
      SET @f_3_p_g_3_s_5 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_3_s_5, 'allcoursestructure_cat', '', @f_3_p_g_3, 0);

      -- Course: Master Advanced NLP Techniques
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Master Advanced NLP Techniques', '#', 0, @f_3_p_g_3_s_5, 16, 0, '');
      -- Course: Build Scalable NLP Systems
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Build Scalable NLP Systems', '#', 0, @f_3_p_g_3_s_5, 17, 0, '');
      -- Course: Deep Text Understanding
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Deep Text Understanding', '#', 0, @f_3_p_g_3_s_5, 18, 0, '');
      -- Course: Optimize NLP Models
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Optimize NLP Models', '#', 0, @f_3_p_g_3_s_5, 19, 0, '');
      -- Course: Evaluate and Improve Performance
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Evaluate and Improve Performance', '#', 0, @f_3_p_g_3_s_5, 20, 0, '');
      -- Subgroup: Prompt Engineering - Advancce
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Prompt Engineering - Advancce', 'acs-s-3-3-6-prompt-engineering-advancce', 6);
      SET @f_3_p_g_3_s_6 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_3_s_6, 'allcoursestructure_cat', '', @f_3_p_g_3, 0);

      -- Course: Master Advanced Prompt Techniques
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Master Advanced Prompt Techniques', '#', 0, @f_3_p_g_3_s_6, 21, 0, '');
      -- Course: Design Complex Prompt Systems
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Design Complex Prompt Systems', '#', 0, @f_3_p_g_3_s_6, 22, 0, '');
      -- Course: Control AI with Precision
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Control AI with Precision', '#', 0, @f_3_p_g_3_s_6, 23, 0, '');
      -- Course: Optimize Prompt Performance
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Optimize Prompt Performance', '#', 0, @f_3_p_g_3_s_6, 24, 0, '');
      -- Course: Evaluate and Improve Outputs
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Evaluate and Improve Outputs', '#', 0, @f_3_p_g_3_s_6, 25, 0, '');
      -- Subgroup: DevOps - Advanced
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('DevOps - Advanced', 'acs-s-3-3-7-devops-advanced', 7);
      SET @f_3_p_g_3_s_7 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_3_s_7, 'allcoursestructure_cat', '', @f_3_p_g_3, 0);

      -- Course: Advanced CI/CD Automation
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Advanced CI/CD Automation', '#', 0, @f_3_p_g_3_s_7, 26, 0, '');
      -- Course: Kubernetes and Orchestration
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Kubernetes and Orchestration', '#', 0, @f_3_p_g_3_s_7, 27, 0, '');
      -- Course: Scalable Infrastructure Design
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Scalable Infrastructure Design', '#', 0, @f_3_p_g_3_s_7, 28, 0, '');
      -- Course: Security and DevSecOps
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Security and DevSecOps', '#', 0, @f_3_p_g_3_s_7, 29, 0, '');
      -- Course: Performance Optimization
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Performance Optimization', '#', 0, @f_3_p_g_3_s_7, 30, 0, '');
      -- Subgroup: Data Engineering - Advance
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Data Engineering - Advance', 'acs-s-3-3-8-data-engineering-advance', 8);
      SET @f_3_p_g_3_s_8 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_3_s_8, 'allcoursestructure_cat', '', @f_3_p_g_3, 0);

      -- Course: Data Architecture and System Design
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Data Architecture and System Design', '#', 0, @f_3_p_g_3_s_8, 31, 0, '');
      -- Course: Real-Time and Streaming Systems
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Real-Time and Streaming Systems', '#', 0, @f_3_p_g_3_s_8, 32, 0, '');
      -- Course: Scalable Cloud Infrastructure
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Scalable Cloud Infrastructure', '#', 0, @f_3_p_g_3_s_8, 33, 0, '');
      -- Course: Data Reliability and Monitoring
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Data Reliability and Monitoring', '#', 0, @f_3_p_g_3_s_8, 34, 0, '');
      -- Course: DataOps and CI/CD for Data Systems
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('DataOps and CI/CD for Data Systems', '#', 0, @f_3_p_g_3_s_8, 35, 0, '');

    -- Group: Self-Pace Online
    INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Self-Pace Online', 'acs-g-3-4-self-pace-online', 4);
    SET @f_3_p_g_4 = LAST_INSERT_ID();
    INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_4, 'allcoursestructure_cat', '', @f_3_p, 0);

      -- Subgroup: AI Systems and Infrastructure
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('AI Systems and Infrastructure', 'acs-s-3-4-1-ai-systems-and-infrastructure', 1);
      SET @f_3_p_g_4_s_1 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_4_s_1, 'allcoursestructure_cat', '', @f_3_p_g_4, 0);

      -- Subgroup: Databricks + AWS
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Databricks + AWS', 'acs-s-3-4-2-databricks-aws', 2);
      SET @f_3_p_g_4_s_2 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_3_p_g_4_s_2, 'allcoursestructure_cat', '', @f_3_p_g_4, 0);

      -- Course: Build Data Pipelines in the Cloud
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Build Data Pipelines in the Cloud', '#', 0, @f_3_p_g_4_s_2, 1, 0, '');
      -- Course: Databricks and Spark Essentials
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Databricks and Spark Essentials', '#', 0, @f_3_p_g_4_s_2, 2, 0, '');
      -- Course: Data Engineering on AWS
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Data Engineering on AWS', '#', 0, @f_3_p_g_4_s_2, 3, 0, '');
      -- Course: Scalable Data Processing
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Scalable Data Processing', '#', 0, @f_3_p_g_4_s_2, 4, 0, '');
      -- Course: Real-World Data Workflows
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Real-World Data Workflows', '#', 0, @f_3_p_g_4_s_2, 5, 0, '');

-- ══════════════ SHEET: AI Hybrid Series ══════════════
  -- Program Name: AI Hybrid Series
  INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('AI Hybrid Series', 'acs-ai-hybrid-series', 1);
  SET @f_1_p = LAST_INSERT_ID();
  INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_1_p, 'allcoursestructure_cat', '', @f_self_pace, 0);

    -- Group: Self-Pace Online
    INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Self-Pace Online', 'acs-g-1-1-self-pace-online', 1);
    SET @f_1_p_g_1 = LAST_INSERT_ID();
    INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_1_p_g_1, 'allcoursestructure_cat', '', @f_1_p, 0);

      -- Subgroup: Applied AI Professional Program (6 months)
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('Applied AI Professional Program (6 months)', 'acs-s-1-1-1-applied-ai-professional-program-6-months', 1);
      SET @f_1_p_g_1_s_1 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_1_p_g_1_s_1, 'allcoursestructure_cat', '', @f_1_p_g_1, 0);

      -- Subgroup: AI Systems Builder
      INSERT INTO `pQme_terms` (`name`, `slug`, `term_group`) VALUES ('AI Systems Builder', 'acs-s-1-1-2-ai-systems-builder', 2);
      SET @f_1_p_g_1_s_2 = LAST_INSERT_ID();
      INSERT INTO `pQme_term_taxonomy` (`term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES (@f_1_p_g_1_s_2, 'allcoursestructure_cat', '', @f_1_p_g_1, 0);

      -- Course: RAG Systems and Knowledge Assistants
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('RAG Systems and Knowledge Assistants', '#', 0, @f_1_p_g_1_s_2, 1, 0, '');
      -- Course: AI Agents and Agentic Workflows
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI Agents and Agentic Workflows', '#', 0, @f_1_p_g_1_s_2, 2, 0, '');
      -- Course: Business Process Automation
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('Business Process Automation', '#', 0, @f_1_p_g_1_s_2, 3, 0, '');
      -- Course: No-Code AI Tools and Platforms
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('No-Code AI Tools and Platforms', '#', 0, @f_1_p_g_1_s_2, 4, 0, '');
      -- Course: AI Workflow Design and Deployment
      INSERT INTO `pQme_allcoursestructure_courses` (`course_name`, `course_url`, `learndash_course_id`, `category_id`, `sort_order`, `is_hidden`, `course_badge`) VALUES ('AI Workflow Design and Deployment', '#', 0, @f_1_p_g_1_s_2, 5, 0, '');
