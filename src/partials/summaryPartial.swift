import SwiftySites

func summaryPartial(_ post: Post) -> String {
    let summary: Substring
    if let end = post.content.range(of: "</p>") {
        summary = post.content[..<end.upperBound]
    } else {
        summary = post.content.split(separator: "\n").first ?? ""
    }
    return """
<article class="summary">
    <header>
        <p class="date"><a href="\(post.path)">\(post.dateFormatted)</a> • <a href="/category/\(post.category)">\(post.category.name)</a></p>
        <h1 class="title">
            <a href="\(post.path)">\(post.title)</a>
        </h1>
    </header>
    <main>
    \(summary)
    </main>
</article>
"""
}
