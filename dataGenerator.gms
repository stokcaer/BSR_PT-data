$TITLE BSR: single scenario/replicate

* =========================================================
* INPUTS FROM MAIN
* =========================================================
$if not set scenario  $abort 'No scenario passed (use --scenario=...)';
$if not set seed      $abort 'No seed passed (use --seed=...)';

option seed = %seed% ;

* =========================================================
* SETS
* =========================================================
set i /EVO, BEST, HOR, TCT/
    j /EKO, KAD, DSV, AGT/
    t /1*52/
    s /scenario12_HLHH, scenario15_HHHL, scenario16_HHHH, scenario11_HLHL,
       scenario3_LLHL,  scenario9_HLLL,  scenario4_LLHH,  scenario7_LHHL,
       scenario8_LHHH,  scenario10_HLLH, scenario13_HHLL, scenario14_HHLH,
       scenario1_LLLL,  scenario2_LLLH,  scenario5_LHLL,  scenario6_LHLH/
    r /R1*R5/;

alias (t,tt);

* =========================================================
* SCENARIO PARAMETERS
* =========================================================
scalar alphaLow /0.2/, alphaHigh /0.88/
       betaLow  /0.2/, betaHigh  /0.88/
       gammaLow /0.1/, gammaHigh /0.88/
       lambdaLow/1/,   lambdaHigh/2.25/;

parameter alphaS(s), betaS(s), gammaS(s), lambdaS(s);

alphaS("scenario12_HLHH")=alphaHigh; betaS("scenario12_HLHH")=betaLow;  gammaS("scenario12_HLHH")=gammaHigh; lambdaS("scenario12_HLHH")=lambdaHigh;
alphaS("scenario15_HHHL")=alphaHigh; betaS("scenario15_HHHL")=betaHigh; gammaS("scenario15_HHHL")=gammaHigh; lambdaS("scenario15_HHHL")=lambdaLow;
alphaS("scenario16_HHHH")=alphaHigh; betaS("scenario16_HHHH")=betaHigh; gammaS("scenario16_HHHH")=gammaHigh; lambdaS("scenario16_HHHH")=lambdaHigh;
alphaS("scenario11_HLHL")=alphaHigh; betaS("scenario11_HLHL")=betaLow;  gammaS("scenario11_HLHL")=gammaHigh; lambdaS("scenario11_HLHL")=lambdaLow;

alphaS("scenario3_LLHL") =alphaLow;  betaS("scenario3_LLHL") =betaLow;   gammaS("scenario3_LLHL") =gammaHigh; lambdaS("scenario3_LLHL") =lambdaLow;
alphaS("scenario9_HLLL") =alphaHigh; betaS("scenario9_HLLL") =betaLow;   gammaS("scenario9_HLLL") =gammaLow;  lambdaS("scenario9_HLLL") =lambdaLow;
alphaS("scenario4_LLHH") =alphaLow;  betaS("scenario4_LLHH") =betaLow;   gammaS("scenario4_LLHH") =gammaHigh; lambdaS("scenario4_LLHH") =lambdaHigh;
alphaS("scenario7_LHHL") =alphaLow;  betaS("scenario7_LHHL") =betaHigh;  gammaS("scenario7_LHHL") =gammaHigh; lambdaS("scenario7_LHHL") =lambdaLow;

alphaS("scenario8_LHHH") =alphaLow;  betaS("scenario8_LHHH") =betaHigh;  gammaS("scenario8_LHHH") =gammaHigh; lambdaS("scenario8_LHHH") =lambdaHigh;
alphaS("scenario10_HLLH")=alphaHigh; betaS("scenario10_HLLH")=betaLow;   gammaS("scenario10_HLLH")=gammaLow;  lambdaS("scenario10_HLLH")=lambdaHigh;
alphaS("scenario13_HHLL")=alphaHigh; betaS("scenario13_HHLL")=betaHigh;  gammaS("scenario13_HHLL")=gammaLow;  lambdaS("scenario13_HHLL")=lambdaLow;
alphaS("scenario14_HHLH")=alphaHigh; betaS("scenario14_HHLH")=betaHigh;  gammaS("scenario14_HHLH")=gammaLow;  lambdaS("scenario14_HHLH")=lambdaHigh;

alphaS("scenario1_LLLL") =alphaLow;  betaS("scenario1_LLLL") =betaLow;   gammaS("scenario1_LLLL") =gammaLow;  lambdaS("scenario1_LLLL") =lambdaLow;
alphaS("scenario2_LLLH") =alphaLow;  betaS("scenario2_LLLH") =betaLow;   gammaS("scenario2_LLLH") =gammaLow;  lambdaS("scenario2_LLLH") =lambdaHigh;
alphaS("scenario5_LHLL") =alphaLow;  betaS("scenario5_LHLL") =betaHigh;  gammaS("scenario5_LHLL") =gammaLow;  lambdaS("scenario5_LHLL") =lambdaLow;
alphaS("scenario6_LHLH") =alphaLow;  betaS("scenario6_LHLH") =betaHigh;  gammaS("scenario6_LHLH") =gammaLow;  lambdaS("scenario6_LHLH") =lambdaHigh;

scalar alpha, beta, lambda, distortion;

alpha      = alphaS("%scenario%");
beta       = betaS("%scenario%");
lambda     = lambdaS("%scenario%");
distortion = gammaS("%scenario%");

* =========================================================
* DATA DEFINITIONS
* =========================================================
parameter d(t), p_base(i), p(i,t), ps(j,t), spotAvail(t);
parameter avePa(i), avePs(j), aveTa(t), ave;
parameter ua(i,t), us(j,t);
parameter distortedProb(t);
parameter valueAnnual(i,t), valueSpot(j,t);

* =========================================================
* DATA GENERATION
* =========================================================
scalar basePriceSpot /5000/, baseAvail /0.95/;

parameter seasonFactor(t), spotAvailBase(t), psBase(t), dBase(t);

loop(t,
    if(ord(t)<=10, seasonFactor(t)=0.9; spotAvailBase(t)=0.95; psBase(t)=5100; dBase(t)=6);
    if(ord(t)>10 and ord(t)<=25, seasonFactor(t)=1.0; spotAvailBase(t)=0.92; psBase(t)=5250; dBase(t)=7);
    if(ord(t)>25 and ord(t)<=35, seasonFactor(t)=0.7; spotAvailBase(t)=0.90; psBase(t)=5000; dBase(t)=4);
    if(ord(t)>35 and ord(t)<=45, seasonFactor(t)=1.4; spotAvailBase(t)=0.82; psBase(t)=5400; dBase(t)=12);
    if(ord(t)>45, seasonFactor(t)=1.3; spotAvailBase(t)=0.75; psBase(t)=5470; dBase(t)=10);
);

parameter dRaw(t);
scalar alphaSmooth /0.8/, minDemand /4/, maxDemand /12/;

loop(t, dRaw(t)=dBase(t)+uniform(-0.4,0.4));

d(t)=round(max(minDemand,min(maxDemand,dRaw('1'))));
loop(t$(ord(t)>1),
    d(t)=round(max(minDemand,min(maxDemand,
        alphaSmooth*dRaw(t)+(1-alphaSmooth)*d(t-1))));
);

loop(j,
    loop(t,
        ps(j,t)=psBase(t)+30*(ord(j)-1)+round(uniform(-25,25));
        ps(j,t)=max(4900,min(5600,ps(j,t)));
    );
);

loop(i, p_base(i)=5220+20*(ord(i)-1)+round(uniform(-20,20)));
p(i,t)=p_base(i);

loop(t,
    spotAvail(t)=spotAvailBase(t)+uniform(-0.01,0.01);
    spotAvail(t)=max(0.70,min(0.98,spotAvail(t)));
);

avePa(i)=sum(t,p(i,t))/card(t);
avePs(j)=sum(t,ps(j,t))/card(t);
ave=(sum(i,avePa(i))+sum(j,avePs(j)))/(card(i)+card(j));
aveTa(t)=(sum(i,p(i,t))+sum(j,ps(j,t)))/(card(i)+card(j));

ua(i,t)=p(i,t)-aveTa(t);
us(j,t)=ps(j,t)-aveTa(t);

distortedProb(t)=(spotAvail(t)**distortion) /
                 ((spotAvail(t)**distortion+(1-spotAvail(t))**distortion)**(1/distortion));

valueAnnual(i,t)=((ave-p(i,t))**alpha)$(p(i,t)<=ave)
                 +(-lambda*((p(i,t)-ave)**beta))$(p(i,t)>ave);

valueSpot(j,t)=((ave-ps(j,t))**alpha)$(ps(j,t)<=ave)
               +(-lambda*((ps(j,t)-ave)**beta))$(ps(j,t)>ave);

* =========================================================
* EXPORT TO EXCEL (ONE FILE PER SEED)
* =========================================================
execute_unload
    'out_%scenario%_seed%seed%.gdx'
    alpha, beta, lambda, distortion
    d, p_base, p, ps, spotAvail
    avePa, avePs, aveTa, ave
    ua, us
    distortedProb
    valueAnnual, valueSpot;

execute 'gdxxrw out_%scenario%_seed%seed%.gdx output=out_%scenario%_seed%seed%.xlsx @all';
