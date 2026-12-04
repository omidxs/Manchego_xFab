;====================== Set to XL mode =========================================
ocnSetXLMode()
ocnxlProjectDir( "./Sim" )
ocnxlTargetCellView( "LAB2" "Noise" "adexl" )
ocnxlResultsLocation( "" )
ocnxlSimResultsLocation( "" )
ocnxlMaxJobFail( 20 )

;====================== Tests setup ============================================

;---------- Test "NoiseVoltage" ------------- 
ocnxlBeginTest("NoiseVoltage")
simulator( 'spectre )
design( "LAB2" "Noise" "schematic")

load("scripts/lab1/models.il")

load("scripts/lab1/global.il")

analysis('noise ?start "0.01"  ?stop "100G"  ?dec "20"  
		?oprobe "/IPRB1"  ?iprobe "/V1"  )
desVar(	  "IDS" IDS1	)
desVar(	  "L" L1)
desVar(	  "NF" NF1	)
desVar(	  "VDS" VDS1	)
desVar(	  "W" W1	)
envOption(
	'analysisOrder  list("noise" "pz" "dcmatch" "stb" "tran" "envlp" "ac" "dc" "lf" "xf" "sp" "pss" "pac" "pstb" "pnoise" "pxf" "psp" "qpss" "qpac" "qpnoise" "qpxf" "qpsp" "hb" "hbac" "hbstb" "hbnoise" "hbxf" "sens" "acmatch") 
)
temp( 27 ) 
ocnxlOutputExpr( "getData(\"in\" ?result \"noise\")" ?name "input noise; A / sqrt(Hz)" ?plot t)
ocnxlEndTest() ; "NoiseVoltage"

;---------- Test "NoiseCurrent" ------------- 
;ocnxlBeginTest("NoiseCurrent")
;simulator( 'spectre )
;design( "LAB2" "Noise" "schematic")

;analysis('noise ?start "0.01"  ?stop "100G"  ?dec "20"  
;		?oprobe "/IPRB0"  ?iprobe "/I5"  )
;desVar(	  "IDS" 10u	)
;desVar(	  "L" 1u	)
;desVar(	  "NF" 10	)
;desVar(	  "VDS" 0.9	)
;desVar(	  "W" 8u	)
;envOption(
;	'analysisOrder  list("noise" "pz" "dcmatch" "stb" "tran" "envlp" "ac" "dc" "lf" "xf" "sp" "pss" "pac" "pstb" "pnoise" "pxf" "psp" "qpss" "qpac" "qpnoise" "qpxf" "qpsp" "hb" "hbac" "hbstb" "hbnoise" "hbxf" "sens" "acmatch") 
;)
;temp( 27 ) 
;ocnxlOutputExpr( "getData(\"in\" ?result \"noise\")" ?name "input noise; A / sqrt(Hz)" ?plot t)
;ocnxlEndTest() ; "NoiseCurrent"

;====================== Sweeps setup ===========================================
ocnxlSweepVar("IDS" "{Inclusion List}10u{Inclusion List}{From/To}Decade:100n:10:10m{From/To}")
ocnxlSweepVar("L" "180n")
ocnxlSweepVar("NF" "1")
ocnxlSweepVar("VDS" "0.9")
ocnxlSweepVar("W" "10u")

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
	"maxjobs" "20"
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
ocnxlDisableSweepVar("IDS")
ocnxlDisableSweepVar("L")
ocnxlDisableSweepVar("NF")
ocnxlDisableSweepVar("VDS")
ocnxlDisableSweepVar("W")
ocnxlSetAllVarsDisabled(t)

;====================== Run Mode Options ======================================

;====================== Starting Point Info ======================================

;====================== Run command ============================================
ocnxlRun( ?mode 'sweepsAndCorners ?nominalCornerEnabled t ?allCornersEnabled t ?allSweepsEnabled t)
ocnxlOutputSummary(?exprSummary t ?specSummary t ?detailed t ?wave t)
ocnxlOpenResults()

;====================== End XL Mode command ===================================
ocnxlEndXLMode()





newWindow()
plot(leafValue( getData("in" ?result "noise") "Design_Point" 1 ))
