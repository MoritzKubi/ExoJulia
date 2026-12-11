using ExoJulia.MAST_interact

### work in progress workflow ###

### we need a way to make finding observation targets easier. just individually
### targeting small sectors or specific stars is only helpfull in limited instances.
### i.e. the selected sector around vega only has Target Pixel Files, no lightcurves.
### we could for example filter for all observations from the TESS data that were done on 
### stars between a specific luminosity. (Is there a list of interesting candidates?)
### additionally we should probably implement creating lightcurves from TP files 
### for exactly those cases where no lightcurves are availiable.
### we should also write a function that makes it easier to evaluate if 
### availiable observations contain lightcurves or not. (the last part of the workflow below)

### essentially we want the package to do the following:
### -get availiable observations in a sector or for a larg not yet specified dataset
### -filter through the products of these observations
### --if lightcurves are availiable, have a workflow for analyzing them
### --if there are only TP files, have a way to create a lightcurve on our own, then analyze it the same way
### later on we can even add a way to directly detect transits and a way to find orbital periode,
### for when a transit HAS been detectet.
### for now we only want to plot the lc.


# create request for sector (in this case around Vega)
request = MAST_create_request(279.23474, 38.7837, 0.05)     # around Vega

# send request to MAST
response = MAST_request(request)

# get the availiable observations in this sector
observations = response["data"]

# retrive obsids for avaliable observations
obsids = [obj["obsid"] for obj in observations]

products = []

# send request to get availiable products for each observation
for i in obsids
    req = MAST_interact.MAST_create_request(i)
    resp = MAST_interact.MAST_request(req)
    push!(products, resp["data"])
end

# show the availiable products 
for product in Iterators.flatten(products)
    println(product["productFilename"], " | ", product["productSubGroupDescription"])
end