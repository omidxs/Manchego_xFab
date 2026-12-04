simulator( 'spectre )
hostMode( 'distributed )

design(	 "/home/hrahimi/Desktop/Projects/Sim/TIA6/spectre/schematic/netlist/netlist")
resultsDir( "/home/hrahimi/Desktop/Projects/Sim/TIA6/spectre/schematic" )
load("scripts/lab1/models.il")
analysis('dc ?saveOppoint t  ?param "Idc"  ?start "-1u"  
		?stop "1u"  )
desVar(	  "Idc" 0	)
desVar(	  "IS" 1	)
desVar(	  "IT" 0	)
desVar(	  "cdb1" 77.61f	)
desVar(	  "cds1" 46.01f	)
desVar(	  "cgb1" 160.37f	)
desVar(	  "cgd1" 26.40f	)
desVar(	  "cgs1" 112.78f	)
desVar(	  "gm1" 1000	)
desVar(	  "rds1" 23893065.17	)
envOption(
	'analysisOrder  list("dc" "ac" "pz" "noise") 
)
temp( 27 ) 

jobList = nil
 ; starting first job
 jobList = append1( jobList run( ?host "fil3601vt25_hrahimi" ) )
 ; wait for all the jobs to complete
 wait((append1 last(jobList) nil))


selectResult( 'dc )
plot(getData("/VOUT") )
Static_Gain = deriv(v("/VOUT" ?result "dc"))
plot( Static_Gain ?expr '( "Static_Gain" ) )


GQ = value(deriv(VS("/VOUT")) 0 )
GP = value(deriv(VS("/VOUT")) 800n )
GN = value(deriv(VS("/VOUT")) -800n )

ep = (GQ - GP)/GQ
em = (GQ - GN)/GQ

d2 = mag((ep-em)/8)
d2_dB = dB20(d2)

d3 = mag((ep+em)/24)
d3_dB = dB20(d3)

printf("\n Second_O_Distrotion=%f \n Third_O_Distrotion=%f", d2_dB d3_dB)

