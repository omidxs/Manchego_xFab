set -e
set -x

rex -dp_comm_string 1,fil3601vt25_hrahimi,41363 -V -m -pd -I# -tech /opt/pdk/xfab/XKIT/xh018/cadence/v10_0/QRC_pvs/v10_0_1/XH018_1143/QRC-Typ -no_cut -map p2elayermapfile -wee p2elayermapfile -N NET -e2 -P cmim_m4trm_cvia:rpp1k1_0n_rvia:mosvc_p1trm_gdvia -rP res.mod -mp mprexaYVyad4 np_rm1trm::MET1_cut - rvia1,1,x rcont_m1trm_pdiff,1,t rcont_m1trm_p1trm,1,T rcont_m1trm_ndiff,1,t - L1T0,1,I

rex -dp_comm_string 2,fil3601vt25_hrahimi,41363 -V -m -pd -I# -tech /opt/pdk/xfab/XKIT/xh018/cadence/v10_0/QRC_pvs/v10_0_1/XH018_1143/QRC-Typ -no_cut -map p2elayermapfile -wee p2elayermapfile -N NET -e2 -P cmim_m4trm_cvia:rpp1k1_0n_rvia:mosvc_p1trm_gdvia -rP res.mod -mp mprexaG70kVI np_rp1trm::POLY1_cut - mosvc_p1trm_gdvia,1,z rpp1k1_0n_rvia,1,z pel_mgvia,1,z nel_mgvia,1,z rcont_p1trm_pdiff,1,t rcont_p1trm_ndiff,1,t rcont_m1trm_p1trm,1,x

rex -dp_comm_string 3,fil3601vt25_hrahimi,41363 -V -m -pd -I# -tech /opt/pdk/xfab/XKIT/xh018/cadence/v10_0/QRC_pvs/v10_0_1/XH018_1143/QRC-Typ -no_cut -map p2elayermapfile -wee p2elayermapfile -N NET -e2 -P cmim_m4trm_cvia:rpp1k1_0n_rvia:mosvc_p1trm_gdvia -rP res.mod -mp mprexaNAwENW np_rm2trm::MET2_cut - rvia2CON,1,x rvia1,1,T - L2T0,1,I

rex -dp_comm_string 4,fil3601vt25_hrahimi,41363 -V -m -pd -I# -tech /opt/pdk/xfab/XKIT/xh018/cadence/v10_0/QRC_pvs/v10_0_1/XH018_1143/QRC-Typ -no_cut -map p2elayermapfile -wee p2elayermapfile -N NET -e2 -P cmim_m4trm_cvia:rpp1k1_0n_rvia:mosvc_p1trm_gdvia -rP res.mod -mp mprexaeBhvV2 np_rm3trm::MET3_cut - rvia3CON,1,x rvia2CON,1,T - L3T0,1,I

rex -dp_comm_string 5,fil3601vt25_hrahimi,41363 -V -m -pd -I# -tech /opt/pdk/xfab/XKIT/xh018/cadence/v10_0/QRC_pvs/v10_0_1/XH018_1143/QRC-Typ -no_cut -map p2elayermapfile -wee p2elayermapfile -N NET -e2 -P cmim_m4trm_cvia:rpp1k1_0n_rvia:mosvc_p1trm_gdvia -rP res.mod -mp mprexaRVhzPU np_rm4trm::MET4_cut - cmim_m4trm_cvia,1,z rvtpCON,1,x rvia3CON,1,T

rex -dp_comm_string 6,fil3601vt25_hrahimi,41363 -V -m -pd -I# -tech /opt/pdk/xfab/XKIT/xh018/cadence/v10_0/QRC_pvs/v10_0_1/XH018_1143/QRC-Typ -no_cut -map p2elayermapfile -wee p2elayermapfile -N NET -e2 -P cmim_m4trm_cvia:rpp1k1_0n_rvia:mosvc_p1trm_gdvia -rP res.mod -mp mprexaVHqqFO np_rmttrm::METTP_cut - rvtpcm,1,t rvtpCON,1,T

rexmerge -V -N NET -n mprexaG70kVI,mprexaYVyad4,mprexaNAwENW,mprexaeBhvV2,mprexaRVhzPU,mprexaVHqqFO -b np_rp1trm::Rnp_rp1trm.dev2,np_rm1trm::Rnp_rm1trm.dev2,np_rm2trm::Rnp_rm2trm.dev2,np_rm3trm::Rnp_rm3trm.dev2,np_rm4trm::Rnp_rm4trm.dev2,np_rmttrm::Rnp_rmttrm.dev2 -l ,L1T0,L2T0,L3T0,, np_rp1trm.res,np_rm1trm.res,np_rm2trm.res,np_rm3trm.res,np_rm4trm.res,np_rmttrm.res

