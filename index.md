---
layout: default
title: Maxwell Tan
---

# My Portfolio

Hey there! My name is Maxwell, and I'm an undergrad at UChicago studying Physics & Computer Science. I have experience in both software and hardware, and I'm excited to apply my skills to quantum science, aerospace, and robotics in the long-term.

Here are some of my current + past projects:

## Projects

<div class="filters">
  <label class="filter-group">Type
    <select data-filter="type">
      <option value="all">All</option>
      <option value="hardware">Hardware</option>
      <option value="software">Software</option>
    </select>
  </label>
  <label class="filter-group">Status
    <select data-filter="status">
      <option value="all">All</option>
      <option value="current">Ongoing</option>
      <option value="past">Past</option>
    </select>
  </label>
  <label class="filter-group">Sort by
    <select data-filter="sort">
      <option value="rel-desc" selected>Relevance: most relevant first</option>
      <option value="date-desc">Date: newest first</option>
      <option value="date-asc">Date: oldest first</option>
      <option value="diff-desc">Difficulty: hardest first</option>
      <option value="diff-asc">Difficulty: easiest first</option>
    </select>
  </label>
</div>

<div class="project-grid">
{% assign projects = site.pages | where_exp: "p", "p.layout == 'project'" | sort: "date" | reverse %}
{% for project in projects %}
  {% comment %} Cover = first image (by filename, e.g. 01-...) in assets/projects/<project-name>/ {% endcomment %}
  {% assign cover = nil %}
  {% assign cprefix = "/assets/projects/" | append: project.name | remove: ".md" | append: "/" %}
  {% assign cfiles = site.static_files | where_exp: "f", "f.path contains cprefix" | sort: "path" %}
  {% for f in cfiles %}{% if "|.jpg|.jpeg|.png|.gif|.webp|.svg|.avif|" contains f.extname %}{% unless cover %}{% assign cover = f.path %}{% endunless %}{% endif %}{% endfor %}
  {% assign types = project.type | join: "," | downcase | split: "," | join: " " %}
  <a class="project-card" href="{{ project.url | relative_url }}" data-types="{{ types }}" data-status="{{ project.status | downcase }}" data-date="{{ project.date | date: '%s' }}" data-difficulty="{{ project.difficulty }}" data-relevance="{{ project.relevance }}">
    {% if cover %}<img src="{{ cover | relative_url }}" alt="{{ project.title }}">{% endif %}
    <div class="card-body">
      <h3>{{ project.title }}</h3>
      {% if project.status %}<span class="status-badge status-{{ project.status | downcase }}">{% if project.status == "current" %}Ongoing{% else %}{{ project.status | capitalize }}{% endif %} Project</span>{% endif %}
      <div class="card-meta">
        {% if project.date %}<span class="card-date">{{ project.date | date: "%B %Y" }}</span>{% endif %}
        {% include difficulty.html value=project.difficulty %}
      </div>
      {% if project.summary %}<p>{{ project.summary }}</p>{% endif %}
      {% include project-tags.html type=project.type skills=project.skills %}
    </div>
  </a>
{% endfor %}
</div>
<p id="no-results" style="display:none">No projects match these filters.</p>

<script>
(function () {
  var sel = { type: 'all', status: 'all', sort: 'rel-desc' };
  var grid = document.querySelector('.project-grid');
  var cards = Array.prototype.slice.call(grid.querySelectorAll('.project-card'));
  // value used for sorting; projects missing it always sort last
  function key(c, field) {
    var v = parseFloat(c.dataset[field]);
    return isNaN(v) ? null : v;
  }
  function sortCards() {
    var parts = sel.sort.split('-');
    var field = { date: 'date', diff: 'difficulty', rel: 'relevance' }[parts[0]];
    var dir = parts[1] === 'asc' ? 1 : -1;
    cards.sort(function (a, b) {
      var x = key(a, field), y = key(b, field);
      if (x === null && y === null) return 0;
      if (x === null) return 1;
      if (y === null) return -1;
      return (x - y) * dir;
    });
    cards.forEach(function (c) { grid.appendChild(c); });
  }
  function apply() {
    sortCards();
    var shown = 0;
    cards.forEach(function (c) {
      var okType = sel.type === 'all' || c.dataset.types.split(' ').indexOf(sel.type) !== -1;
      var okStatus = sel.status === 'all' || c.dataset.status === sel.status;
      var show = okType && okStatus;
      c.style.display = show ? '' : 'none';
      if (show) shown++;
    });
    document.getElementById('no-results').style.display = shown ? 'none' : '';
  }
  document.querySelectorAll('.filters select').forEach(function (el) {
    el.addEventListener('change', function () {
      sel[el.dataset.filter] = el.value;
      apply();
    });
  });
  // Apply the starting selections (default sort = relevance) on page load
  document.querySelectorAll('.filters select').forEach(function (el) { sel[el.dataset.filter] = el.value; });
  apply();
})();
</script>
