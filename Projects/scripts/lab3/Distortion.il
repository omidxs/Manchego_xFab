simulator( 'spectre )

hostMode( 'distributed )

design(	 "/home/hrahimi/Desktop/Projects/Sim/static/spectre/schematic/netlist/netlist")
resultsDir( "/home/hrahimi/Desktop/Projects/Sim/static/spectre/schematic" )
load("scripts/lab1/models.il")
analysis('dc ?saveOppoint t  ?param "IS"  ?start "-1u"  
		?stop "1u"  ?step "10n"  )
desVar(	  "IS" 500n	)
desVar(	  "IDS" 60u	)
desVar(	  "L" 1u	)
desVar(	  "NF" 10	)
desVar(	  "VDS" 900m	)
desVar(	  "VGS" 461m	)
desVar(	  "WF" 8u	)
envOption(
	'analysisOrder  list("dc") 
)
temp( 27 ) 

jobList = nil
 ; starting first job
 jobList = append1( jobList run( ?host "fil3601vt25_hrahimi" ) )
 ; wait for all the jobs to complete
 wait((append1 last(jobList) nil))


selectResult( 'dc )
plot(getData("/OUT") )
Gain = deriv(v("/OUT" ?result "dc"))




GQ = value(deriv(VS("/OUT")) 0 )
GP = value(deriv(VS("/OUT")) 800n )
GN = value(deriv(VS("/OUT")) -800n )

ep = (GQ - GP)/GQ
em = (GQ - GN)/GQ

d2 = mag((ep-em)/8)
d2_dB = dB20(d2)

d3 = mag((ep+em)/24)
d3_dB = dB20(d3)

printf("\n Second_O_Distrotion=%f \n Third_O_Distrotion=%f", d2_dB d3_dB)



;plot( Gain ?expr '( "Gain" ) )
