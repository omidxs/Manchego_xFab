;====================== Set to XL mode =========================================
ocnSetXLMode()
ocnxlProjectDir( "/home/hrahimi/fil3601/Desktop/Projects/Sim" )
ocnxlTargetCellView( "LAB1" "FT" "adexl" )
ocnxlResultsLocation( "" )
ocnxlSimResultsLocation( "" )
ocnxlMaxJobFail( 20 )

;====================== Tests setup ============================================

;---------- Test "LAB1:FT:1" ------------- 
ocnxlBeginTest("LAB1:FT:1")
simulator( 'spectre )
design( "LAB1" "FT" "schematic")

;VDS1= 900m	
;IDS1= 10u	
;L1= 0.18u
;NF1= 1
;W1=10u
load("scripts/lab1/global.il")

analysis('ac ?start "0.1"  ?stop "100G"  ?dec "20"  )
desVar(	  "IDS" IDS1	)
desVar(	  "L" L1	)
desVar(	  "NF" NF1	)
desVar(	  "VDS" VDS1	)
desVar(	  "W" W1	)
envOption(
	'firstRun  nil 
	'analysisOrder  list("pz" "dcmatch" "stb" "tran" "envlp" "ac" "dc" "noise" "xf" "sp" "acmatch" "pss" "pac" "pstb" "pnoise" "pxf" "psp" "qpss" "qpac" "qpnoise" "qpxf" "qpsp" "hb" "hbac" "hbnoise" "hbsp" "hbxf" "hbstb" "sens" "lf" "include") 
)
save( 'i "/IPRB0/MINUS" )
temp( 27 ) 
ocnxlOutputExpr( "cross(dB20(i(\"/IPRB0/MINUS\" ?result \"ac\")) 0 1 'falling)" ?plot t)
ocnxlEndTest() ; "LAB1:FT:1"

;====================== Sweeps setup ===========================================
ocnxlSweepVar("IDS" "{Inclusion List}10u{Inclusion List}{From/To}Decade:100n:10:10m{From/To}")
ocnxlSweepVar("L" "L1")
ocnxlSweepVar("NF" "NF1")
ocnxlSweepVar("VDS" "VDS1")
ocnxlSweepVar("W" "W1")

;====================== Model Group setup ==========================================

;====================== Corners setup ==========================================

;====================== Checks and Asserts setup ============================================
ocnxlPutChecksAsserts(?netlist nil)

;====================== Job setup ==============================================
ocnxlJobSetup( '(
	"blockemail" "1"
	"communicationtimeout" "-1"
	"configuretimeout" "300"
	"distributionmethod" "Local"
	"jobruntype" "ICRP"
	"estimatecpuvalue" ""
	"estimatememoryvalue" ""
	"lingertimeout" "300"
	"maxjobs" "8"
	"name" "ADE XL Default"
	"preemptivestart" "1"
	"reconfigureimmediately" "1"
	"runtimeout" "-1"
	"showerrorwhenretrying" "1"
	"showoutputlogerror" "0"
	"startmaxjobsimmed" "1"
	"starttimeout" "300"
	"usesameprocess" "1"
) )

;====================== Disabled items =========================================

;====================== Run Mode Options ======================================

;====================== Starting Point Info ======================================

;====================== Run command ============================================
ocnxlRun( ?mode 'sweepsAndCorners ?nominalCornerEnabled t ?allCornersEnabled t ?allSweepsEnabled t)
ocnxlOutputSummary(?exprSummary t ?specSummary t ?detailed t ?wave t)
ocnxlOpenResults()

;====================== End XL Mode command ===================================
ocnxlEndXLMode()

Ai= dB20(i("/IPRB0/MINUS" ?result "ac"))
Ft= cross(Ai 0 1 'falling)
plot(Ft)
