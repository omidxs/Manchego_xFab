simulator( 'spectre )
hostMode( 'distributed )
;design(	 "/home/hrahimi/Desktop/Projects/Sim/SELF_CMOS/spectre/schematic/netlist/netlist")

design("LAB1" "SELF_CMOS" "schematic")
createNetlist

resultsDir( "/home/hrahimi/Desktop/Projects/Sim/SELF_CMOS/spectre/schematic" )
load("scripts/lab1/models.il")

load("scripts/lab1/global.il")

analysis('dc ?saveOppoint t  )
desVar(	  "VDS" VDS1)
desVar(	  "VDSP" VDSP1	)
desVar(	  "IDSP" IDSP1	)
desVar(	  "IDS" IDS1	)
desVar(	  "L" L1	)
desVar(	  "LP" LP1	)
desVar(	  "NF" NF1	)
desVar(	  "NFP" NFP1	)
desVar(	  "W" W1	)
desVar(	  "WP" WP1	)
envOption(
	'analysisOrder  list("dc") 
)
temp( 27 ) 
;run()


 jobList = nil
 ; starting first job
 jobList = append1( jobList run( ?host "fil3601vt25_hrahimi" ) )
 ; wait for all the jobs to complete
 wait((append1 last(jobList) nil))

;cgs = pv("M0.m1" "cgs" ?result "dcOpInfo")
cgs= mag(pv("M0.m1" "cgs" ?result "dcOpInfo"))
cgd= mag(pv("M0.m1" "cgd" ?result "dcOpInfo"))
cgb= mag(pv("M0.m1" "cgb" ?result "dcOpInfo"))
cds= mag(pv("M0.m1" "cds" ?result "dcOpInfo"))
cdb= mag(pv("M0.m1" "cdb" ?result "dcOpInfo"))
vgs= mag(pv("M0.m1" "vgs" ?result "dcOpInfo"))
gm= mag(pv("M0.m1" "gm" ?result "dcOpInfo"))
gds= mag(pv("M0.m1" "gds" ?result "dcOpInfo"))
id= mag(pv("M0.m1" "id" ?result "dcOpInfo"))

rds=1/gds
G1= gm*rds
gm_id=gm/id
ft=gm/(2*3.14*(cgs+cgd+cgb))/1e6 ;Ft in MHz


cgsp= mag(pv("M1.m1" "cgs" ?result "dcOpInfo"))
cgdp= mag(pv("M1.m1" "cgd" ?result "dcOpInfo"))
cgbp= mag(pv("M1.m1" "cgb" ?result "dcOpInfo"))
cdsp= mag(pv("M1.m1" "cds" ?result "dcOpInfo"))
cdbp= mag(pv("M1.m1" "cdb" ?result "dcOpInfo"))
vgsp= mag(pv("M1.m1" "vgs" ?result "dcOpInfo"))
gmp= mag(pv("M1.m1" "gm" ?result "dcOpInfo"))
gdsp= mag(pv("M1.m1" "gds" ?result "dcOpInfo"))
idp= mag(pv("M1.m1" "id" ?result "dcOpInfo"))

rdsp=1/gdsp
G1p= gmp*rdsp
gm_idp=gmp/idp
ftp=gmp/(2*3.14*(cgsp+cgdp+cgbp))/1e6 ;Ft in MHz



;vgs= OPT("/M0","vgs")
printf("NMOS Parameters:\n L1=%f um\n W1=%f um\n NF1=%d \n IDS1=%f uA\n VDS1=%f V\n" L1*1e6 W1*1e6 NF1 IDS1*1e6 VDS1)
printf("\n cgs=%f fF\n cgd=%f fF\n cgb=%f fF\n cds=%f fF\n cdb=%f fF\n" cgs*1e15 cgd*1e15 cgb*1e15 cds*1e15 cdb*1e15)
printf("\n vgs1=%f \n gm1=%f mS\n rds1=%f k\n gm/id=%f \n Ft=%f MHz\n Gain=%f \n" vgs gm*1e3 rds*1e-3 gm_id ft gm*rds)

printf("\n PMOS Parameters:\n L1p=%f um\n W1p=%f um\n NF1p=%d \n IDS1p=%f uA\n VDS1p=%f V\n" LP1*1e6 WP1*1e6 NFP1 IDSP1*1e6 VDSP1)
printf("\n cgsp=%f fF\n cgdp=%f fF\n cgbp=%f fF\n cdsp=%f fF\n cdbp=%f fF\n" cgsp*1e15 cgdp*1e15 cgbp*1e15 cdsp*1e15 cdbp*1e15)
printf("\n vgs1p=%f \n gm1p=%f mS\n rds1p=%f k\n gm/idp=%f \n Ftp=%f MHz\n Gainp=%f \n" vgsp gmp*1e3 rdsp*1e-3 gm_idp ftp gmp*rdsp)

