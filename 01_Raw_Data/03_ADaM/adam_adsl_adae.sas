libname sdtm "./02_SDTM";
libname adam "./03_ADaM";

/* ADaM ADSL */
data adam.adsl;
    set sdtm.dm;
    TRTSDT = input(RFSTDTC, yymmdd10.);
    format TRTSDT date9.;
    TRT01P = ARM;
    TRT01A = ARM;
    SAFFL  = "Y"; /* Safety Population Flag */
run;

/* ADaM ADAE */
proc sort data=sdtm.ae; by USUBJID; run;
proc sort data=adam.adsl; by USUBJID; run;

data adam.adae;
    merge sdtm.ae(in=a) adam.adsl(in=b keep=USUBJID TRT01A TRTSDT SAFFL);
    by USUBJID;
    if a and b;
    ASTDT = input(AESTDTC, yymmdd10.);
    AENDT = input(AEENDTC, yymmdd10.);
    format ASTDT AENDT date9.;
    
    /* Treatment Emergent Flag */
    if ASTDT >= TRTSDT then TRTEMFL = "Y";
    else TRTEMFL = "N";
run;
