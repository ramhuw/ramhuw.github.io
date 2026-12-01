function hfun_bar(vname)
    val = Meta.parse(vname[1])
    return round(sqrt(val), digits=2)
end

function hfun_m1fill(vname)
    var = vname[1]
    return pagevar("index", var)
end

function lx_baz(com, _)
    # keep this first line
    brace_content = Franklin.content(com.braces[1]) # input string
    # do whatever you want here
    return uppercase(brace_content)
end

# Page title: the page's `title` var; if that page hasn't been processed yet
# in this build, read it straight from the source file (`@def title = ...`,
# a `title = ...` line in a +++ block, or else the first `# heading`).
function _title(rpath)
    rpath == "index" && return "Home"
    t = pagevar(rpath, :title)
    t !== nothing && return t
    f = joinpath(Franklin.path(:folder), rpath * ".md")
    if isfile(f)
        for line in eachline(f)
            m = match(r"^\s*(?:@def\s+)?title\s*=\s*\"(.*)\"", line)
            m !== nothing && return m[1]
        end
        for line in eachline(f)
            m = match(r"^#\s+(.+)$", line)
            m !== nothing && return strip(m[1])
        end
    end
    return basename(rpath)
end

function _url(rpath)
    d, n = dirname(rpath), basename(rpath)
    p = n == "index" ? d : rpath
    isempty(p) ? "/" : "/$p/"
end

# keep only the `order` entries whose .md file still exists
_existing(dir, names) = [String(n) for n in names if isfile(joinpath(Franklin.path(:folder), dir, "$n.md"))]

_parent(dir) = isempty(dir) ? "index" : "$dir/index"

function hfun_pagenav(params=String[])
    cls = isempty(params) ? "pagenav" : "pagenav " * join(params, " ")
    rpath = splitext(locvar("fd_rpath"))[1]          # e.g. "notes/cft/local-cft"
    dir, name = dirname(rpath), basename(rpath)

    # a section index points up to the section above it
    if name == "index"
        isempty(dir) && return ""                     # site root: no nav
        dir = dirname(dir)
        up = _parent(dir)
        return """<nav class="$cls"><span></span>
          <a class="up" rel="up" href="$(_url(up))">↑ $(_title(up))</a><span></span></nav>"""
    end

    up = _parent(dir)
    order = _existing(dir, something(pagevar(up, :order), String[]))
    i = findfirst(==(name), order)

    link(k, cls, txt) = """<a class="$cls" rel="$cls" href="$(_url(k))">$txt</a>"""
    prev = (i !== nothing && i > 1) ? link("$dir/$(order[i-1])", "prev", "← $(_title("$dir/$(order[i-1])"))") : "<span></span>"
    next = (i !== nothing && i < length(order)) ? link("$dir/$(order[i+1])", "next", "$(_title("$dir/$(order[i+1])")) →") : "<span></span>"
    upl = link(up, "up", "↑ $(_title(up))")

    return """<nav class="$cls">$prev$upl$next</nav>"""
end

# ---------------------------------------------------------------------
# Topic listing for section pages (math/, physics/, cs/)
#
#   {{topics}}     every sub-folder with an index.md, first 3 articles each
#   {{topics 5}}   same, first 5 articles each
#
# Topics are listed in the section's own `order` (if set), otherwise
# alphabetically. Articles inside a topic follow that topic's `order`,
# falling back to the .md files in the folder sorted by name.
# ---------------------------------------------------------------------

_src(rel...) = joinpath(Franklin.path(:folder), rel...)

function _children(dir)
    ord = pagevar("$dir/index", :order)
    ord !== nothing && return _existing(dir, ord)
    names = [splitext(f)[1] for f in readdir(_src(dir)) if endswith(f, ".md") && f != "index.md"]
    return sort(names)
end

function _subtopics(dir)
    found = sort([d for d in readdir(_src(dir)) if isfile(_src(dir, d, "index.md"))])
    ord = pagevar("$dir/index", :order)
    ord === nothing && return found
    return vcat([d for d in ord if d in found], [d for d in found if !(d in ord)])
end

function hfun_topics(params=String[])
    n = isempty(params) ? 3 : parse(Int, params[1])
    dir = dirname(splitext(locvar("fd_rpath"))[1])
    io = IOBuffer()
    write(io, """<div class="topics">""")
    for t in _subtopics(dir)
        tdir = "$dir/$t"
        tindex = "$tdir/index"
        arts = _children(tdir)
        write(io, """<section class="topic"><h2><a href="$(_url(tindex))">$(_title(tindex))</a></h2>""")
        if isempty(arts)
            write(io, """<p class="topic-empty">Coming soon.</p>""")
        else
            write(io, "<ol>")
            for a in first(arts, n)
                write(io, """<li><a href="$(_url("$tdir/$a"))">$(_title("$tdir/$a"))</a></li>""")
            end
            write(io, "</ol>")
            rest = length(arts) - n
            more = rest > 0 ? "$rest more →" : "Contents →"
            write(io, """<a class="more" href="$(_url(tindex))">$more</a>""")
        end
        write(io, "</section>")
    end
    write(io, "</div>")
    return String(take!(io))
end

# Numbered list of the articles in the current topic, in `order`.
#   {{chapters}}
function hfun_chapters()
    dir = dirname(splitext(locvar("fd_rpath"))[1])
    items = ["""<li><a href="$(_url("$dir/$a"))">$(_title("$dir/$a"))</a></li>""" for a in _children(dir)]
    return "<ol class=\"chapters\">" * join(items) * "</ol>"
end
