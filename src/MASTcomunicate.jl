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
            readtimeout = 240
        )

        return JSON.parse(String(JSON_response.body))
    end

    """
        MAST_create_request

    Quickly return a structured request for MAST qwery.
    
    This is a function with n methodes:
        - MAST_create_request(ra::Float64, dec::Float64, radius::Float64)
        - MAST_create_request(TICid::String)
        - MAST_create_request(obsid)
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

    function MAST_create_request(TICid::String)
        return Dict(
            "service" => "Mast.Caom.Filtered",
            "params" => Dict(
                "columns" => "*",
                "filters" => [
                    Dict(
                        "paramName" => "target_name",
                        "values" => [TICid]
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
    end

    function MAST_create_request(obsid)
        return Dict(
            "service" => "Mast.Caom.Products",
            "params" => Dict(
                "obsid" => obsid
            ),
            "format" => "json"
        )    
    end
end