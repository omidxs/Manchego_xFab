;====================== Set to XL mode =========================================
ocnSetXLMode()
ocnxlProjectDir( "/home/hrahimi/fil3601/Desktop/Projects/Sim" )
ocnxlTargetCellView( "LAB1" "GM_ID" "adexl" )
ocnxlResultsLocation( "" )
ocnxlSimResultsLocation( "" )
ocnxlMaxJobFail( 20 )

;====================== Tests setup ============================================

;---------- Test "LAB1:GM_ID:1" ------------- 
ocnxlBeginTest("LAB1:GM_ID:1")
simulator( 'spectre )
design( "LAB1" "GM_ID" "schematic")

load("scripts/lab1/models.il")
load("scripts/lab1/global.il")

analysis('dc ?saveOppoint t  )
desVar(	  "IDS" IDS1	)
desVar(	  "L" L1	)
desVar(	  "NF" NF1	)
desVar(	  "VDS" VDS1	)
desVar(	  "W" W1	)
envOption(
	'analysisOrder  list("dc" "pz" "dcmatch" "stb" "tran" "envlp" "ac" "lf" "noise" "xf" "sp" "pss" "pac" "pstb" "pnoise" "pxf" "psp" "qpss" "qpac" "qpnoise" "qpxf" "qpsp" "hb" "hbac" "hbstb" "hbnoise" "hbxf" "sens" "acmatch") 
)
temp( 27 ) 
ocnxlEndTest() ; "LAB1:GM_ID:1"

;====================== Sweeps setup ===========================================
ocnxlSweepVar("IDS" "{Inclusion List}10u{Inclusion List}{From/To}Decade:10n:10:10m{From/To}")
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

;====================== Run Mode Options ======================================

;====================== Starting Point Info ======================================

;====================== Run command ============================================
ocnxlRun( ?mode 'sweepsAndCorners ?nominalCornerEnabled t ?allCornersEnabled t ?allSweepsEnabled t)
ocnxlOutputSummary(?exprSummary t ?specSummary t ?detailed t ?wave t)
ocnxlOpenResults()

;====================== End XL Mode command ===================================
ocnxlEndXLMode()

cgs= mag(pv("M0.m1" "cgs" ?result "dcOpInfo"))
cgd= mag(pv("M0.m1" "cgd" ?result "dcOpInfo"))
cgb= mag(pv("M0.m1" "cgb" ?result "dcOpInfo"))

gm= mag(pv("M0.m1" "gm" ?result "dcOpInfo"))
gds= mag(pv("M0.m1" "gds" ?result "dcOpInfo"))
id= mag(pv("M0.m1" "id" ?result "dcOpInfo"))
gm_id=gm/id

av= gm/gds

plot(gm_id ?expr '("gm_id"))
ft=gm/(2*3.14*(cgs+cgd+cgb))

plot(ft ?expr '("ft"))

plot(gm ?expr '("gm"))

plot(av ?expr '("av"))
