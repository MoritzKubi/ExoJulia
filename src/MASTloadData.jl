module MAST_loadData
    using HTTP, JSON
    using ExoJulia.MAST_interact

    export MAST_get_Lightcurves, MAST_get_TICid

    """
        MAST_get_TICid(response)
    """
    function MAST_get_TICid(response)
        ID_list = []

        for i in eachindex(response["data"])
            push!(ID_list, response["data"][i]["ID"])
        end
        return ID_list
    end

    """
        function MAST_get_Lightcurves(response)

    
    """
    function MAST_get_Lightcurves(response)
        # get the availiable observations in this sector
        observations = response["data"]

        # retrive obsids for avaliable observations
        obsids = join([obj["obsid"] for obj in observations], ",")

        # create request for product qwery
        obs_request = MAST_create_request(obsid=obsids)
        println("create obs_request: success")

        # send request 
        products = MAST_request(obs_request)
        println("send request: success \n")

        lc_list = []
        for product in products["data"]
            if product["productSubGroupDescription"] == "LC"
                push!(lc_list, product["productFilename"])
                println(product["productFilename"], " | ", product["productSubGroupDescription"])
            end
        end

        return lc_list
    end
end