using Dates

"""
    hfun_bloglist()

扫描 `blog/` 下的 Markdown 页面，按日期倒序生成文章卡片列表。
每篇文章在 `+++ ... +++` frontmatter 中提供 title / date / descr。
"""
function hfun_bloglist()
    return _blog_cards(joinpath(pwd(), "blog"), "/blog/")
end

"""
    hfun_bloglist_en()

英文版文章列表，扫描 `en/blog/`。
"""
function hfun_bloglist_en()
    return _blog_cards(joinpath(pwd(), "en", "blog"), "/en/blog/")
end

function _field(s::String, key::String, default::String="")
    m = match(Regex("^\\s*$(key)\\s*=\\s*\"([^\"]*)\"", "m"), s)
    return m === nothing ? default : String(m.captures[1])
end

function _blog_date(s::String)
    m = match(r"^\s*date\s*=\s*Date\((\d+),\s*(\d+),\s*(\d+)\)"m, s)
    m === nothing && return Date(1970, 1, 1)
    return Date(parse(Int, m.captures[1]), parse(Int, m.captures[2]), parse(Int, m.captures[3]))
end

function _blog_cards(folder::String, prefix::String)
    isdir(folder) || return ""
    items = Tuple{Date, String, String, String}[]
    for f in readdir(folder)
        endswith(f, ".md") || continue
        f == "index.md" && continue
        s = read(joinpath(folder, f), String)
        m = match(r"\+\+\+\s*(.*?)\s*\+\+\+"s, s)
        m === nothing && continue
        fm = String(m.captures[1])
        title = _field(fm, "title", replace(f, ".md" => ""))
        date  = _blog_date(fm)
        descr = _field(fm, "descr")
        slug  = replace(f, ".md" => "")
        push!(items, (date, title, descr, prefix * slug * "/"))
    end
    sort!(items; by = x -> x[1], rev = true)
    io = IOBuffer()
    println(io, "<div class=\"post-list\">")
    for (date, title, descr, url) in items
        println(io,
            "<a class=\"post-card\" href=\"$(url)\">",
            "<span class=\"post-date\">$(Dates.format(date, "yyyy-mm-dd"))</span>",
            "<h3>$(title)</h3>",
            "<p>$(descr)</p>",
            "</a>")
    end
    println(io, "</div>")
    return String(take!(io))
end
