---
layout: page-fullwidth
title: "Voice of the Fathers"
permalink: "/fathers/"
body_class: fathers-page
header: false
---

<!-- Voice of the Fathers section home: author cards, like the original
     voice-of-the-fathers site. Add authors in _authors/ (with a
     `portrait:` referencing assets/images/) and books in
     _books/<author-slug>/<title>.md. -->

<div class="author-cards">
	{% for author in site.authors %}
	{% assign author_books = site.books | where: "author", author.title %}
	<a class="author-card" href="{{ author.url | prepend: site.baseurl }}">
		{% if author.portrait %}
		<img class="author-card-image" src="{{ '/assets/images/' | append: author.portrait | prepend: site.baseurl }}" alt="Portrait of {{ author.title }}">
		{% endif %}
		<div class="author-card-body">
			<h2>{{ author.title }}</h2>
			<p>{{ author_books | size }} {% if author_books.size == 1 %}book{% else %}books{% endif %}</p>
		</div>
	</a>
	{% endfor %}
</div><!-- /.author-cards -->
