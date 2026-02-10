#! /usr/bin/env nix
#! nix shell nixpkgs#typst --command nu

# PDF rasterizer
#
# Converts all PDF pages to unselectable pages.
def main [
    file: path,          # PDF to rasterize
    out: path,           # Output PDF
    --pages (-p): int    # Amount of pages in the original PDF to rasterize
    --first: int = 1     # Optional page to start with
    --ppi: int = 220     # Pixels per inch for each page
] {
    if $pages == null {
        error make --unspanned {msg: "Please specify the amount of pages"}
    }
    # 0. Go to script directory with the Typst stuff
    let file = $file | path expand
    let out = $out | path expand
    const script_path = path self | path dirname
    cd $"($script_path)"

    # Which directory should Typst access?
    let parent = $file | path dirname
    let child = $file | path basename

    # 1. Convert pages to images
    print $"(ansi blue)1.(ansi reset) Converting pages to images..."
    mkdir outs
    for i in ($first)..($pages) {
        typst compile --root "/" --ppi $"($ppi)" --input $"page=($i)" --input $"doc=($file)" raster.typ $"outs/($i).png"
    }

    # 2. Convert images to PDF
    print $"(ansi blue)2.(ansi reset) Converting images to PDF..."
    typst compile --format pdf --input $"pages=($pages)" join.typ $"($out)"

    # 3. Done!!!
    print $"(ansi g)Done!(ansi reset) Converted (ansi g)($pages) pages(ansi reset) into document (ansi g)($out)(ansi reset)."
}
