module MAST_interact
    using HTTP, JSON
    export MAST_request, MAST_create_request

    const MAST_URL = "https://mast.stsci.edu/api/v0/invoke"

    """
        MAST_request(request::Dict)

    Send request to MAST API. 

    #Arguments
    -request::Dict

    #Returns

    """
    function MAST_request(request::AbstractDict)
        JSON_request = JSON.json(request)

        header = [
            "Content-type" => "application/x-www-form-urlencoded",
            "Accept" => "application/json",
            "User-agent" => "Julia HTTP client"
        ]

        JSON_response = HTTP.post(
            MAST_URL,
            header,
            "request=" * HTTP.escapeuri(JSON_request);
            request_timeout = 240
        )

        return JSON.parse(String(JSON_response.body))
    end

    """
        MAST_create_request

    Quickly return a structured request for MAST qwery.
    
    This is a function with n methodes:
        - MAST_create_request(ra::Float64, dec::Float64, radius::Float64)
        - MAST_create_request(; TICid=nothing, obsid=nothing)
        - MAST_create_request(; Teff=nothing, Tmag=nothing, rad=nothing, page=nothing, pagesize=nothing)
    """
    function MAST_create_request(ra::Float64, dec::Float64, radius::Float64)
        return Dict(
            "service" => "Mast.Caom.Filtered.Position",
            "params" => Dict(
                "position" => "$ra, $dec, $radius",
                "columns" => "*",
                "filters" => [
                    Dict(
                        "paramName" => "obs_collection",
                        "values" => ["TESS"]
                    ),
                    Dict(
                        "paramName" => "dataproduct_type",
                        "values" => ["TIMESERIES"]
                    ),
                ],
            ),
            "format" => "json"
        )
    end

    function MAST_create_request(
        ; TICid::Union{AbstractVector, String, Nothing}=nothing,
        obsid::Union{String, Nothing}=nothing, 
        Teff=nothing,
        Tmag=nothing,
        rad=nothing,
        page=nothing,
        pagesize=nothing)

        filters = []

        if !isnothing(TICid) || !isnothing(obsid)

            # Error handling
            if !isnothing(TICid) && !isnothing(obsid)
                throw(ArgumentError("Specify either TICid or obsid, not both"))
            end

            # TIC id request
            if !isnothing(TICid)

                return Dict(
                    "service" => "Mast.Caom.Filtered",
                    "params" => Dict(
                        "columns" => "*",
                        "filters" => [
                            Dict(
                                "paramName" => "target_name",
                                "values" => TICid
                            ),
                            Dict(
                                "paramName" => "obs_collection",
                                "values" => ["TESS"]
                            ),
                            Dict(
                                "paramName" => "dataproduct_type",
                                "values" => ["TIMESERIES"]
                            ),
                        ],
                    ),
                    "format" => "json"
                )

            # Observation request    
            elseif !isnothing(obsid)

                return Dict(
                            "service" => "Mast.Caom.Products",
                            "params" => Dict(
                                "obsid" => obsid
                            ),
                            "format" => "json"
                        )    
            end
        end

        # Catalog request
        for (name, value) in [
            ("Teff", Teff),
            ("Tmag", Tmag),
            ("rad", rad)]

            if !isnothing(value)
                push!(
                    filters,
                    Dict(
                        "paramName" => name,
                        "values" => [Dict("min" => value[1], "max" => value[2])]
                    )
                )
            end
        end
        
        return Dict(
            "service" => "Mast.Catalogs.Filtered.Ctl.Rows",
            "params" => Dict(
                "columns" => "ID,ra,dec,Tmag,Teff,rad",
                "filters" => filters
            ),
            "format" => "json",
            "page" => page,
            "pagesize" => pagesize
        )
    end
end