<?php
/**
 * Plugin Name: All Course Structure
 * Plugin URI:  https://datasosi.com
 * Description: Separate course structure plugin — displays AI/ML and Data Science program pathways using the [all_course_structure] shortcode.
 * Version:     1.0.0
 * Author:      DataSoSi
 * Text Domain: allcoursestructure
 */

if ( ! defined( 'ABSPATH' ) ) exit;

define( 'ACS_TABLE',   'allcoursestructure_courses' );
define( 'ACS_VERSION', '1.0.0' );

/* ═══════════════════════════════════════════════════
   1. CREATE / UPGRADE DB TABLE
   Runs on activation AND on every page load if
   version changed — so table always exists.
   ═══════════════════════════════════════════════════ */
register_activation_hook( __FILE__, 'acs_create_table' );

add_action( 'plugins_loaded', function() {
    global $wpdb;
    $table = $wpdb->prefix . ACS_TABLE;
    
    // Safety check: are the custom columns missing in the database table?
    $columns = $wpdb->get_col( "DESCRIBE $table" );
    $has_column = ! empty( $columns ) && in_array( 'is_hidden', $columns );
    $has_ld_column = ! empty( $columns ) && in_array( 'learndash_course_id', $columns );
    $has_badge_column = ! empty( $columns ) && in_array( 'course_badge', $columns );
    
    if ( get_option('acs_db_version') !== ACS_VERSION || ! $has_column || ! $has_ld_column || ! $has_badge_column ) {
        acs_create_table();
    }
} );

function acs_create_table() {
    global $wpdb;
    $table   = $wpdb->prefix . ACS_TABLE;

    // Direct SQL fallback to force column creation if dbDelta fails
    $columns = $wpdb->get_col( "DESCRIBE $table" );
    if ( ! empty( $columns ) && ! in_array( 'is_hidden', $columns ) ) {
        $wpdb->query( "ALTER TABLE $table ADD COLUMN is_hidden TINYINT UNSIGNED NOT NULL DEFAULT 0" );
    }
    if ( ! empty( $columns ) && ! in_array( 'learndash_course_id', $columns ) ) {
        $wpdb->query( "ALTER TABLE $table ADD COLUMN learndash_course_id INT UNSIGNED NOT NULL DEFAULT 0" );
    }
    if ( ! empty( $columns ) && ! in_array( 'course_badge', $columns ) ) {
        $wpdb->query( "ALTER TABLE $table ADD COLUMN course_badge VARCHAR(50) NOT NULL DEFAULT ''" );
    }

    // Force clear WordPress taxonomy terms cache
    $all_term_ids = $wpdb->get_col( "SELECT term_id FROM $wpdb->term_taxonomy WHERE taxonomy = 'allcoursestructure_cat'" );
    if ( ! empty( $all_term_ids ) ) {
        clean_term_cache( $all_term_ids, 'allcoursestructure_cat' );
    }
    delete_option( 'allcoursestructure_cat_children' );
    delete_option( 'acs_category_children' );
    
    $charset = $wpdb->get_charset_collate();
    $sql = "CREATE TABLE $table (
        id                  INT UNSIGNED NOT NULL AUTO_INCREMENT,
        course_name         VARCHAR(255) NOT NULL,
        course_url          TEXT         NOT NULL,
        learndash_course_id INT UNSIGNED NOT NULL DEFAULT 0,
        category_id         INT UNSIGNED NOT NULL DEFAULT 0,
        sort_order          INT UNSIGNED NOT NULL DEFAULT 0,
        is_hidden           TINYINT UNSIGNED NOT NULL DEFAULT 0,
        course_badge        VARCHAR(50)  NOT NULL DEFAULT '',
        created_at          DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
        PRIMARY KEY (id)
    ) $charset;";
    require_once ABSPATH . 'wp-admin/includes/upgrade.php';
    dbDelta( $sql );
    update_option( 'acs_db_version', ACS_VERSION );
}

/* ═══════════════════════════════════════════════════
   2. REGISTER TAXONOMY: allcoursestructure_cat (hierarchical)
   ═══════════════════════════════════════════════════ */
add_action( 'init', function() {
    register_taxonomy( 'allcoursestructure_cat', array(), array(
        'labels' => array(
            'name'              => 'All Course Categories',
            'singular_name'     => 'All Course Category',
            'all_items'         => 'All Categories',
            'parent_item'       => 'Parent Category',
            'parent_item_colon' => 'Parent Category:',
            'edit_item'         => 'Edit Category',
            'add_new_item'      => 'Add New Category',
            'menu_name'         => 'All Course Categories',
        ),
        'hierarchical'      => true,
        'public'            => false,
        'show_ui'           => true,
        'show_in_menu'      => 'allcoursestructure',
        'show_admin_column' => false,
        'show_in_rest'      => false,
        'rewrite'           => false,
    ) );
} );

add_action( 'admin_init', function() {
    if ( isset($_GET['page']) && ( $_GET['page'] === 'allcoursestructure' || $_GET['page'] === 'acs-add-course' ) ) {
        global $wpdb;
        $all_term_ids = $wpdb->get_col( "SELECT term_id FROM $wpdb->term_taxonomy WHERE taxonomy = 'allcoursestructure_cat'" );
        if ( ! empty( $all_term_ids ) ) {
            clean_term_cache( $all_term_ids, 'allcoursestructure_cat' );
        }
        delete_option( 'allcoursestructure_cat_children' );
        delete_option( 'acs_category_children' );
        if ( function_exists('wp_cache_flush') ) {
            wp_cache_flush();
        }
    }
} );

/* ═══════════════════════════════════════════════════
   3. ADMIN MENU
   ═══════════════════════════════════════════════════ */
add_action( 'admin_menu', function() {
    // Top-level menu
    add_menu_page(
        'All Course Structure',
        'All Course Structure',
        'manage_options',
        'allcoursestructure',
        'acs_page_courses',
        'dashicons-networking',
        22
    );
    // Courses submenu
    add_submenu_page(
        'allcoursestructure',
        'Courses',
        'All Courses',
        'manage_options',
        'allcoursestructure',
        'acs_page_courses'
    );
    // Add Course
    add_submenu_page(
        'allcoursestructure',
        'Add Course',
        'Add Course',
        'manage_options',
        'acs-add-course',
        'acs_page_add_course'
    );
    // Categories
    add_submenu_page(
        'allcoursestructure',
        'All Course Categories',
        'All Course Categories',
        'manage_options',
        'edit-tags.php?taxonomy=allcoursestructure_cat',
        null
    );
} );

/* ═══════════════════════════════════════════════════
   4. ADMIN STYLES & ORDER SAVING SCRIPT
   ═══════════════════════════════════════════════════ */
add_action( 'admin_head', function() {
    $screen = get_current_screen();
    if ( ! $screen || strpos( $screen->id, 'allcoursestructure' ) === false ) return;
    echo '<style>
    .acs-admin-wrap{max-width:900px;}
    .acs-admin-wrap h1{color:#1a1a2e;border-bottom:3px solid #e63946;padding-bottom:8px;margin-bottom:20px;}
    .acs-form-table td{padding:8px 10px;}
    .acs-form-table input[type=text],.acs-form-table input[type=url],.acs-form-table select{width:100%;max-width:500px;padding:7px 10px;border:1px solid #ccd6e0;border-radius:6px;font-size:14px;}
    .acs-form-table select{max-width:520px;}
    .acs-btn{background:#e63946;color:#fff;border:none;padding:9px 22px;border-radius:6px;font-size:14px;cursor:pointer;font-weight:600;}
    .acs-btn:hover{background:#c0303b;}
    .acs-btn-del{background:#fff;color:#e63946;border:1px solid #e63946;padding:5px 12px;border-radius:5px;font-size:12px;cursor:pointer;}
    .acs-btn-del:hover{background:#fdecea;}
    .acs-btn-edit{background:#fff;color:#2a9d8f;border:1px solid #2a9d8f;padding:5px 12px;border-radius:5px;font-size:12px;cursor:pointer;text-decoration:none;display:inline-block;}
    .acs-btn-edit:hover{background:#f0f8f7;color:#2a9d8f;}
    .acs-table{width:100%;border-collapse:collapse;background:#fff;border-radius:8px;overflow:hidden;box-shadow:0 1px 4px rgba(0,0,0,.08);}
    .acs-table th{background:#1a1a2e;color:#fff;padding:10px 14px;text-align:left;font-size:13px;}
    .acs-table td{padding:9px 14px;border-bottom:1px solid #eef2f7;font-size:13px;vertical-align:middle;}
    .acs-table tr:last-child td{border-bottom:none;}
    .acs-table tr:hover td{background:#fafcff;}
    .acs-badge{display:inline-block;background:#eef2f7;color:#555;padding:2px 8px;border-radius:10px;font-size:11px;}
    .acs-badge-visible{display:inline-block;background:#e2f0d9;color:#385723;padding:2px 8px;border-radius:10px;font-size:11px;font-weight:600;}
    .acs-badge-hidden{display:inline-block;background:#fbe5d6;color:#c65911;padding:2px 8px;border-radius:10px;font-size:11px;font-weight:600;}
    .acs-badge-closed{display:inline-block;background:#fff2cc;color:#d68a00;padding:2px 8px;border-radius:10px;font-size:11px;font-weight:600;}
    .acs-btn-toggle{font-size:12px;cursor:pointer;text-decoration:none;display:inline-block;padding:5px 12px;border-radius:5px;}
    .acs-btn-hide{background:#fff;color:#e63946;border:1px solid #e63946;}
    .acs-btn-hide:hover{background:#fdecea;}
    .acs-btn-unhide{background:#fff;color:#2a9d8f;border:1px solid #2a9d8f;}
    .acs-btn-unhide:hover{background:#f0f8f7;color:#2a9d8f;}
    .acs-btn-close{background:#fff;color:#d68a00;border:1px solid #d68a00;}
    .acs-btn-close:hover{background:#fff9e6;color:#d68a00;}
    .acs-notice{background:#f0f8f7;border-left:4px solid #2a9d8f;padding:10px 14px;margin-bottom:16px;border-radius:0 6px 6px 0;color:#1a6b63;}
    .acs-url-cell{max-width:220px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;}
    .acs-order-input{width:55px;padding:4px 6px;border:1px solid #ccd6e0;border-radius:4px;font-size:13px;text-align:center;}
    .acs-order-input:focus{border-color:#e63946;outline:none;}
    .acs-save-order{background:#2a9d8f;color:#fff;border:none;padding:4px 10px;border-radius:4px;font-size:12px;cursor:pointer;margin-left:4px;}
    .acs-save-order:hover{background:#1a7a6e;}
    .acs-saved-msg{color:#2a9d8f;font-size:11px;margin-left:6px;display:none;}
    </style>';
    
    $nonce = wp_create_nonce('acs_update_order');
    echo '<script>
    function acsSaveOrder(id, btn) {
        var input = btn.previousElementSibling;
        var val   = parseInt(input.value);
        var msg   = btn.nextElementSibling;
        var data  = new FormData();
        data.append("action",    "acs_update_order");
        data.append("course_id", id);
        data.append("order",     val);
        data.append("nonce",     "' . $nonce . '");
        fetch(ajaxurl, { method:"POST", body: data })
            .then(function(r){ return r.json(); })
            .then(function(res){
                if(res.success){ msg.style.display="inline"; setTimeout(function(){ msg.style.display="none"; }, 2000); }
            });
    }
    </script>';
} );

/* ═══════════════════════════════════════════════════
   5. PAGE: ALL COURSES
   ═══════════════════════════════════════════════════ */
function acs_page_courses() {
    global $wpdb;
    $table = $wpdb->prefix . ACS_TABLE;

    // Diagnostic Debug Output
    if ( current_user_can('manage_options') && ( isset($_GET['acs_debug']) || isset($_GET['cache_clear']) ) ) {
        $all_term_ids = $wpdb->get_col( "SELECT term_id FROM $wpdb->term_taxonomy WHERE taxonomy = 'allcoursestructure_cat'" );
        if ( ! empty( $all_term_ids ) ) {
            clean_term_cache( $all_term_ids, 'allcoursestructure_cat' );
        }
        delete_option( 'allcoursestructure_cat_children' );
        delete_option( 'acs_category_children' );
        if ( function_exists('wp_cache_flush') ) {
            wp_cache_flush();
        }

        echo '<pre style="background:#fff; padding:15px; border:1px solid #ccc; margin:20px; font-family:monospace; font-size:13px; text-align:left; line-height:1.4; color:#333;">';
        echo "=== ALL COURSE STRUCTURE DEBUG ===\n";
        echo "Table Name: $table\n";
        $count_all = $wpdb->get_var("SELECT COUNT(*) FROM $table");
        echo "Total courses in DB: $count_all\n";
        
        $terms = get_terms( array( 'taxonomy' => 'allcoursestructure_cat', 'hide_empty' => false ) );
        echo "\nCategories (allcoursestructure_cat):\n";
        foreach ($terms as $t) {
            echo " - Term ID: {$t->term_id}, Name: {$t->name}, Slug: {$t->slug}, Parent ID: {$t->parent}\n";
        }
        echo "==============================\n";
        echo '</pre>';
    }

    // Handle delete
    if ( isset( $_GET['action'], $_GET['id'], $_GET['_wpnonce'] )
         && $_GET['action'] === 'delete'
         && wp_verify_nonce( $_GET['_wpnonce'], 'acs_delete_' . intval($_GET['id']) ) ) {
        $wpdb->delete( $table, array( 'id' => intval($_GET['id']) ) );
        echo '<div class="acs-notice">Course deleted.</div>';
    }

    // Handle status change
    if ( isset( $_GET['action'], $_GET['id'], $_GET['status'], $_GET['_wpnonce'] )
         && $_GET['action'] === 'set_status'
         && wp_verify_nonce( $_GET['_wpnonce'], 'acs_status_' . intval($_GET['id']) ) ) {
        $c_id = intval($_GET['id']);
        $new_status = intval($_GET['status']);
        $wpdb->update( $table, array( 'is_hidden' => $new_status ), array( 'id' => $c_id ) );
        echo '<div class="acs-notice">Course status updated.</div>';
    }

    acs_create_table();
    $courses = $wpdb->get_results( "SELECT * FROM $table ORDER BY category_id ASC, sort_order ASC, id ASC" );
    $row_count = $wpdb->get_var( "SELECT COUNT(*) FROM $table" );
    ?>
    <div class="wrap acs-admin-wrap">
      <h1>All Course Structure Entries
        <a href="<?php echo admin_url('admin.php?page=acs-add-course'); ?>" class="acs-btn" style="font-size:13px;padding:7px 16px;margin-left:12px;text-decoration:none;">+ Add Course</a>
      </h1>
      <p style="color:#555;margin-bottom:8px;">Shortcode: <code style="background:#eef2f7;padding:3px 8px;border-radius:4px;font-size:14px;">[all_course_structure]</code></p>
      <p style="color:#aaa;font-size:12px;margin-bottom:16px;">DB Table: <code><?php echo esc_html($table); ?></code> &nbsp;|&nbsp; Rows: <strong><?php echo intval($row_count); ?></strong> &nbsp;|&nbsp; Plugin v<?php echo ACS_VERSION; ?></p>

      <?php if ( empty($courses) ) : ?>
        <p style="color:#888;">No courses yet. <a href="<?php echo admin_url('admin.php?page=acs-add-course'); ?>">Add your first course →</a></p>
      <?php else : ?>
      <table class="acs-table">
        <thead>
          <tr>
            <th>#</th>
            <th>Course Name</th>
            <th>Category</th>
            <th>Link Source / URL</th>
            <th>Status</th>
            <th>Order</th>
            <th>Actions</th>
          </tr>
        </thead>
        <tbody>
        <?php foreach ( $courses as $c ) :
            $cat = $c->category_id ? get_term( $c->category_id, 'allcoursestructure_cat' ) : null;
            $cat_name = ( $cat && ! is_wp_error($cat) ) ? acs_get_full_cat_path( $cat ) : '—';
        ?>
          <tr>
            <td><?php echo $c->id; ?></td>
            <td>
              <strong><?php echo esc_html($c->course_name); ?></strong>
              <?php if ( ! empty($c->course_badge) ) : ?>
                <span class="acs-badge" style="background:#e0f2fe; color:#0369a1; font-size:10px; font-weight:bold; margin-left:6px;"><?php echo esc_html($c->course_badge); ?></span>
              <?php endif; ?>
            </td>
            <td><span class="acs-badge"><?php echo esc_html($cat_name); ?></span></td>
            <td class="acs-url-cell">
              <?php if ( ! empty($c->learndash_course_id) ) : ?>
                <strong style="color:#0a1628; display:block; margin-bottom:2px;">LD ID: <?php echo intval($c->learndash_course_id); ?></strong>
                <?php if ( ! empty($c->course_url) && $c->course_url !== '#' ) : ?>
                  <a href="<?php echo esc_url($c->course_url); ?>" target="_blank" style="color:#888; font-size:11px;"><?php echo esc_html($c->course_url); ?></a>
                <?php endif; ?>
              <?php else : ?>
                <a href="<?php echo esc_url($c->course_url); ?>" target="_blank" style="color:#2a9d8f;"><?php echo esc_html($c->course_url); ?></a>
              <?php endif; ?>
            </td>
            <td>
              <?php if ( $c->is_hidden == 1 ) : ?>
                <span class="acs-badge-hidden">Hidden</span>
              <?php elseif ( $c->is_hidden == 2 ) : ?>
                <span class="acs-badge-closed">Closed</span>
              <?php else : ?>
                <span class="acs-badge-visible">Visible</span>
              <?php endif; ?>
            </td>
            <td>
              <input type="number" class="acs-order-input" value="<?php echo intval($c->sort_order); ?>" min="0"/>
              <button class="acs-save-order" onclick="acsSaveOrder(<?php echo $c->id; ?>, this)">Save</button>
              <span class="acs-saved-msg">✓ Saved</span>
            </td>
            <td>
              <a href="<?php echo admin_url('admin.php?page=acs-add-course&edit=' . $c->id); ?>" class="acs-btn-edit">Edit</a>
              &nbsp;
              <?php if ( $c->is_hidden == 0 ) : ?>
                <a href="<?php echo wp_nonce_url( admin_url('admin.php?page=allcoursestructure&action=set_status&status=1&id=' . $c->id), 'acs_status_' . $c->id ); ?>" class="acs-btn-toggle acs-btn-hide">Hide</a>
                &nbsp;
                <a href="<?php echo wp_nonce_url( admin_url('admin.php?page=allcoursestructure&action=set_status&status=2&id=' . $c->id), 'acs_status_' . $c->id ); ?>" class="acs-btn-toggle acs-btn-close">Close</a>
              <?php elseif ( $c->is_hidden == 1 ) : ?>
                <a href="<?php echo wp_nonce_url( admin_url('admin.php?page=allcoursestructure&action=set_status&status=0&id=' . $c->id), 'acs_status_' . $c->id ); ?>" class="acs-btn-toggle acs-btn-unhide">Unhide</a>
                &nbsp;
                <a href="<?php echo wp_nonce_url( admin_url('admin.php?page=allcoursestructure&action=set_status&status=2&id=' . $c->id), 'acs_status_' . $c->id ); ?>" class="acs-btn-toggle acs-btn-close">Close</a>
              <?php else : ?>
                <a href="<?php echo wp_nonce_url( admin_url('admin.php?page=allcoursestructure&action=set_status&status=0&id=' . $c->id), 'acs_status_' . $c->id ); ?>" class="acs-btn-toggle acs-btn-unhide">Unhide</a>
                &nbsp;
                <a href="<?php echo wp_nonce_url( admin_url('admin.php?page=allcoursestructure&action=set_status&status=1&id=' . $c->id), 'acs_status_' . $c->id ); ?>" class="acs-btn-toggle acs-btn-hide">Hide</a>
              <?php endif; ?>
              &nbsp;
              <a href="<?php echo wp_nonce_url( admin_url('admin.php?page=allcoursestructure&action=delete&id=' . $c->id), 'acs_delete_' . $c->id ); ?>"
                 class="acs-btn-del"
                 onclick="return confirm('Delete this course?')">Delete</a>
            </td>
          </tr>
        <?php endforeach; ?>
        </tbody>
      </table>
      <?php endif; ?>
    </div>
    <?php
}

/* ── AJAX: update course order inline ── */
add_action( 'wp_ajax_acs_update_order', function() {
    check_ajax_referer( 'acs_update_order', 'nonce' );
    if ( ! current_user_can('manage_options') ) wp_send_json_error();
    global $wpdb;
    $table = $wpdb->prefix . ACS_TABLE;
    $wpdb->update( $table,
        array( 'sort_order' => intval($_POST['order']) ),
        array( 'id'         => intval($_POST['course_id']) )
    );
    wp_send_json_success();
} );

/* ── AJAX: fetch course overview content for drawer ── */
add_action( 'wp_ajax_acs_get_course_overview', 'acs_ajax_get_course_overview' );
add_action( 'wp_ajax_nopriv_acs_get_course_overview', 'acs_ajax_get_course_overview' );

function acs_ajax_get_course_overview() {
    $course_id = isset($_POST['course_id']) ? intval($_POST['course_id']) : 0;
    if ( ! $course_id ) {
        wp_send_json_error( array( 'message' => 'Invalid Course ID' ) );
    }

    $post = get_post( $course_id );
    if ( ! $post ) {
        wp_send_json_error( array( 'message' => 'Course post not found' ) );
    }

    $title = $post->post_title;
    $permalink = get_permalink( $course_id );

    $overview = get_post_meta( $course_id, 'overview', true );
    if ( empty( $overview ) ) {
        $overview = get_post_meta( $course_id, 'overview_section', true );
    }
    if ( empty( $overview ) ) {
        $overview = get_post_meta( $course_id, 'course_overview', true );
    }
    if ( empty( $overview ) ) {
        $overview = get_post_meta( $course_id, 'cc_overview', true );
    }

    // Try parsing LearnDash settings
    $ld_settings = get_post_meta( $course_id, '_sfwd-courses', true );
    if ( is_array( $ld_settings ) ) {
        if ( empty( $overview ) && ! empty( $ld_settings['sfwd-courses_course_description'] ) ) {
            $overview = $ld_settings['sfwd-courses_course_description'];
        }
        if ( empty( $overview ) && ! empty( $ld_settings['course_description'] ) ) {
            $overview = $ld_settings['course_description'];
        }
        if ( empty( $overview ) ) {
            foreach ( $ld_settings as $ld_key => $ld_val ) {
                if ( stripos( $ld_key, 'overview' ) !== false && is_string( $ld_val ) && ! empty( $ld_val ) ) {
                    $overview = $ld_val;
                    break;
                }
            }
        }
    }

    // Fallback 1: Query lessons
    if ( empty( $overview ) ) {
        $lessons = get_posts( array(
            'post_type'      => 'sfwd-lessons',
            'posts_per_page' => 4,
            'meta_key'       => 'course_id',
            'meta_value'     => $course_id,
            'orderby'        => 'menu_order',
            'order'          => 'ASC',
            'post_status'    => 'publish'
        ) );
        if ( ! empty( $lessons ) ) {
            $matched_lesson = null;
            foreach ( $lessons as $l ) {
                if ( stripos( $l->post_title, 'overview' ) !== false || stripos( $l->post_name, 'overview' ) !== false ) {
                    $matched_lesson = $l;
                    break;
                }
            }
            if ( ! $matched_lesson ) {
                $matched_lesson = $lessons[0];
            }
            
            $lesson_id = $matched_lesson->ID;
            $overview = get_post_meta( $lesson_id, 'overview', true );
            if ( empty( $overview ) ) {
                $overview = get_post_meta( $lesson_id, 'overview_section', true );
            }
            if ( empty( $overview ) ) {
                $overview = get_post_meta( $lesson_id, 'course_overview', true );
            }
            if ( empty( $overview ) ) {
                $overview = get_post_meta( $lesson_id, 'cc_overview', true );
            }
            if ( empty( $overview ) ) {
                $overview = $matched_lesson->post_content;
            }
        }
    }

    if ( empty( $overview ) ) {
        $overview = $post->post_content;
    }

    $content = apply_filters( 'the_content', $overview );
    wp_send_json_success( array(
        'title'      => $title,
        'html'       => $content,
        'permalink'  => $permalink
    ) );
}

function acs_get_full_cat_path( $term ) {
    $parts = array( $term->name );
    while ( $term->parent ) {
        $term = get_term( $term->parent, 'allcoursestructure_cat' );
        if ( is_wp_error($term) ) break;
        array_unshift( $parts, $term->name );
    }
    return implode( ' > ', $parts );
}

/* ═══════════════════════════════════════════════════
   6. PAGE: ADD / EDIT COURSE
   ═══════════════════════════════════════════════════ */
function acs_page_add_course() {
    global $wpdb;
    $table   = $wpdb->prefix . ACS_TABLE;
    $editing = isset($_GET['edit']) ? intval($_GET['edit']) : 0;
    $row     = $editing ? $wpdb->get_row( $wpdb->prepare("SELECT * FROM $table WHERE id=%d", $editing) ) : null;

    if ( isset($_POST['acs_save']) && check_admin_referer('acs_save_course') ) {
        $name  = sanitize_text_field( $_POST['course_name'] );
        $url   = esc_url_raw( $_POST['course_url'] );
        $learndash_course_id = isset($_POST['learndash_course_id']) ? intval( $_POST['learndash_course_id'] ) : 0;
        $cat   = intval( $_POST['course_category'] );
        $order = intval( $_POST['sort_order'] );
        $is_hidden = isset($_POST['is_hidden']) ? intval($_POST['is_hidden']) : 0;
        $course_badge = sanitize_text_field( $_POST['course_badge'] );

        if ( empty( $url ) ) {
            $url = '#';
        }

        if ( $editing && $row ) {
            $wpdb->update( $table,
                array( 
                    'course_name' => $name, 
                    'course_url' => $url, 
                    'learndash_course_id' => $learndash_course_id, 
                    'category_id' => $cat, 
                    'sort_order' => $order, 
                    'is_hidden' => $is_hidden,
                    'course_badge' => $course_badge
                ),
                array( 'id' => $editing )
            );
            echo '<div class="acs-notice">Course updated successfully.</div>';
            $row = $wpdb->get_row( $wpdb->prepare("SELECT * FROM $table WHERE id=%d", $editing) );
        } else {
            $wpdb->insert( $table,
                array( 
                    'course_name' => $name, 
                    'course_url' => $url, 
                    'learndash_course_id' => $learndash_course_id, 
                    'category_id' => $cat, 
                    'sort_order' => $order, 
                    'is_hidden' => $is_hidden,
                    'course_badge' => $course_badge
                )
            );
            echo '<div class="acs-notice">Course added! <a href="' . admin_url('admin.php?page=acs-add-course') . '">Add another</a> | <a href="' . admin_url('admin.php?page=allcoursestructure') . '">View all</a></div>';
            $row = null; $editing = 0;
        }
    }

    $all_cats = get_terms( array( 'taxonomy' => 'allcoursestructure_cat', 'hide_empty' => false, 'orderby' => 'term_id', 'order' => 'ASC' ) );
    $selected_cat = $row ? $row->category_id : 0;
    ?>
    <div class="wrap acs-admin-wrap">
      <h1><?php echo $editing ? 'Edit Course' : 'Add Course'; ?></h1>
      <form method="post">
        <?php wp_nonce_field('acs_save_course'); ?>
        <table class="acs-form-table form-table">
          <tr>
            <th><label for="course_name">Course Name <span style="color:#e63946">*</span></label></th>
            <td>
              <input type="text" id="course_name" name="course_name" required
                     value="<?php echo $row ? esc_attr($row->course_name) : ''; ?>"
                     placeholder="e.g. SQL Basics"/>
            </td>
          </tr>
          <tr>
            <th><label for="course_url">Course URL</label></th>
            <td>
              <input type="text" id="course_url" name="course_url"
                     value="<?php echo $row ? esc_attr($row->course_url) : ''; ?>"
                     placeholder="https://yoursite.com/course/sql-basics"/>
            </td>
          </tr>
          <tr>
            <th><label for="learndash_course_id">LearnDash Course ID</label></th>
            <td>
              <input type="number" id="learndash_course_id" name="learndash_course_id" min="0" style="max-width:200px;"
                     value="<?php echo $row && isset($row->learndash_course_id) && $row->learndash_course_id > 0 ? intval($row->learndash_course_id) : ''; ?>"
                     placeholder="e.g. 1234"/>
            </td>
          </tr>
          <tr>
            <th><label for="course_category">Category <span style="color:#e63946">*</span></label></th>
            <td>
              <select id="course_category" name="course_category" required>
                <option value="0">— Select Category —</option>
                <?php echo acs_category_options( $all_cats, $selected_cat ); ?>
              </select>
              <p class="description">
                <a href="<?php echo admin_url('edit-tags.php?taxonomy=allcoursestructure_cat'); ?>" target="_blank">Create Category →</a>
              </p>
            </td>
          </tr>
          <tr>
            <th><label for="course_badge">Difficulty Badge</label></th>
            <td>
              <select id="course_badge" name="course_badge" style="max-width:300px;">
                <option value="" <?php selected( empty($row->course_badge) ); ?>>— No Badge —</option>
                <option value="FOUNDATION" <?php selected( isset($row->course_badge) && $row->course_badge === 'FOUNDATION' ); ?>>FOUNDATION</option>
                <option value="INTERMEDIATE" <?php selected( isset($row->course_badge) && $row->course_badge === 'INTERMEDIATE' ); ?>>INTERMEDIATE</option>
                <option value="BEGINNER" <?php selected( isset($row->course_badge) && $row->course_badge === 'BEGINNER' ); ?>>BEGINNER</option>
              </select>
            </td>
          </tr>
          <tr>
            <th><label for="sort_order">Display Order</label></th>
            <td>
              <input type="number" id="sort_order" name="sort_order" min="0" style="max-width:100px;"
                     value="<?php echo $row ? intval($row->sort_order) : 0; ?>"/>
            </td>
          </tr>
          <tr>
            <th><label for="is_hidden">Visibility / Status</label></th>
            <td>
              <select id="is_hidden" name="is_hidden" style="max-width:300px;">
                <option value="0" <?php selected( $row && $row->is_hidden == 0 ); ?>>Visible (Active & Open)</option>
                <option value="1" <?php selected( $row && $row->is_hidden == 1 ); ?>>Hidden (Completely hidden)</option>
                <option value="2" <?php selected( $row && $row->is_hidden == 2 ); ?>>Closed (Visible but marked Closed)</option>
              </select>
            </td>
          </tr>
        </table>
        <p>
          <button type="submit" name="acs_save" class="acs-btn">
            <?php echo $editing ? 'Update Course' : 'Save Course'; ?>
          </button>
          &nbsp;
          <a href="<?php echo admin_url('admin.php?page=allcoursestructure'); ?>" style="color:#555;">Cancel</a>
        </p>
      </form>
    </div>
    <?php
}

function acs_category_options( $terms, $selected = 0, $parent = 0, $depth = 0 ) {
    $html = '';
    foreach ( $terms as $term ) {
        if ( $term->parent != $parent ) continue;
        $indent   = str_repeat( '&nbsp;&nbsp;&nbsp;', $depth );
        $prefix   = $depth > 0 ? '└ ' : '';
        $sel      = selected( $selected, $term->term_id, false );
        $html    .= '<option value="' . $term->term_id . '" ' . $sel . '>' . $indent . $prefix . esc_html($term->name) . '</option>';
        $html    .= acs_category_options( $terms, $selected, $term->term_id, $depth + 1 );
    }
    return $html;
}

/* ═══════════════════════════════════════════════════
   7. ENQUEUE FRONTEND ASSETS & STYLES (ACS prefixed)
   ═══════════════════════════════════════════════════ */
add_action( 'wp_enqueue_scripts', function() {
    wp_enqueue_script( 'allcoursestructure', plugin_dir_url(__FILE__) . 'allcoursestructure.js', array(), ACS_VERSION, true );
} );

add_action( 'wp_head', function() { ?>
<style id="allcoursestructure-css">
@import url('https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap');
.acs-wrap,.acs-wrap *,.acs-wrap *::before,.acs-wrap *::after{box-sizing:border-box;}
.acs-wrap{font-family:'Outfit',system-ui,-apple-system,BlinkMacSystemFont,sans-serif!important;font-size:16px!important;color:#0f172a!important;line-height:1.5!important;max-width:100%!important;}

/* ── Top Navigation Tabs Bar ── */
.acs-wrap .acs-topnav {
  display: flex!important;
  align-items: center!important;
  justify-content: space-between!important;
  padding: 16px 24px!important;
  background: #ffffff!important;
  border-radius: 12px!important;
  border: 1px solid #e2e8f0!important;
  margin-bottom: 24px!important;
  flex-wrap: wrap!important;
  gap: 16px!important;
}
.acs-wrap .acs-topnav-brand {
  display: flex!important;
  align-items: center!important;
  gap: 12px!important;
  font-weight: 800!important;
  font-size: 20px!important;
  color: #e63946!important;
  font-family: inherit!important;
}
.acs-wrap .acs-topnav-tabs {
  display: flex!important;
  align-items: center!important;
  gap: 10px!important;
}
.acs-wrap .acs-topnav-tab {
  background: #f1f5f9!important;
  border: 1px solid #e2e8f0!important;
  color: #475569!important;
  padding: 10px 20px!important;
  font-size: 14px!important;
  font-weight: 700!important;
  cursor: pointer!important;
  transition: all 0.2s cubic-bezier(0.4, 0, 0.2, 1)!important;
  font-family: inherit!important;
  border-radius: 9999px!important; /* Pill style */
  display: inline-flex!important;
  align-items: center!important;
  gap: 8px!important;
  outline: none!important;
  height: auto!important;
}
.acs-wrap .acs-topnav-tab svg {
  flex-shrink: 0!important;
}
.acs-wrap .acs-topnav-tab:hover {
  background: #e2e8f0!important;
  color: #1e293b!important;
}
.acs-wrap .acs-topnav-tab.active {
  background: #e63946!important; /* Red Theme */
  border-color: #e63946!important;
  color: #ffffff!important;
}
.acs-wrap .acs-topnav-tab.active:hover {
  background: #c0303b!important;
}

@media(max-width:768px){
  .acs-wrap .acs-topnav {
    padding: 16px 20px!important;
    flex-direction: column!important;
    align-items: flex-start!important;
    gap: 16px!important;
  }
  .acs-wrap .acs-topnav-tabs {
    width: 100%!important;
    flex-wrap: wrap!important;
    gap: 8px!important;
  }
  .acs-wrap .acs-topnav-tab {
    padding: 8px 16px!important;
    font-size: 13px!important;
  }
}

/* ── Search bar ── */
.acs-wrap .acs-search-bar{display:flex!important;flex-wrap:wrap!important;gap:14px!important;align-items:flex-start!important;padding:22px 0!important;margin-bottom:4px!important;}
.acs-wrap .acs-search-wrap{position:relative!important;flex:1!important;max-width:620px!important;}
.acs-wrap .acs-search-wrap input[type="text"]{width:100%!important;padding:13px 18px 13px 46px!important;border:1.5px solid #e2e8f0!important;border-radius:10px!important;font-size:16px!important;background:#fff!important;outline:none!important;color:#0f172a!important;box-shadow:none!important;height:auto!important;line-height:1.5!important;-webkit-appearance:none!important;}
.acs-wrap .acs-search-wrap input[type="text"]:focus{border-color:#e63946!important;box-shadow:0 0 0 3px rgba(230,57,70,.1)!important;}
.acs-wrap .acs-search-icon{position:absolute!important;left:14px!important;top:50%!important;transform:translateY(-50%)!important;color:#94a3b8!important;font-size:18px!important;pointer-events:none!important;}

/* ── Layout ── */
.acs-wrap .acs-layout{display:flex!important;gap:0!important;align-items:flex-start!important;}

/* ── Sidebar ── */
.acs-wrap .acs-sidebar{width:300px!important;flex-shrink:0!important;background:#fff!important;border-radius:14px!important;border:1.5px solid #e2e8f0!important;padding:18px 0!important;margin-right:32px!important;position:sticky!important;top:24px!important;max-height:85vh!important;overflow-y:auto!important;}
.acs-wrap .acs-sidebar-title-row{display:flex!important;align-items:center!important;justify-content:space-between!important;padding:0 18px 12px!important;font-size:11px!important;font-weight:700!important;color:#64748b!important;letter-spacing:1.8px!important;text-transform:uppercase!important;}
.acs-wrap .acs-sidebar-title-row span:last-child{color:#e63946!important;}
.acs-wrap .acs-sb-cat{margin-bottom:2px!important;}
.acs-wrap .acs-sb-header{display:flex!important;align-items:center!important;justify-content:space-between!important;padding:12px 18px!important;cursor:pointer!important;font-weight:700!important;font-size:16px!important;color:#0f172a!important;transition:background .15s!important;user-select:none!important;background:transparent!important;border:none!important;width:100%!important;text-align:left!important;}
.acs-wrap .acs-sb-header:hover{background:#f8fafc!important;}
.acs-wrap .acs-sb-chev{font-size:11px!important;color:#94a3b8!important;transition:transform .2s!important;flex-shrink:0!important;}
.acs-wrap .acs-sb-header.open .acs-sb-chev{transform:rotate(180deg)!important;}
.acs-wrap .acs-sb-items{display:none!important;}
.acs-wrap .acs-sb-items.open{display:block!important;}
.acs-wrap .acs-sb-item{display:flex!important;align-items:center!important;gap:8px!important;padding:9px 18px 9px 34px!important;font-size:15px!important;color:#334155!important;cursor:pointer!important;border-left:3px solid transparent!important;transition:all .15s!important;background:transparent!important;line-height:1.4!important;}
.acs-wrap .acs-sb-item:hover{color:#e63946!important;background:#fdecea!important;border-left-color:#e63946!important;}
.acs-wrap .acs-sb-item span{font-weight:600!important;}
.acs-wrap .acs-sb-subitem{display:flex!important;align-items:center!important;gap:8px!important;padding:8px 18px 8px 50px!important;font-size:14px!important;color:#475569!important;cursor:pointer!important;border-left:3px solid transparent!important;transition:all .15s!important;background:transparent!important;line-height:1.4!important;}
.acs-wrap .acs-sb-subitem:hover{color:#e63946!important;background:#fdecea!important;border-left-color:#e63946!important;}
.acs-wrap .acs-sb-subitem span{font-weight:500!important;}

/* ── Content ── */
.acs-wrap .acs-content{flex:1!important;min-width:0!important;}
.acs-wrap .acs-content-header{margin-bottom:26px!important;}
.acs-wrap .acs-content-header h1{font-size:32px!important;font-weight:800!important;color:#0f172a!important;margin:0 0 8px!important;padding:0!important;line-height:1.2!important;border:none!important;background:none!important;}
.acs-wrap .acs-content-header p{font-size:16px!important;color:#475569!important;margin:0!important;padding:0!important;line-height:1.6!important;}

/* ── Category title ── */
.acs-wrap .acs-cat-section{margin-bottom:40px!important;}
.acs-wrap .acs-cat-title{font-size:22px!important;font-weight:700!important;color:#0f172a!important;margin-bottom:16px!important;padding-bottom:10px!important;border-bottom:2.5px solid #e63946!important;border-top:none!important;border-left:none!important;border-right:none!important;background:none!important;}

/* ── Groups ── */
.acs-wrap .acs-group{background:#fff!important;border:1.5px solid #e2e8f0!important;border-radius:14px!important;margin-bottom:14px!important;overflow:hidden!important;}
.acs-wrap .acs-group-header{display:flex!important;align-items:center!important;justify-content:space-between!important;padding:18px 24px!important;cursor:pointer!important;user-select:none!important;transition:background .18s!important;background:transparent!important;border:none!important;width:100%!important;text-align:left!important;}
.acs-wrap .acs-group-header:hover{background:#f8fafc!important;}
.acs-wrap .acs-group-left{display:flex!important;align-items:center!important;gap:12px!important;}
.acs-wrap .acs-group-left h3{font-size:18px!important;font-weight:700!important;color:#1e293b!important;margin:0!important;padding:0!important;border:none!important;background:none!important;}
.acs-wrap .acs-count{font-size:13px!important;color:#64748b!important;background:#f1f5f9!important;padding:4px 12px!important;border-radius:12px!important;white-space:nowrap!important;font-weight:600!important;}
.acs-wrap .acs-chev{font-size:14px!important;color:#94a3b8!important;transition:transform .22s!important;flex-shrink:0!important;}
.acs-wrap .acs-group-header.open .acs-chev{transform:rotate(180deg)!important;}
.acs-wrap .acs-group-body{display:none!important;padding:18px 24px 22px!important;}
.acs-wrap .acs-group-body.open{display:block!important;}

/* ── Sub-groups ── */
.acs-wrap .acs-subgroup{border:1.5px solid #e2e8f0!important;border-radius:10px!important;margin-bottom:12px!important;overflow:hidden!important;}
.acs-wrap .acs-subgroup-header{display:flex!important;align-items:center!important;justify-content:space-between!important;padding:14px 18px!important;cursor:pointer!important;background:#f8fafc!important;user-select:none!important;transition:background .15s!important;border:none!important;width:100%!important;text-align:left!important;}
.acs-wrap .acs-subgroup-header:hover{background:#f1f5f9!important;}
.acs-wrap .acs-subgroup-header h4{font-size:16px!important;font-weight:600!important;color:#334155!important;margin:0!important;padding:0!important;border:none!important;background:none!important;}
.acs-wrap .acs-sub-chev{font-size:12px!important;color:#94a3b8!important;transition:transform .2s!important;}
.acs-wrap .acs-subgroup-header.open .acs-sub-chev{transform:rotate(180deg)!important;}
.acs-wrap .acs-subgroup-body{display:none!important;padding:16px 18px 18px!important;}
.acs-wrap .acs-subgroup-body.open{display:block!important;}

/* ── Cards ── */
.acs-wrap .acs-cards-grid{display:grid!important;grid-template-columns:repeat(auto-fill,minmax(240px,1fr))!important;gap:18px!important;}
.acs-wrap .acs-card{border:1.5px solid #e2e8f0!important;border-radius:12px!important;padding:24px 22px!important;background:#fff!important;text-decoration:none!important;display:block!important;transition:all .2s!important;color:#0f172a!important;box-shadow:0 1px 4px rgba(0,0,0,.04)!important;min-height:110px!important;}
.acs-wrap .acs-card:hover{border-color:#e63946!important;box-shadow:0 6px 24px rgba(230,57,70,.12)!important;transform:translateY(-3px)!important;text-decoration:none!important;}
.acs-wrap .acs-card.acs-hidden{display:none!important;}
.acs-wrap .acs-card h4{font-size:17px!important;font-weight:700!important;color:#0f172a!important;margin:0 0 18px!important;padding:0!important;line-height:1.4!important;border:none!important;background:none!important;}
.acs-wrap .acs-card-link{font-size:14px!important;color:#e63946!important;font-weight:600!important;text-decoration:none!important;letter-spacing:.01em!important;}
.acs-wrap .acs-no-results{text-align:center!important;padding:56px 20px!important;color:#94a3b8!important;font-size:16px!important;}
.acs-wrap .acs-empty{color:#94a3b8!important;font-size:15px!important;padding:12px 0!important;margin:0!important;}

/* ── Difficulty Badges ── */
.acs-wrap .acs-badge-diff {
  display: inline-block!important;
  font-size: 11px!important;
  font-weight: 700!important;
  text-transform: uppercase!important;
  letter-spacing: 0.05em!important;
  padding: 4px 10px!important;
  border-radius: 6px!important;
  margin-bottom: 12px!important;
}
.acs-wrap .acs-badge-foundation {
  background: #eff6ff!important;
  color: #2563eb!important;
}
.acs-wrap .acs-badge-intermediate {
  background: #fff7ed!important;
  color: #ea580c!important;
}
.acs-wrap .acs-badge-beginner {
  background: #f0fdf4!important;
  color: #16a34a!important;
}

/* ── Responsive ── */
@media(max-width:900px){
  .acs-wrap .acs-sidebar{width:260px!important;margin-right:22px!important;}
}
@media(max-width:768px){
  .acs-wrap .acs-layout{flex-direction:column!important;}
  .acs-wrap .acs-sidebar{width:100%!important;position:static!important;max-height:none!important;margin-right:0!important;margin-bottom:20px!important;}
  .acs-wrap .acs-cards-grid{grid-template-columns:1fr 1fr!important;}
  .acs-wrap .acs-content-header h1{font-size:28px!important;}
}
@media(max-width:480px){
  .acs-wrap .acs-cards-grid{grid-template-columns:1fr!important;}
  .acs-wrap .acs-content-header h1{font-size:24px!important;}
}

/* ── Side Drawer Overlay (Glassmorphism Slide-In) ── */
.acs-drawer-overlay {
  position: fixed!important;
  top: 0!important;
  left: 0!important;
  width: 100%!important;
  height: 100%!important;
  background: rgba(15, 23, 42, 0.45)!important;
  backdrop-filter: blur(8px)!important;
  -webkit-backdrop-filter: blur(8px)!important;
  z-index: 99999!important;
  opacity: 0!important;
  pointer-events: none!important;
  transition: opacity 0.3s ease-in-out!important;
}
.acs-drawer-overlay.acs-active {
  opacity: 1!important;
  pointer-events: auto!important;
}
.acs-drawer {
  position: fixed!important;
  top: 0!important;
  right: 0!important;
  left: auto!important;
  width: 520px!important;
  max-width: 100%!important;
  height: 100%!important;
  background: #ffffff!important;
  box-shadow: -10px 0 40px rgba(0, 0, 0, 0.15)!important;
  z-index: 100000!important;
  transform: translateX(100%)!important;
  transition: transform 0.4s cubic-bezier(0.16, 1, 0.3, 1)!important;
  display: flex!important;
  flex-direction: column!important;
}
.acs-drawer-overlay.acs-active .acs-drawer {
  transform: translateX(0)!important;
}
.acs-drawer-close {
  position: absolute!important;
  top: 16px!important;
  right: 22px!important;
  font-size: 34px!important;
  font-weight: 300!important;
  color: #94a3b8!important;
  background: none!important;
  border: none!important;
  cursor: pointer!important;
  line-height: 1!important;
  transition: color 0.2s!important;
  outline: none!important;
  padding: 5px!important;
  z-index: 20!important;
}
.acs-drawer-close:hover {
  color: #e63946!important;
}
.acs-drawer-body {
  flex: 1!important;
  overflow-y: auto!important;
  padding: 44px 32px 100px 32px!important;
  color: #334155!important;
  font-size: 15px!important;
}
.acs-drawer-body h2 {
  font-size: 24px!important;
  font-weight: 800!important;
  color: #0f172a!important;
  margin-top: 0!important;
  margin-bottom: 20px!important;
  line-height: 1.25!important;
  border: none!important;
  background: none!important;
}
.acs-drawer-footer {
  position: absolute!important;
  bottom: 0!important;
  left: 0!important;
  width: 100%!important;
  padding: 20px 32px!important;
  background: linear-gradient(to top, #ffffff 85%, rgba(255,255,255,0))!important;
  border-top: 1.5px solid #e2e8f0!important;
  z-index: 15!important;
}
.acs-drawer-btn {
  display: block!important;
  width: 100%!important;
  background: #e63946!important;
  color: #ffffff!important;
  text-align: center!important;
  padding: 13px 24px!important;
  border-radius: 8px!important;
  font-size: 15px!important;
  font-weight: 700!important;
  text-decoration: none!important;
  transition: background 0.2s, transform 0.15s!important;
  box-shadow: 0 4px 14px rgba(230, 57, 70, 0.25)!important;
}

.acs-drawer-body::-webkit-scrollbar {
  width: 6px!important;
}
.acs-drawer-body::-webkit-scrollbar-track {
  background: #f8fafc!important;
}
.acs-drawer-body::-webkit-scrollbar-thumb {
  background: #cbd5e1!important;
  border-radius: 3px!important;
}

/* ── Skeleton Pulsing Loader ── */
.acs-skeleton-loader {
  display: flex!important;
  flex-direction: column!important;
  gap: 14px!important;
  margin-top: 10px!important;
}
.acs-skeleton-line {
  height: 12px!important;
  background: #e2e8f0!important;
  border-radius: 4px!important;
  width: 100%!important;
  animation: acs-pulse-ani 1.5s infinite ease-in-out!important;
}
.acs-skeleton-title {
  height: 24px!important;
  background: #cbd5e1!important;
  border-radius: 6px!important;
  width: 70%!important;
  margin-bottom: 20px!important;
  animation: acs-pulse-ani 1.5s infinite ease-in-out!important;
}
@keyframes acs-pulse-ani {
  0% { opacity: 0.6; }
  50% { opacity: 1; }
  100% { opacity: 0.6; }
}
</style>
<?php }, 999 );

/* ═══════════════════════════════════════════════════
   8. SHORTCODE: [all_course_structure]
   ═══════════════════════════════════════════════════ */
add_shortcode( 'all_course_structure', function() {
    ob_start();
    acs_render_catalog();
    return ob_get_clean();
} );

/* ═══════════════════════════════════════════════════
   9. RENDER CATALOG (frontend)
   ═══════════════════════════════════════════════════ */
function acs_render_catalog() {
    global $wpdb;
    $table = $wpdb->prefix . ACS_TABLE;

    // Clear cache if debug or cache clear requested
    if ( isset($_GET['acs_debug']) || isset($_GET['cache_clear']) ) {
        $all_term_ids = $wpdb->get_col( "SELECT term_id FROM $wpdb->term_taxonomy WHERE taxonomy = 'allcoursestructure_cat'" );
        if ( ! empty( $all_term_ids ) ) {
            clean_term_cache( $all_term_ids, 'allcoursestructure_cat' );
        }
        delete_option( 'allcoursestructure_cat_children' );
        delete_option( 'acs_category_children' );
        if ( function_exists('wp_cache_flush') ) {
            wp_cache_flush();
        }
    }



    // Level 1: Programs (Top-level categories where parent = 0)
    $programs = get_terms( array(
        'taxonomy'   => 'allcoursestructure_cat',
        'hide_empty' => false,
        'parent'     => 0,
        'orderby'    => 'term_id',
        'order'      => 'ASC',
    ) );

    if ( is_wp_error($programs) || empty($programs) ) {
        echo '<p style="color:#888;padding:20px 0;">No pathways found. Please import the database structure using allcoursestructure-import.sql.</p>';
        return;
    }
    ?>
    <div class="acs-wrap">

      <!-- TOP NAV MENU BAR (PROGRAMS) -->
      <div class="acs-topnav">
        <div class="acs-topnav-brand">
          <div class="acs-brand-icon-box" style="background:#2563eb; padding:6px; border-radius:8px; display:inline-flex; align-items:center; justify-content:center;">
            <svg class="acs-brand-logo" viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" style="width:20px;height:20px;">
              <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/>
              <circle cx="9" cy="7" r="4"/>
              <rect x="15" y="4" width="8" height="6" rx="1"/>
            </svg>
          </div>
          Course Catalog Explorer
        </div>
        <div class="acs-topnav-tabs">
          <?php foreach ( $programs as $idx => $p ) : 
            $icon_svg = '';
            if ( stripos( $p->slug, 'instructor-led' ) !== false ) {
              $icon_svg = '<svg class="acs-tab-icon" viewBox="0 0 24 24" fill="currentColor" style="width:16px;height:16px;margin-right:6px;display:inline-block;vertical-align:middle;"><path d="M19 2H5c-1.1 0-2 .9-2 2v11c0 1.1.9 2 2 2h4l-3 3v1h12v-1l-3-3h4c1.1 0 2-.9 2-2V4c0-1.1-.9-2-2-2zm0 13H5V4h14v11zM7 6h10v2H7zm0 4h7v2H7z"/></svg>';
            } elseif ( stripos( $p->slug, 'self-pace' ) !== false ) {
              $icon_svg = '<svg class="acs-tab-icon" viewBox="0 0 24 24" fill="currentColor" style="width:16px;height:16px;margin-right:6px;display:inline-block;vertical-align:middle;"><path d="M20 18c1.1 0 2-.9 2-2V6c0-1.1-.9-2-2-2H4c-1.1 0-2 .9-2 2v10c0 1.1.9 2 2 2H0v2h24v-2h-4zM4 6h16v10H4V6z"/></svg>';
            }

            // Find child program name and slug (Level 2)
            $prog_name = '';
            $prog_slug = '';
            $sub_programs = get_terms( array(
              'taxonomy'   => 'allcoursestructure_cat',
              'hide_empty' => false,
              'parent'     => $p->term_id,
            ) );
            if ( ! is_wp_error( $sub_programs ) && ! empty( $sub_programs ) ) {
              $prog = $sub_programs[0];
              $prog_name = $prog->name;
              $prog_slug = $prog->slug;
            }
          ?>
            <button class="acs-topnav-tab <?php echo $idx === 0 ? 'active' : ''; ?>" 
                    data-slug="<?php echo esc_attr($p->slug); ?>" 
                    data-program-slug="<?php echo esc_attr($prog_slug); ?>" 
                    data-program-name="<?php echo esc_attr($prog_name); ?>" 
                    onclick="acsSwitchProgram('<?php echo esc_js($p->slug); ?>', this)">
              <?php echo $icon_svg; ?>
              <span><?php echo esc_html($p->name); ?></span>
            </button>
          <?php endforeach; ?>
        </div>
      </div>

      <!-- SEARCH BAR -->
      <div class="acs-search-bar">
        <div class="acs-search-wrap">
          <span class="acs-search-icon">&#128269;</span>
          <input type="text" id="acs-search" placeholder="Search courses, modules, or pathways..." oninput="acsFilter()"/>
        </div>
      </div>

      <div class="acs-layout">

        <!-- SIDEBAR -->
        <aside class="acs-sidebar">
          <div class="acs-sidebar-title-row">
            <span>STRUCTURE MAP</span><span>&#9783;</span>
          </div>
          <?php 
          foreach ( $programs as $p ) :
            // Get Level 2 categories for this Program
            $top_cats = get_terms( array( 'taxonomy' => 'allcoursestructure_cat', 'hide_empty' => false, 'parent' => $p->term_id, 'orderby' => 'term_id', 'order' => 'ASC' ) );
            if ( ! is_wp_error($top_cats) ) :
              foreach ( $top_cats as $top_cat ) :
                $mid_cats = get_terms( array( 'taxonomy' => 'allcoursestructure_cat', 'hide_empty' => false, 'parent' => $top_cat->term_id, 'orderby' => 'term_id', 'order' => 'ASC' ) );
                $has_mid  = ! is_wp_error($mid_cats) && ! empty($mid_cats);
                $sb_id    = 'acs-sb-' . $top_cat->slug;
              ?>
              <div class="acs-sb-cat" data-program="<?php echo esc_attr($p->slug); ?>" data-filter="<?php echo esc_attr($top_cat->slug); ?>" style="display:none;">
                <div class="acs-sb-header open" onclick="acsToggleSb(this,'<?php echo esc_js($sb_id); ?>')">
                  <span><?php echo esc_html($top_cat->name); ?></span>
                  <span class="acs-sb-chev">&#9660;</span>
                </div>
                <div class="acs-sb-items open" id="<?php echo esc_attr($sb_id); ?>">
                  <?php if ( $has_mid ) :
                    foreach ( $mid_cats as $mid_cat ) :
                      $sub_cats = get_terms( array( 'taxonomy' => 'allcoursestructure_cat', 'hide_empty' => false, 'parent' => $mid_cat->term_id, 'orderby' => 'term_id', 'order' => 'ASC' ) );
                      $has_sub  = ! is_wp_error($sub_cats) && ! empty($sub_cats);
                      $folder_svg = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="width:15px;height:15px;flex-shrink:0;color:#e63946;display:inline-block;vertical-align:middle;margin-right:6px;"><path d="M22 19a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h5l2 3h9a2 2 0 0 1 2 2z"/></svg>';
                  ?>
                    <div class="acs-sb-item" onclick="acsScrollTo('acs-grp-<?php echo esc_js($mid_cat->slug); ?>')">
                      <?php echo $folder_svg; ?><span><?php echo esc_html($mid_cat->name); ?></span>
                    </div>
                    <?php if ( $has_sub ) : foreach ( $sub_cats as $sub_cat ) : ?>
                    <div class="acs-sb-subitem" onclick="acsScrollTo('acs-grp-<?php echo esc_js($sub_cat->slug); ?>')">
                      <?php echo $folder_svg; ?><span><?php echo esc_html($sub_cat->name); ?></span>
                    </div>
                    <?php endforeach; endif;
                    endforeach;
                  else : 
                    $folder_svg = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="width:15px;height:15px;flex-shrink:0;color:#3b82f6;display:inline-block;vertical-align:middle;margin-right:6px;"><path d="M22 19a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h5l2 3h9a2 2 0 0 1 2 2z"/></svg>';
                  ?>
                    <div class="acs-sb-item" onclick="acsScrollTo('acs-grp-<?php echo esc_js($top_cat->slug); ?>')">
                      <?php echo $folder_svg; ?><span><?php echo esc_html($top_cat->name); ?></span>
                    </div>
                  <?php endif; ?>
                </div>
              </div>
              <?php endforeach;
            endif;
          endforeach; ?>
        </aside>

        <!-- MAIN CONTENT -->
        <main class="acs-content">
          <div class="acs-content-header">
            <h1 id="acs-program-title">Program Pathways</h1>
            <p id="acs-program-desc">Select a program path from the menu above to explore structured stages, certification options, and modules.</p>
          </div>
          <div id="acs-no-results" class="acs-no-results" style="display:none;">No courses match your search.</div>

          <?php 
          foreach ( $programs as $p ) :
            // Get Level 2 categories for this Program
            $top_cats = get_terms( array( 'taxonomy' => 'allcoursestructure_cat', 'hide_empty' => false, 'parent' => $p->term_id, 'orderby' => 'term_id', 'order' => 'ASC' ) );
            if ( ! is_wp_error($top_cats) ) :
              foreach ( $top_cats as $top_cat ) :
                $mid_cats = get_terms( array( 'taxonomy' => 'allcoursestructure_cat', 'hide_empty' => false, 'parent' => $top_cat->term_id, 'orderby' => 'term_id', 'order' => 'ASC' ) );
                $has_mid  = ! is_wp_error($mid_cats) && ! empty($mid_cats);
              ?>
              <div class="acs-cat-section" data-program="<?php echo esc_attr($p->slug); ?>" data-filter="<?php echo esc_attr($top_cat->slug); ?>" style="display:none;">
                <div class="acs-cat-title"><?php echo esc_html($top_cat->name); ?></div>

                <?php if ( $has_mid ) :
                  foreach ( $mid_cats as $mid_cat ) :
                    $sub_cats = get_terms( array( 'taxonomy' => 'allcoursestructure_cat', 'hide_empty' => false, 'parent' => $mid_cat->term_id, 'orderby' => 'term_id', 'order' => 'ASC' ) );
                    $has_sub  = ! is_wp_error($sub_cats) && ! empty($sub_cats);
                    $count    = acs_count_courses_in_cat( $mid_cat->term_id, $table );
                ?>
                <div class="acs-group" id="acs-grp-<?php echo esc_attr($mid_cat->slug); ?>">
                  <div class="acs-group-header open" onclick="acsToggleGroup(this)">
                    <div class="acs-group-left">
                      <h3><?php echo esc_html($mid_cat->name); ?></h3>
                      <span class="acs-count"><?php echo $count; ?> course<?php echo $count != 1 ? 's' : ''; ?></span>
                    </div>
                    <span class="acs-chev">&#9660;</span>
                  </div>
                  <div class="acs-group-body open">
                    <?php if ( $has_sub ) :
                      foreach ( $sub_cats as $sub_cat ) : ?>
                       <div class="acs-subgroup" id="acs-grp-<?php echo esc_attr($sub_cat->slug); ?>">
                         <div class="acs-subgroup-header open" onclick="acsToggleSubgroup(this)">
                           <div style="display:flex; align-items:center; gap:12px;">
                             <h4><?php echo esc_html($sub_cat->name); ?></h4>
                             <?php $sub_count = acs_count_courses_in_cat( $sub_cat->term_id, $table ); ?>
                             <span class="acs-count" style="background:#d0e8e5; color:#1a6b63;"><?php echo $sub_count; ?> course<?php echo $sub_count != 1 ? 's' : ''; ?></span>
                           </div>
                           <span class="acs-sub-chev">&#9660;</span>
                         </div>
                         <div class="acs-subgroup-body open">
                          <div class="acs-cards-grid">
                            <?php echo acs_render_cards( $sub_cat->term_id, $table ); ?>
                          </div>
                        </div>
                      </div>
                    <?php endforeach;
                    else : ?>
                      <div class="acs-cards-grid">
                        <?php echo acs_render_cards( $mid_cat->term_id, $table ); ?>
                      </div>
                    <?php endif; ?>
                  </div>
                </div>
                <?php endforeach;
                else :
                  $count = acs_count_courses_in_cat( $top_cat->term_id, $table ); ?>
                <div class="acs-group" id="acs-grp-<?php echo esc_attr($top_cat->slug); ?>">
                  <div class="acs-group-header open" onclick="acsToggleGroup(this)">
                    <div class="acs-group-left">
                      <h3><?php echo esc_html($top_cat->name); ?></h3>
                      <span class="acs-count"><?php echo $count; ?> course<?php echo $count != 1 ? 's' : ''; ?></span>
                    </div>
                    <span class="acs-chev">&#9660;</span>
                  </div>
                  <div class="acs-group-body open">
                    <div class="acs-cards-grid">
                      <?php echo acs_render_cards( $top_cat->term_id, $table ); ?>
                    </div>
                  </div>
                </div>
                <?php endif; ?>
              </div>
            <?php endforeach;
            else :
              $count = acs_count_courses_in_cat( $top_cat->term_id, $table ); ?>
            <div class="acs-group" id="acs-grp-<?php echo esc_attr($top_cat->slug); ?>">
              <div class="acs-group-header open" onclick="acsToggleGroup(this)">
                <div class="acs-group-left">
                  <h3><?php echo esc_html($top_cat->name); ?></h3>
                  <span class="acs-count"><?php echo $count; ?> course<?php echo $count != 1 ? 's' : ''; ?></span>
                </div>
                <span class="acs-chev">&#9660;</span>
              </div>
              <div class="acs-group-body open">
                <div class="acs-cards-grid">
                  <?php echo acs_render_cards( $top_cat->term_id, $table ); ?>
                </div>
              </div>
            </div>
            <?php endif; ?>
          <?php endforeach; ?>
        </main>
      </div>
      
      <!-- SIDE DRAWER OVERLAY -->
      <div id="acs-drawer-overlay" class="acs-drawer-overlay" onclick="acsCloseDrawer()">
        <div id="acs-drawer" class="acs-drawer" onclick="event.stopPropagation()">
          <button class="acs-drawer-close" onclick="acsCloseDrawer()" aria-label="Close Preview">&times;</button>
          <div id="acs-drawer-body" class="acs-drawer-body"></div>
          <div class="acs-drawer-footer">
            <a id="acs-drawer-btn" href="#" class="acs-drawer-btn" target="_blank">Start Learning</a>
          </div>
        </div>
      </div>
      
      <script>
        var acs_ajax_url = "<?php echo esc_url( admin_url('admin-ajax.php') ); ?>";
      </script>
    </div>
    <?php
}

/* Count courses recursively including child categories */
function acs_count_courses_in_cat( $cat_id, $table ) {
    global $wpdb;
    $term_ids = get_term_children( $cat_id, 'allcoursestructure_cat' );
    if ( is_wp_error( $term_ids ) ) {
        $term_ids = array();
    }
    $term_ids[] = (int) $cat_id;
    
    $in_placeholder = implode( ',', array_fill( 0, count( $term_ids ), '%d' ) );
    $query = $wpdb->prepare( 
        "SELECT COUNT(*) FROM $table WHERE category_id IN ($in_placeholder) AND is_hidden != 1", 
        $term_ids 
    );
    return (int) $wpdb->get_var( $query );
}

/* Render course cards */
function acs_render_cards( $cat_id, $table ) {
    global $wpdb;
    $courses = $wpdb->get_results( $wpdb->prepare(
        "SELECT * FROM $table WHERE category_id = %d AND is_hidden != 1 ORDER BY sort_order ASC, id ASC", $cat_id
    ) );
    if ( empty($courses) ) return '<p class="acs-empty">No courses in this category yet.</p>';
    $html = '';
    foreach ( $courses as $c ) {
        $name = esc_attr( strtolower( $c->course_name ) );
        $learndash_course_id = isset($c->learndash_course_id) ? intval($c->learndash_course_id) : 0;
        
        // Fallback: URL is numeric
        if ( ! $learndash_course_id && is_numeric( trim( $c->course_url ) ) ) {
            $learndash_course_id = intval(trim($c->course_url));
        }

        if ( $c->is_hidden == 2 ) {
            $html .= '<a class="acs-card acs-closed" href="#" style="opacity:0.65; cursor:not-allowed;" data-name="' . $name . '" onclick="return false;">';
            $html .= '<h4>' . esc_html($c->course_name) . '</h4>';
            $html .= '<span class="acs-card-link" style="color:#777;">Closed</span>';
            $html .= '</a>';
        } else {
            $html .= '<a class="acs-card acs-drawer-trigger" href="#" data-course-id="' . $learndash_course_id . '" data-name="' . $name . '">';
            $html .= '<h4>' . esc_html($c->course_name) . '</h4>';
            $html .= '<span class="acs-card-link">Explore Highlights &#8594;</span>';
            $html .= '</a>';
        }
    }
    return $html;
}
