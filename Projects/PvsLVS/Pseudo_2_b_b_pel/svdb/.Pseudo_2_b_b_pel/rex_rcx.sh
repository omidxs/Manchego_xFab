set -e
set -x

rex -dp_comm_string 1,fil3601vt25_hrahimi,41459 -V -m -pd -I# -tech /opt/pdk/xfab/XKIT/xh018/cadence/v10_0/QRC_pvs/v10_0_1/XH018_1143/QRC-Typ -no_cut -map p2elayermapfile -wee p2elayermapfile -N NET -e2 -rP res.mod -mp mprexabNXjwL np_rm1trm::MET1_cut - rcont_m1trm_pdiff,1,t rcont_m1trm_p1trm,1,T rcont_m1trm_ndiff,1,t - L1T0,1,I

rex -dp_comm_string 2,fil3601vt25_hrahimi,41459 -V -m -pd -I# -tech /opt/pdk/xfab/XKIT/xh018/cadence/v10_0/QRC_pvs/v10_0_1/XH018_1143/QRC-Typ -no_cut -map p2elayermapfile -wee p2elayermapfile -N NET -e2 -rP res.mod -mp mprexaGuvnmd np_rp1trm::POLY1_cut - pel_mgvia,1,z rcont_p1trm_pdiff,1,t rcont_p1trm_ndiff,1,t rcont_m1trm_p1trm,1,x

rexmerge -V -N NET -n mprexaGuvnmd,mprexabNXjwL -b np_rp1trm::Rnp_rp1trm.dev2,np_rm1trm::Rnp_rm1trm.dev2 -l ,L1T0 np_rp1trm.res,np_rm1trm.res

