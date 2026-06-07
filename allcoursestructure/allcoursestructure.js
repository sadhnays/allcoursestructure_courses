/* All Course Structure Plugin — Frontend JS */
function acsToggleGroup(h){h.classList.toggle('open');h.nextElementSibling.classList.toggle('open');}
function acsToggleSubgroup(h){h.classList.toggle('open');h.nextElementSibling.classList.toggle('open');}
function acsToggleSb(h,id){h.classList.toggle('open');var e=document.getElementById(id);if(e)e.classList.toggle('open');}
function acsScrollTo(id){
  var el=document.getElementById(id);if(!el)return;
  if(el.classList.contains('acs-subgroup')){
    var sgh=el.querySelector('.acs-subgroup-header');
    var sgb=el.querySelector('.acs-subgroup-body');
    if(sgh&&!sgh.classList.contains('open'))sgh.classList.add('open');
    if(sgb&&!sgb.classList.contains('open'))sgb.classList.add('open');
    var pg=el.closest('.acs-group');
    if(pg){
      var pgh=pg.querySelector('.acs-group-header');
      var pgb=pg.querySelector('.acs-group-body');
      if(pgh&&!pgh.classList.contains('open'))pgh.classList.add('open');
      if(pgb&&!pgb.classList.contains('open'))pgb.classList.add('open');
    }
  }else if(el.classList.contains('acs-group')){
    var gh=el.querySelector('.acs-group-header');
    var gb=el.querySelector('.acs-group-body');
    if(gh&&!gh.classList.contains('open'))gh.classList.add('open');
    if(gb&&!gb.classList.contains('open'))gb.classList.add('open');
  }
  el.scrollIntoView({behavior:'smooth',block:'start'});
}
var acsActiveProgram = '';
var acsActiveFilter = 'all';function acsSwitchProgram(slug, tab) {
  acsActiveProgram = slug;
  
  // 1. Toggle active state on top navigation tab buttons
  document.querySelectorAll('.acs-topnav-tab').forEach(function(t) {
    t.classList.remove('active');
  });
  if (tab) tab.classList.add('active');

  // 2. Filter sidebar categories
  document.querySelectorAll('.acs-sb-cat').forEach(function(cat) {
    var prog = cat.getAttribute('data-program');
    cat.style.display = (prog === acsActiveProgram) ? '' : 'none';
  });

  // 3. Filter content sections
  document.querySelectorAll('.acs-cat-section').forEach(function(sec) {
    var prog = sec.getAttribute('data-program');
    sec.style.display = (prog === acsActiveProgram) ? '' : 'none';
  });

  // 4. Update the page title and description dynamically based on the program!
  var programTitleEl = document.getElementById('acs-program-title');
  var programDescEl = document.getElementById('acs-program-desc');
  if (programTitleEl && tab) {
    programTitleEl.innerText = tab.innerText.trim();
  }
  if (programDescEl && tab) {
    var progSlug = tab.getAttribute('data-slug') || '';
    if (progSlug.indexOf('instructor-led') !== -1) {
      programDescEl.innerText = 'Instructor-led online training, bootcamps, and professional certifications in AI, Data Science, and Machine Learning.';
    } else if (progSlug.indexOf('self-pace') !== -1) {
      programDescEl.innerText = 'Self-paced pathways and hybrid series to master LLM foundations, agentic AI, advanced RAG systems, and data pipelines.';
    } else {
      programDescEl.innerText = 'Explore step-by-step pathways to master LLM prompting, agentic frameworks, and production systems.';
    }
  }

  // 5. Reset search input
  var searchInput = document.getElementById('acs-search');
  if (searchInput) searchInput.value = '';

  // 6. Apply standard search filtering inside the active program
  acsApplyFilters();
}

function acsFilter() {
  acsApplyFilters();
}

function acsApplyFilters() {
  var q = (document.getElementById('acs-search').value || '').toLowerCase().trim();
  var any = false;
  
  // Filter cards
  document.querySelectorAll('.acs-card').forEach(function(card) {
    var name = (card.dataset.name || '').toLowerCase();
    var sec = card.closest('.acs-cat-section');
    
    var cardProgram = sec ? sec.getAttribute('data-program') : '';
    var matchProgram = (cardProgram === acsActiveProgram);
    
    var show = matchProgram && (!q || name.indexOf(q) !== -1);
    card.classList.toggle('acs-hidden', !show);
    if (show) any = true;
  });
  
  // Filter groups
  document.querySelectorAll('.acs-group').forEach(function(g) {
    g.style.display = g.querySelectorAll('.acs-card:not(.acs-hidden)').length > 0 ? '' : 'none';
  });
  
  // Filter subgroups
  document.querySelectorAll('.acs-subgroup').forEach(function(sg) {
    sg.style.display = sg.querySelectorAll('.acs-card:not(.acs-hidden)').length > 0 ? '' : 'none';
  });
  
  // Filter sections
  document.querySelectorAll('.acs-cat-section').forEach(function(s) {
    var cardProgram = s.getAttribute('data-program');
    var matchProgram = (cardProgram === acsActiveProgram);
    var hasVisibleGroups = s.querySelectorAll('.acs-group:not([style*="display: none"])').length > 0;
    s.style.display = (matchProgram && hasVisibleGroups) ? '' : 'none';
  });
  
  // Show no-results if nothing matches
  var nr = document.getElementById('acs-no-results');
  if (nr) {
    nr.style.display = any ? 'none' : 'block';
  }
}

/* ── Full Screen Course Overview Drawer ── */
function acsOpenDrawer(courseId) {
  var overlay = document.getElementById('acs-drawer-overlay');
  var body = document.getElementById('acs-drawer-body');
  var btn = document.getElementById('acs-drawer-btn');
  
  if (!overlay || !body) return;
  
  overlay.classList.add('acs-active');
  document.body.style.overflow = 'hidden';
  
  if (!courseId || courseId === '0') {
    body.style.padding = '44px 32px';
    body.style.height = 'calc(100% - 80px)';
    body.style.overflow = 'auto';
    body.innerHTML = '<h2>Not Found</h2><p>Course content not found.</p>';
    if (btn) btn.style.display = 'none';
    return;
  }
  
  body.style.padding = '0';
  body.style.height = 'calc(100% - 80px)';
  body.style.overflow = 'hidden';
  
  if (btn) btn.style.display = 'none';
  
  body.innerHTML = '<div class="acs-skeleton-loader" style="padding: 44px 32px;">' +
    '<div class="acs-skeleton-title"></div>' +
    '<div class="acs-skeleton-line" style="width:100%;"></div>' +
    '<div class="acs-skeleton-line" style="width:92%;"></div>' +
    '<div class="acs-skeleton-line" style="width:96%;"></div>' +
    '<div class="acs-skeleton-line" style="width:65%;"></div>' +
    '<div class="acs-skeleton-line" style="width:85%; margin-top:20px;"></div>' +
    '<div class="acs-skeleton-line" style="width:80%;"></div>' +
    '<div class="acs-skeleton-line" style="width:45%;"></div>' +
    '</div>';
    
  var params = new URLSearchParams();
  params.append('action', 'acs_get_course_overview');
  params.append('course_id', courseId);
  
  fetch(acs_ajax_url, {
    method: 'POST',
    headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
    body: params
  })
  .then(function(res) { return res.json(); })
  .then(function(res) {
    if (res.success && res.data) {
      var docHtml = res.data.html;
      if (docHtml.indexOf('<html') === -1 && docHtml.indexOf('<body') === -1) {
        docHtml = '<!DOCTYPE html><html><head>' +
                  '<meta charset="UTF-8">' +
                  '<link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">' +
                  '<style>' +
                  'body { font-family: "Outfit", -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; color: #334155; line-height: 1.65; padding: 44px 32px; margin: 0; font-size: 15px; }' +
                  'h2, h3, h4 { color: #0f172a; margin-top: 0; margin-bottom: 20px; font-weight: 800; line-height: 1.25; }' +
                  'h2 { font-size: 24px; } h3 { font-size: 20px; } h4 { font-size: 16px; }' +
                  'p { margin-bottom: 16px; }' +
                  'ul, ol { margin-bottom: 20px; padding-left: 20px; }' +
                  'li { margin-bottom: 8px; }' +
                  '</style></head><body>' +
                  '<h2>' + res.data.title + '</h2>' +
                  docHtml + '</body></html>';
      }
      
      body.innerHTML = '<iframe id="acs-drawer-iframe" style="width:100%; height:100%; border:none; margin:0; padding:0; display:block;"></iframe>';
      var iframe = document.getElementById('acs-drawer-iframe');
      if (iframe) {
        iframe.srcdoc = docHtml;
      }
      
      if (btn) {
        btn.setAttribute('href', res.data.permalink);
        btn.style.display = 'block';
      }
    } else {
      body.innerHTML = '<div style="padding: 44px 32px;"><h2>Error</h2><p>Could not load course overview. Please try again later.</p></div>';
    }
  })
  .catch(function(err) {
    body.innerHTML = '<div style="padding: 44px 32px;"><h2>Error</h2><p>An error occurred while loading the course content.</p></div>';
  });
}

function acsCloseDrawer() {
  var overlay = document.getElementById('acs-drawer-overlay');
  if (overlay) {
    overlay.classList.remove('acs-active');
  }
  document.body.style.overflow = '';
}

// Event Delegation for card clicks
document.addEventListener('click', function(event) {
  var trigger = event.target.closest('.acs-drawer-trigger');
  if (trigger) {
    event.preventDefault();
    var courseId = trigger.getAttribute('data-course-id');
    acsOpenDrawer(courseId);
  }
});

// Dismiss drawer on Escape
document.addEventListener('keydown', function(event) {
  if (event.key === 'Escape') {
    acsCloseDrawer();
  }
});

// Initialize default program on load
document.addEventListener('DOMContentLoaded', function() {
  var firstTab = document.querySelector('.acs-topnav-tab');
  if (firstTab) {
    var slug = firstTab.getAttribute('data-slug');
    acsSwitchProgram(slug, firstTab);
  }
});
