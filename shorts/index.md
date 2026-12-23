---
layout: page-fullwidth
title: 'Bible Shorts'
permalink: '/shorts/'
body_class: shorts-page
header: false
---

<!-- Bible Shorts section home: story cards with image thumbnails
     (imported from ~/code/blaise). Stories are Jekyll posts in _posts/;
     each card image derives from the post's path, as on blaise. -->

<div class="author-cards">
	{% for post in site.posts %}
	{% assign image_name = post.path | remove: "_posts/" | remove: ".md" | append: ".jpg" %}
	{% assign image_path = "/assets/images/" | append: image_name %}
	{% assign image_file = site.static_files | where: "path", image_path | first %}
	<a class="author-card" href="{{ post.url | prepend: site.baseurl }}">
		{% if image_file %}
		<img class="author-card-image" src="{{ image_file.path }}" alt="Image for: {{ post.title | escape }}">
		{% endif %}
		<div class="author-card-body">
			<h2>{{ post.title }}</h2>
			<p>{% if post.teaser %}{{ post.teaser }}{% else %}{{ post.excerpt | strip_html | truncate: 120 }}{% endif %}</p>
		</div>
	</a>
	{% endfor %}
</div><!-- /.author-cards -->

{% include _reftagger.html %}
