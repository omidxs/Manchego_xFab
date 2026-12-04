simulator( 'spectre )
hostMode( 'distributed )


design(	 "/home/hrahimi/Desktop/Projects/Sim/Amplifier/spectre/schematic5n/netlist/netlist")
resultsDir( "/home/hrahimi/Desktop/Projects/Sim/Amplifier/spectre/schematic5n" )

load("scripts/lab1/models.il")

analysis('dc ?saveOppoint t  ?param "Vsdc"  ?start "-20m"  
		?stop "20m"  ?lin "100"  )
desVar(	  "Vsdc" 0	)
desVar(	  "gm" 14.74m	)
desVar(	  "VS" 1	)
desVar(	  "Cc" 200f	)
envOption(
	'analysisOrder  list("ac" "dc" "tran" "noise" "pz") 
)
temp( 27 ) 
;run()


 jobList = nil
 ; starting first job
 jobList = append1( jobList run( ?host "fil3601vt25_hrahimi" ) )
 ; wait for all the jobs to complete
 wait((append1 last(jobList) nil))

selectResult( 'dc )
plot(getData("/Vout") )
Gain_static = deriv(v("/Vout" ?result "dc"))
plot( Gain_static ?expr '( "Gain_static" ) )



GQ = value(Gain_static 0 )
GP = value(Gain_static 5m )
GN = value(Gain_static -5m )

ep = (GQ - GP)/GQ
em = (GQ - GN)/GQ

d2 = mag((ep-em)/4)
d2_dB = dB20(d2)

d3 = mag((ep+em)/8)
d3_dB = dB20(d3)

printf("\n Second_O_Distrotion=%f \n Third_O_Distrotion=%f", d2_dB d3_dB)



