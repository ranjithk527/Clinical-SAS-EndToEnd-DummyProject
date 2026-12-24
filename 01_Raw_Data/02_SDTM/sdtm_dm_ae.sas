libname raw "./01_Raw_Data";
libname sdtm "./02_SDTM";

/* SDTM DM Domain */
data sdtm.dm;
    set raw.raw_dm;
    STUDYID = "XYZ-101";
    DOMAIN  = "DM";
    USUBJID = catx("-", STUDYID, SUBJID);
    AGEU    = "YEARS";
    keep STUDYID DOMAIN USUBJID SUBJID AGE AGEU SEX RACE ARMCD ARM RFSTDTC;
run;

/* SDTM AE Domain */
data sdtm.ae;
    set raw.raw_ae;
    STUDYID = "XYZ-101";
    DOMAIN  = "AE";
    USUBJID = catx("-", STUDYID, SUBJID);
    AESEQ   = _N_;
    keep STUDYID DOMAIN USUBJID AESEQ AETERM AESEV AESTDTC AEENDTC;
run;
