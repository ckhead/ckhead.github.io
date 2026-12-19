---
title: "Research Advice"
permalink: /research-advice/
excerpt: "Keith Head's collected advice on doing research, and blog posts on R and data.table"
author_profile: true
---

## Collected Advice on Doing Research
{: .work-heading}

<div class="article" markdown="1">

- [Suggestions for better Beamer presentations](/research-advice/better-beamer-presentations/)
- [The 10 Commandments for Regression Tables](/research-advice/regression-tables/)
- [The 10 Commandments for Figures](/research-advice/figures/)
- [The introduction “formula”](/research-advice/formula/) (adapted from advice John Ries and I received from Jim Brander)
- [Claudia Sahm’s introduction outline (and other writing advice)](https://macromomblog.com/2019/09/29/we-need-to-talk-more/)
- I use Bibtex for references. It is pretty helpful but it is a pain to conform to certain Journal styles. Here are links to bst files for [AEA journals](http://www.aeaweb.org/templates/latex_templates.zip), [my own crude adaptation for REStat](/files/research-advice/myrestat.bst) (only works for types “article” and “unpublished”) and [for several other economics journals](https://www.ctan.org/tex-archive/biblio/bibtex/contrib/economic) (old files).
- [How to do empirical economics](https://www.redalyc.org/pdf/173/17330202.pdf): a panel discussion led by Francis Kramarz and featuring advocacy of the “treatment effects” approach (rather than structural methods) from Angrist and a nuanced argument for more theory-based methods from J.M. Robin: “Science is about understanding facts and mechanisms. Mathematics is not a science because there are no mathematical facts. Economics is about establishing and explaining economic facts… Economics is thus not different from physics. Physics has a huge capacity for controlling experiments but not always. Astrophysics, for example, must deduce mechanisms from sometimes very indirect observation. Like astrophysics, economics is a social science with little capacity for controlling experiments.”
- [How do I write a scientific paper?](https://www.scidev.net/global/practical-guides/how-do-i-write-a-scientific-paper/) (Almost all of this advice applies to economics papers as well)
- [Don Davis on picking a research topic.](http://www.columbia.edu/~drd28/Thesis%20Research.pdf) I particularly like the following advice Don gives: “…you would like to have your empirical work *place some intellectual capital on the line*. What views of the world will we affirm or abandon (strengthen or weaken) on the basis of your empirical work? If you do not have an answer to this, then the empirical work will not be very exciting.” (italics added)
- [Things I hate.](/research-advice/things-i-hate/)

</div>

## Blog
{: .work-heading}

<!-- Lists every page in _pages/blog/, newest first. Posts open in a new window. -->
<ul class="blog-list">
{% assign posts = site.pages | where: "section", "blog" | sort: "posted" | reverse %}
{% for post in posts %}  <li class="pub"><span class="pub__title"><a href="{{ post.url }}" target="_blank" rel="noopener">{{ post.title }}</a></span><span class="pub__meta">{{ post.posted | date: "%B %-d, %Y" }}</span></li>
{% endfor %}</ul>
