using ExoJulia.MAST_interact, ExoJulia.MAST_loadData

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



### search CTL Catalog for availiable targets ###

request_ctl = MAST_create_request(Teff=[5000,6000], Tmag=[5,8], rad=[0.8,1.2], page=1, pagesize=100)
response_ctl = MAST_request(request_ctl) # response_ctl["data"]: Vector with availiable targets for search parameters

ID_list = MAST_get_TICid(response_ctl)




### find availiable lightcurves ###

TICid_request = MAST_create_request(TICid=ID_list)
TICid_response = MAST_request(TICid_request)

LC_list = MAST_get_Lightcurves(TICid_response)