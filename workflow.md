
flowchart TD
    A[User defines stellar properties] --> B[Search CTL catalog]
    B --> C[Filter interesting stars]
    C --> D[Retrieve TIC identifiers]
    D --> E[Search MAST for TESS observations]
    E --> F[Retrieve light curves]


    F --> G[Perform transit search]
    G --> H[Identify potential new candidates]
    H --> I[Compare with TOI catalog]



I would eventually add more parameters, such as:

logg: Surface gravity.

dist: Distance.

plx: Parallax.

contratio: Contamination ratio.

priority: CTL target priority, if available in the catalog version.



After obtaining your CTL results, you need to search MAST for available observations.

For each TIC identifier, you can then retrieve:

Available TESS sectors.

Two-minute light curves.

Ten-minute light curves.

Thirty-minute light curves.

Target pixel files, if available.




MAST_create_ctl_request()   Construct CTL search requests

MAST_get_targets()          Retrieve matching stellar targets

MAST_create_request()       Construct observation requests

MAST_get_observations()     Find available TESS observations

MAST_get_lightcurves()      Download light curves

MAST_get_TCEs()             Retrieve known transit signals

MAST_get_TOIs()             Retrieve known planet candidates