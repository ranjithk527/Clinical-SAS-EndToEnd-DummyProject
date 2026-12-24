libname raw "./01_Raw_Data";

/* 1. Raw Demographics Data */
data raw.raw_dm;
    input SUBJID $ AGE SEX $ RACE $ ARMCD $ ARM $ RFSTDTC $10.;
    datalines;
101 54 M WHITE TRT Drug_A 2025-01-10
102 62 F ASIAN PBO Placebo 2025-01-12
103 48 M BLACK TRT Drug_A 2025-01-15
104 59 F WHITE PBO Placebo 2025-01-18
105 65 M WHITE TRT Drug_A 2025-01-20
;
run;

/* 2. Raw Adverse Events Data */
data raw.raw_ae;
    length AETERM $30 AESEV $10 AESTDTC AEENDTC $10;
    input SUBJID $ AETERM $ AESEV $ AESTDTC $ AEENDTC $;
    datalines;
101 Headache Mild 2025-01-12 2025-01-13
101 Nausea Moderate 2025-01-15 2025-01-18
102 Fatigue Mild 2025-01-14 2025-01-16
103 Rash Severe 2025-01-16 2025-01-22
105 Headache Mild 2025-01-25 2025-01-26
;
run;
