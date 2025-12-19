$TITLE Run all scenarios independently (main driver)

*$ontext
set s /scenario12_HLHH, scenario15_HHHL, scenario16_HHHH, scenario11_HLHL,
      scenario3_LLHL,  scenario9_HLLL,  scenario4_LLHH,  scenario7_LHHL,
      scenario8_LHHH,  scenario10_HLLH, scenario13_HHLL, scenario14_HHLH,
       scenario1_LLLL,  scenario2_LLLH,  scenario5_LHLL,  scenario6_LHLH/;
set r /R1*R150/;
*$offText
*set s /scenario6_LHLH/;
*set r /R1/
file fparam /'generated_parameters.csv'/, fres /'results_summary_bsr5.csv'/;

put fparam;
put 'scenario,replicate,period,demand,spotAvail,avgSpotPrice','avgAnnualPrice' /;
putclose fparam;

put fres;
put 'seed;scenario;replicate;alpha;beta;gamma;lambda;Z1;Z3;SpotShare;AnnualShare;BreachCount;AverageProb;TotalCap;Unutilization;modelStat;solveStat;relGap' /;
putclose fres;
scalar seed;
loop(s,
  loop(r,
  seed =5500+365*ord(r);
    put_utility 'shell' / '"C:\GAMS\38\gams.exe" "dataGenerator.gms" --scenario=' s.tl:0 ' --replicate=' r.tl:0 ' --seed=' seed ';' /;
*    put_utility 'shell' / '"C:\GAMS\38\gams.exe" "bsr5.gms" --scenario=' s.tl:0 ' --replicate=' r.tl:0 ' --seed=' seed ';' /;
  );
);

display "All scenario × replicate runs completed.";
