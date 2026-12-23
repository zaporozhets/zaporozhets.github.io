---
layout: page
title: Projects
permalink: /projects/
---

{%- assign projects = site.projects | sort: "order" -%}
<ul class="project-list">
  {%- for project in projects -%}
  {%- assign n = site.posts | where: "project", project.slug | size -%}
  <li>
    <h3><a class="post-link" href="{{ project.url | relative_url }}">{{ project.title | escape }}</a></h3>
    <p class="post-meta">
      {%- if project.status -%}{{ project.status }} • {% endif -%}
      {{ n }} post{% if n != 1 %}s{% endif %}
    </p>
    {%- if project.summary -%}<p>{{ project.summary }}</p>{%- endif -%}
  </li>
  {%- endfor -%}
</ul>
