<!--
Add here global page variables to use throughout your website.
-->
+++
title = "Hechi's Blog"
author = "Hechi Zhang"
mintoclevel = 2
hasmath = true
hascode = true
pre-render = true

# uncomment and adjust the following line if the expected base URL of your website is something like [www.thebase.com/yourproject/]

# please do read the docs on deployment to avoid common issues: <https://franklinjl.org/workflow/deploy/#deploying_your_website>

prepath = ""

# Add here files or directories that should be ignored by Franklin, otherwise

# these files might be copied and, if markdown, processed by Franklin which

# you might not want. Indicate directories by ending the name with a `/`

# Base files such as LICENSE.md and README.md are ignored by default

ignore = ["node_modules/", "dev.jl"]

# RSS (the website_{title, descr, url} must be defined to get RSS)

generate_rss = true
website_title = "Hechi's Blog"
website_descr = "Writing of a math person"
website_url   = "<https://ramhuw.github.io/>"
+++

<!--
Add here global latex commands to use throughout your pages.
-->
\newcommand{\R}{\mathbb R}
\newcommand{\C}{\mathbb C}
\newcommand{\scal}[1]{\langle #1 \rangle}
\newcommand{\dd}{\mathrm d}
\newcommand{\ee}{\mathrm e}
\newcommand{\ii}{\mathrm i}
\newcommand{\GL}{\mathrm{GL}}
\newcommand{\M}{\mathrm{M}}
\newcommand{\cO}{\mathcal{O}}
\newcommand{\Gal}{\mathrm{Gal}}

\newcommand{\cH}{\mathcal{H}}

\newcommand{\figcap}[2]{

~~~
<figure>
  <img src="!#1" alt="figure">
  <figcaption>!#2</figcaption>
</figure>
~~~

}

\newenvironment{theorem}{

  ~~~
  <div class="thm theorem">~~~}{~~~</div>
  ~~~

  }
\newenvironment{lemma}{

  ~~~
  <div class="thm lemma">~~~}{~~~</div>
  ~~~

  }
\newenvironment{proposition}{

  ~~~
  <div class="thm proposition">~~~}{~~~</div>
  ~~~

  }
\newenvironment{corollary}{

  ~~~
  <div class="thm corollary">~~~}{~~~</div>
  ~~~

  }
\newenvironment{definition}{

  ~~~
  <div class="thm definition">~~~}{~~~</div>
  ~~~

  }
\newenvironment{remark}{

  ~~~
  <div class="thm remark">~~~}{~~~</div>
  ~~~
  
  }
\newenvironment{proof}{

  ~~~
  <div class="proof">
  ~~~

  }{~~~</div>~~~}
\newenvironment{example}{

  ~~~
  <div class="thm example">
  ~~~

  }{~~~</div>~~~}

\newcommand{\thmlabel}[1]{~~~<span class="thmlabel" id="!#1"></span>~~~}
\newcommand{\thmref}[1]{~~~<a class="thmref" href="#!#1">??</a>~~~}
