---
layout: page
title: Tags
permalink: /tags/
---

{%- assign tags = site.tags | sort -%}
{%- if tags.size == 0 -%}
<p class="post-meta">No tags yet.</p>
{%- else -%}
<ul class="tag-list tag-index">
  {%- for tag in tags -%}
  <li><a class="tag" href="#{{ tag[0] | slugify }}">{{ tag[0] }} <span class="tag-count">{{ tag[1].size }}</span></a></li>
  {%- endfor -%}
</ul>

{%- for tag in tags -%}
<h2 id="{{ tag[0] | slugify }}" class="post-list-heading">{{ tag[0] }}</h2>
{%- assign tag_posts = tag[1] -%}
{%- include post-list.html posts=tag_posts -%}
{%- endfor -%}
{%- endif -%}
