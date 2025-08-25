             PGM        PARM(&OPTNUM &JOBNAM)                 
             DCL        VAR(&OPTNUM) TYPE(*CHAR) LEN(3)       
             DCL        VAR(&JOBNAM) TYPE(*CHAR) LEN(9)       
                                                              
             IF         COND(&OPTNUM *EQ 'ENA') THEN(GOTO +   
                          CMDLBL(OPT_ENA))                    
             IF         COND(&OPTNUM *EQ 'DIS') THEN(GOTO +   
                          CMDLBL(OPT_DIS))                    
             GOTO       CMDLBL(ENDPGM)                        
                                                              
 OPT_ENA:    RLSJOBSCDE JOB(&JOBNAM) ENTRYNBR(*ALL)           
             MONMSG CPF0000                                   
             GOTO       CMDLBL(ENDPGM)                        
                                                              
 OPT_DIS:    HLDJOBSCDE JOB(&JOBNAM) ENTRYNBR(*ALL)           
             MONMSG CPF0000                                   
             GOTO       CMDLBL(ENDPGM)                        
                                                              
 ENDPGM:     ENDPGM                                           