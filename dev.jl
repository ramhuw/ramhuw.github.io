# Dev server that keeps `order` lists and cross-page links in sync.
#
#   julia --project=. dev.jl
#
# Runs Franklin's `serve()` as usual, plus a watcher that checks the source
# tree every second. When a page is added, deleted or renamed, when an
# index.md is edited, or when a page's title changes, it:
#
#   1. cleans every `order = [...]` list: drops entries whose file/folder is
#      gone and appends new pages at the end;
#   2. removes the built output of deleted pages from __site/;
#   3. touches utils.jl, which makes Franklin do a full pass, so the section
#      pages ({{topics}}, {{chapters}}) and prev/next links are rebuilt too.
#      (Touching utils.jl does not change any page's "Last modified" date.)

using Franklin

const ROOT = @__DIR__
const SITE = joinpath(ROOT, "__site")
const ORDER_RX = r"^(\s*(?:@def\s+)?order\s*=\s*)\[(.*)\]\s*$"
const TITLE_RX = r"^\s*(?:@def\s+)?title\s*=\s*\"(.*)\""

skipdir(d) = startswith(d, "_") || startswith(d, ".") || d in ("node_modules", "libs")

"All page sources as relative paths without .md, e.g. \"math/foo/index\"."
function pages()
    out = String[]
    for (dir, dirs, files) in walkdir(ROOT)
        filter!(!skipdir, dirs)
        for f in files
            endswith(f, ".md") || continue
            rel = relpath(joinpath(dir, f), ROOT)
            push!(out, replace(splitext(rel)[1], '\\' => '/'))
        end
    end
    return sort(out)
end

function title_of(rp)
    for line in eachline(joinpath(ROOT, rp * ".md"))
        m = match(TITLE_RX, line)
        m !== nothing && return m[1]
    end
    return ""
end

"What a directory's `order` may contain: its pages, or else its sub-topics."
function candidates(dir)
    full = joinpath(ROOT, dir)
    pgs = sort([splitext(f)[1] for f in readdir(full) if endswith(f, ".md") && f != "index.md"])
    !isempty(pgs) && return pgs
    return sort([d for d in readdir(full) if !skipdir(d) && isfile(joinpath(full, d, "index.md"))])
end

valid(dir, n) = isfile(joinpath(ROOT, dir, "$n.md")) || isfile(joinpath(ROOT, dir, n, "index.md"))

"Clean the `order` line of every index.md. Returns the files it rewrote."
function sync_orders!()
    changed = String[]
    for rp in pages()
        basename(rp) == "index" || continue
        dir = dirname(rp)
        isempty(dir) && continue
        file = joinpath(ROOT, rp * ".md")
        lines = readlines(file; keep=true)
        for (i, line) in enumerate(lines)
            m = match(ORDER_RX, chomp(line))
            m === nothing && continue
            old = [x[1] for x in eachmatch(r"\"([^\"]*)\"", m[2])]
            new = [n for n in old if valid(dir, n)]
            append!(new, [c for c in candidates(dir) if !(c in new)])
            new == old && break
            lines[i] = m[1] * "[" * join(("\"$n\"" for n in new), ", ") * "]\n"
            write(file, join(lines))
            push!(changed, rp)
            removed = setdiff(old, new); added = setdiff(new, old)
            println("→ order in $rp.md:",
                    isempty(removed) ? "" : " removed $(join(removed, ", "))",
                    isempty(added) ? "" : " added $(join(added, ", "))")
            break
        end
    end
    return changed
end

"Delete __site output for pages whose source is gone."
function remove_output(rp)
    out = basename(rp) == "index" ? joinpath(SITE, dirname(rp), "index.html") :
                                    joinpath(SITE, rp)
    ispath(out) && (rm(out; recursive=true); println("→ removed __site/$(relpath(out, SITE))"))
end

snapshot() = Dict(rp => (basename(rp) == "index" ? mtime(joinpath(ROOT, rp * ".md")) : 0.0,
                         title_of(rp)) for rp in pages())

function watch()
    sync_orders!()
    state = snapshot()
    while true
        sleep(1)
        try
            now = snapshot()
            now == state && continue
            gone = setdiff(keys(state), keys(now))
            foreach(remove_output, gone)
            sync_orders!()
            state = snapshot()           # include our own rewrites
            # Franklin forgets deleted files only on its 3-second rescan; a
            # full pass before that would try to build the missing file and
            # crash the server, so wait it out.
            isempty(gone) || sleep(4)
            touch(joinpath(ROOT, "utils.jl"))
        catch err
            @warn "order watcher" exception = err
        end
    end
end

cd(ROOT)
@async watch()
serve(; clear=true, port=parse(Int, get(ENV, "PORT", "8000")))
