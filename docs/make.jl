using ExoJulia
using Documenter

DocMeta.setdocmeta!(ExoJulia, :DocTestSetup, :(using ExoJulia); recursive=true)

makedocs(;
    modules=[ExoJulia],
    authors="Moritz Kubitschek moritz.kubitschek130903@gmail.com",
    sitename="ExoJulia.jl",
    format=Documenter.HTML(;
        canonical="https://MoritzKubi.github.io/ExoJulia.jl",
        edit_link="master",
        assets=String[],
    ),
    pages=[
        "Home" => "index.md",
    ],
)

deploydocs(;
    repo="github.com/MoritzKubi/ExoJulia.jl",
    devbranch="master",
)
