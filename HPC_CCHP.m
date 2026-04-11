
% % Fuel constrained dynamic economic environmental dispatch of multi-energy system considering carbon capture


clear;
t1=cputime;

scalec=0.0000105;

scalep=0.0000107135;

scale=0.00000005;

mt=24;

pecmax=500;
pecmin=10;

vwelecmax=300;
vwelecmin=0;

gasmin=-300;
gasmax=300;


tdata=[ 50 300 27.42241  8.30154  0.001345  250 0.035 61.02535  -2.39928  0.006732 0.2497 0.01200    80  80  1.33779  0.060200  0.00005017  3.0     0.05  0      1000      0       2000
       100 700 84.71484  7.42890  0.002182  300 0.034 32.41775  -1.36061  0.003174 0.2480 0.01290   120 120  4.01338  0.073578  0.00013378  2.5     0.07  0      1800      0       3000 ]




nt=size(tdata,1);
for n=1:nt
   pt1mn(n)=tdata(n,1);
   pt1mx(n)=tdata(n,2);
   ac1(n)=tdata(n,3);
   bc1(n)=tdata(n,4);
   cfc1(n)=tdata(n,5);
   ec1(n)=tdata(n,6);
   fc1(n)=tdata(n,7);
   ae1(n)=tdata(n,8);
   be1(n)=tdata(n,9);
   ce1(n)=tdata(n,10);
   ee1(n)=tdata(n,11);
   fe1(n)=tdata(n,12);
   ur1(n)=tdata(n,13);
   dr1(n)=tdata(n,14);
   as(n)=tdata(n,15);
   bs(n)=tdata(n,16);
   cs(n)=tdata(n,17);
   es(n)=tdata(n,18);
   fs(n)=tdata(n,19);
   ft1mn(n)=tdata(n,20);
   ft1mx(n)=tdata(n,21);
   vt1mn(n)=tdata(n,22);
   vt1mx(n)=tdata(n,23);   
end

   
cgdata=[1250 36.0 0.0435 0.600 0.027 0.011   70 70  2000      2500      0       3000 
        2650 34.5 0.1035 2.203 0.025 0.051   70 70   800      1800      0       2000  
        1565 20.0 0.0720 2.340 0.020 0.040   60 60   800      1500      0       1500 ];


ntc=size(cgdata,1);

for m=1:ntc
   ace(m)=cgdata(m,1);
   bce(m)=cgdata(m,2);
   cce(m)=cgdata(m,3);
   dce(m)=cgdata(m,4);
   ece(m)=cgdata(m,5);
   fce(m)=cgdata(m,6);
   urc(m)=cgdata(m,7);
   drc(m)=cgdata(m,8);
   fc1mn(m)=cgdata(m,9);
   fc1mx(m)=cgdata(m,10);
   vc1mn(m)=cgdata(m,11);
   vc1mx(m)=cgdata(m,12);  
end   


 
pcmx(1)=250;
pcmn(1)=50;

pcmx(2)=125;
pcmn(2)=25;

pcmx(3)=105;
pcmn(3)=15;

% storage 1
vcp10=500;
vcp20=500;
vcp30=500;

vtp10=500;
vtp20=500;


fdata=[1 4 5000
       2 4 5000
       3 4 5500
       4 4 5500 
       5 4 5000
       6 4 5000];


mtf=size(fdata,1);   
       
for m=1:mtf
    tm(m)=fdata(m,2);
    fd1(m)=fdata(m,3);    
end


vin=5;
vr=15;
vout=25;


k1=1.5;
kp1=5;
kr1=16;
kw=0.07;

h=(vr/vin)-1;

cc1=15;


pwr1=700;
pwr2=500;

mn=6;    %%input('Mean:');
sd=0.6;  %%input('Standard deviation:');
psr1=500; %%input('Rated solar power (MW):');
psr2=300; %%input('Rated solar power (MW):');

gc=150; %%input('Certain irradiance point:');
gstd=1000;   %%input('Standard irradiance:');
% kd=1.6;  %%input('Direct cost coefficient:');
rn=3;   %%input('Reserve cost coefficient:'); 
pn=1.5;  %%input('Penalty cost coefficient:');
kd=0.06;



 pd1=[1300
        1300
        1400
        1400
        1600
        1600
        1700
        1700
        1800
        1800
        1900
        1900
        1800
        1800
        1700
        1600
        1500
        1400
        1400
        1300
        1300
        1300
        1200
        1200]
    
hd1=[700
   700
   710
   710
   720
   720
   720
   730
   730
   740
   750
   750
   750
   750
   740
   740
   740
   740
   730
   730
   730
   730
   730
   720]

cd1 =[  800
         850
         850
         950
         950
        1050
        1050
        1150
        1150
        1200
        1200
        1200
        1250
        1250
        1250
        1050
        1050
        1050
         950
         950
         950
         900
         900
         900]
gd1=[  200
   200
   210
   210
   220
   210
   220
   230
   230
   240
   250
   250
   240
   240
   230
   220
   210
   220
   220
   210
   210
   210
   200
   210]
gd1=gd1+700;
     
     % % % % % % % % % % scenario 1

pd1=pd1;
hd1=hd1;
cd1=cd1;

% % % % % % % % % % % % scenario 2

% pd1=pd2
% hd1=hd2;
% cd1=cd2;

% % % % % % % % scenario 3
% 
% pd1=pd3
% hd1=hd3;
% cd1=cd3;


pd1(1)=pd1(1)+0.15*pd1(13);
pd1(2)=pd1(2)+0.15*pd1(14);
pd1(3)=pd1(3)+0.15*pd1(15);
pd1(4)=pd1(4)+0.15*pd1(16);

pd1(13)=0.85*pd1(13);
pd1(14)=0.85*pd1(14);
pd1(15)=0.85*pd1(15);
pd1(16)=0.85*pd1(16);


hd1(1)=hd1(1)+0.15*hd1(13);
hd1(2)=hd1(2)+0.15*hd1(14);
hd1(3)=hd1(3)+0.15*hd1(15);
hd1(4)=hd1(4)+0.15*hd1(16);

hd1(13)=0.85*hd1(13);
hd1(14)=0.85*hd1(14);
hd1(15)=0.85*hd1(15);
hd1(16)=0.85*hd1(16);

cd1(1)=cd1(1)+0.15*cd1(12);
cd1(2)=cd1(2)+0.15*cd1(13);
cd1(3)=cd1(3)+0.15*cd1(14);
cd1(4)=cd1(4)+0.15*cd1(15);

cd1(12)=0.85*cd1(12);
cd1(13)=0.85*cd1(13);
cd1(14)=0.85*cd1(14);
cd1(15)=0.85*cd1(15);

gd1(1)=gd1(1)+0.15*gd1(13);
gd1(2)=gd1(2)+0.15*gd1(14);
gd1(3)=gd1(3)+0.15*gd1(15);
gd1(4)=gd1(4)+0.15*gd1(16);

gd1(13)=0.85*gd1(13);
gd1(14)=0.85*gd1(14);
gd1(15)=0.85*gd1(15);
gd1(16)=0.85*gd1(16);

% % % % % % % % % normal case

% normal case

vwmax=[15.1443
   17.1517
   17.3430
   18.4926
   17.6864
   17.8942
   15.2154
   14.8340
   13.9057
   10.8580
   11.4445
   13.0203
   12.2957
   11.4776
   12.2372
   22.9399
   22.2887
   22.7258
   22.4664
   22.4809
   22.2936
   22.1094
  20.8768
   21.7986];
 

vwmin=[ 6.4264
    8.9710
   10.2651
   12.0331
   6.3382
   12.1123
   9.0075
   7.3656
    6.5125
    5.8756
    6.2119
    5.0470
    6.1142
    7.0731
    6.3986
    5.2906
    10.9912
   12.7213
    5.9390
    5.7025
    5.5213
    6.6214
    6.9544
    5.7300];


grmax= 1.0e+03 *[   0
         0
         0
         0
         0
         0
    0.5106
    0.7286
    0.7982
    0.9424
    0.9946
    0.9466
    0.9069
    0.7380
    0.6500
    0.2695
    0.2978
         0
         0
         0
         0
         0
         0
         0 ];
     
     grmin= 1.0e+03 *[    0
         0
         0
         0
         0
         0
    0.4184
    0.5886
    0.7462
    0.8260
    0.9663
    0.9219
    0.7720
    0.6410
    0.5708
    0.2146
    0.2029
         0
         0
         0
         0
         0
         0
         0] ;

stw=[ 1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1];

sts=[ 1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1
     1];

     
 temp=[23
    23
    24
    25
    25
    25
    26
    27
    27
    28
    29
    29
    29
    28
    28
    27
    26
    25
    24
    24
    24
    24
    23
    23];   
  
  

   
hdata=[240 9.5 0.01040 300 500 1.50e5
       260 8.5 0.00986 350 700 1.85e5;
       250 9.8 0.01140 500 900 2.50e5]
   



   
nh=size(hdata,1);

for n=1:nh
    ah(n)=hdata(n,1);
    bh(n)=hdata(n,2);
    ch(n)=hdata(n,3);
    phmn(n)=hdata(n,4);
    phmx(n)=hdata(n,5);
    wh(n)=hdata(n,6);
end

mt=24;

month=1;
  
 i=1;
 
 
 dev1=1;   
    while (dev1~=0)
       ev_charge1=0;
        for k=1:mt
            if  ((k>=18) && (k<=24))
                pevp11(i,k)=unifrnd(-130,0);
            else
                pevp11(i,k)=0;
            end                       
            ev_charge1 = ev_charge1 + pevp11(i,k);
        end
        charge_diff1=-750-ev_charge1;
        
        if (abs(charge_diff1)<0.05)
            dev1=0;
        else
            dev1=1;
        end
    end  

    dev1
    
dev2=1;   
    while (dev2~=0)
       ev_charge2=0;
        for k=1:mt
            if  ((k>=18) && (k<=24))
                pevp12(i,k)=unifrnd(-170,0);
            else
                pevp12(i,k)=0;
            end                       
            ev_charge2 = ev_charge2 + pevp12(i,k);
        end
        charge_diff2=-1000-ev_charge2;
        
        if (abs(charge_diff2)<0.05)
            dev2=0;
        else
            dev2=1;
        end
    end      
    dev2

   

dwp1=100;
    ni1=0;
    while (abs(dwp1)>=0.05)
        ni1=ni1+1;
        wp1=0;
        for m=1:mt
            php1(i,m)=unifrnd(300,phmx(1));         
            wp1=wp1+(ah(1)/100+(bh(1)/1000)*php1(i,m)+(ch(1)/1000000)*(php1(i,m)^2));
        end
        dwp1=(wh(1)/1000-wp1);
         dwp1;
    end
    ni1
    dwp1


dwp2=100;
    ni2=0;
    while (abs(dwp2)>=0.05)
        ni2=ni2+1;
        wp2=0;
        for m=1:mt
            php2(i,m)=unifrnd(520,phmx(2));         
            wp2=wp2+(ah(2)/100+(bh(2)/1000)*php2(i,m)+(ch(2)/1000000)*(php2(i,m)^2));
        end
        dwp2=(wh(2)/1000-wp2);
         dwp2;
    end
    ni2
    dwp2

    
    dwp3=100;
    ni3=0;
    while (abs(dwp3)>=0.03)
        ni3=ni3+1;
         wp3=0;
        for m=1:mt
            php3(i,m)=unifrnd(700,phmx(3));           
            wp3=wp3+(ah(3)/100+(bh(3)/1000)*php3(i,m)+(ch(3)/1000000)*(php3(i,m))^2);
        end
        dwp3=wh(3)/1000-wp3;
          dwp3;
    end
    ni3
dwp3



  dpp1=1;
   while (dpp1~=0)       
   
      
       
 dh=1;
   while (dh~=0)       
   
       
  gr(i,1)=unifrnd(grmin(1),grmax(1));
   if gr(i,1)<gc
     pgs11(i,1)=psr1*(gr(i,1)^2/(gstd*gc));
     pgs12(i,1)=psr2*(gr(i,1)^2/(gstd*gc));  
      else
    pgs11(i,1)=psr1*(gr(i,1)/gstd); 
    pgs12(i,1)=psr2*(gr(i,1)/gstd); 
   end

            pc11(i,1)=unifrnd(pcmn(1),pcmx(1));
            fc11(i,1)=(pc11(i,1))/0.3;
            hr11(i,1)=fc11(i,1)*0.8*(1-0.3);
            hrac11(i,1)=hr11(i,1)/0.7;
            hrh11(i,1)=hr11(i,1)/0.8;

        
            pc12(i,1)=unifrnd(pcmn(2),pcmx(2));
            fc12(i,1)=(pc12(i,1))/0.3;
            hr12(i,1)=fc12(i,1)*0.8*(1-0.3);
            hrac12(i,1)=hr12(i,1)/0.7;
            hrh12(i,1)=hr12(i,1)/0.8;
             
            pc13(i,1)=unifrnd(pcmn(3),pcmx(3));
            fc13(i,1)=(pc13(i,1))/0.3;
            hr13(i,1)=fc13(i,1)*0.8*(1-0.3);
            hrac13(i,1)=hr13(i,1)/0.7;
            hrh13(i,1)=hr13(i,1)/0.8;

       
        
       dvh(i,1)=hd1(1)-(hrh11(i,1)+hrh12(i,1)+hrh13(i,1)); 
        dvh;
        if (abs(dvh(i,1))<=0.5)
             dh=0; 
         else
             dh=1;
         end
         end
   dvh;
        dh; 
       dc=1;
   while (dc~=0)
        pec(i,1)=unifrnd(pecmin,pecmax); 
                
          dvc(i,1)=cd1(1)-(0.9*pec(i,1)+hrac11(i,1)+hrac12(i,1)+hrac13(i,1));
         dvc;
          if (abs(dvc(i,1))<=1)       
            dc=0;
        else
            dc=1;
          end
         dvc;
   end
       
      dc; 
        
      
       fcth(i,1)=fc11(i,1)+fc12(i,1)+fc13(i,1);     
      co2h(i,1)=2.42*(fcth(i,1));            
     pcch(i,1)=(0.0088*(co2h(i,1)/0.044))/0.9;
     
     
      
        ptp11(i,1)=unifrnd(pt1mn(1),pt1mx(1));
    ptp12(i,1)=unifrnd(pt1mn(2),pt1mx(2));
     
      fcpc11(i,1)=(as(1)+bs(1)*ptp11(i,1)+cs(1)*ptp11(i,1)^2+abs(es(1)*sin(fs(1)*(pt1mn(1)-ptp11(i,1)))));
          fcpc12(i,1)=(as(2)+bs(2)*ptp12(i,1)+cs(2)*ptp12(i,1)^2+abs(es(2)*sin(fs(2)*(pt1mn(2)-ptp12(i,1)))));
          
        fctt(i,1)=fcpc11(i,1)+fcpc12(i,1) ;
        
        co2t(i,1)=2.42*fctt(i,1);
      
     pcct(i,1)=(0.0088*(co2t(i,1)/0.044))/0.9;
        
     
      vwelectroh(i,1)=unifrnd(vwelecmin,vwelecmax);   
   mpwelectroh(i,1)= (vwelectroh(i,1)*997)/18;   
   pelectroh(i,1)=(mpwelectroh(i,1)*0.0667)/0.9;
    
    methaneh(i,1)=(mpwelectroh(i,1))/4;
   gash(i,1)=0.223*methaneh(i,1);
        
    vwelectrot(i,1)=unifrnd(vwelecmin,vwelecmax);   
   mpwelectrot(i,1)= (vwelectrot(i,1)*997)/18;   
   pelectrot(i,1)=(mpwelectrot(i,1)*0.0667)/0.9;
    
    methanet(i,1)=(mpwelectrot(i,1))/4;
   gast(i,1)=0.223*methanet(i,1);
   

       
      gasstorage(i,1)=-gd1(1)+gash(i,1)+gast(i,1); 
       
          
           
   
          
          vw1(i,1)=unifrnd(vwmin(1),vwmax(1));
        if ((vw1(i,1)<vin)|(vw1(i,1)>vout))
            pwp11(i,1)=0*stw(1);
            pwp12(i,1)=0*stw(1);
        
        else
            if  ((vw1(i,1)>=vin)&(vw1(i,1)<=vr))
                   pwp11(i,1)=pwr1*((vw1(i,1)-vin)/(vr-vin))*stw(1);
                   pwp12(i,1)=pwr2*((vw1(i,1)-vin)/(vr-vin))*stw(1);
                   
                   
               else
                   if ((vw1(i,1)>=vr)&(vw1(i,1)<=vout))
                       pwp11(i,1)=pwr1*stw(1);
                       pwp12(i,1)=pwr2*stw(1);
                    
                   end
               end
            
        end
        
        
        pg1(i,1)=(pc11(i,1)+pc12(i,1)+pc13(i,1)+pevp11(i,1)+pevp12(i,1)+pwp11(i,1)+pwp12(i,1)+pgs11(i,1)+pgs12(i,1))+php1(i,1)+php2(i,1)+php3(i,1)+ptp11(i,1)+ptp12(i,1);
          dvp(i,1)=pd1(1)+pec(i,1)+pcch(i,1)+pcct(i,1)+pelectroh(i,1)+pelectrot(i,1)-pg1(i,1);
         
           if (abs(dvp(i,1))<=1)
             dpp1=0;
         else
             dpp1=1;             
        end
%    dvp
       end

 
   dpp1
   
 for m=2:24
     m;
    dpp1=1;
   while (dpp1~=0)
              
   
           
        dh=1;
          while (dh~=0)
              
          gr(i,m)=unifrnd(grmin(m),grmax(m));
   if gr(i,m)<gc
     pgs11(i,m)=psr1*(gr(i,m)^2/(gstd*gc));
     pgs12(i,m)=psr2*(gr(i,m)^2/(gstd*gc));  
      else
    pgs11(i,m)=psr1*(gr(i,m)/gstd); 
     pgs12(i,m)=psr2*(gr(i,m)/gstd); 
   end
         
    
       
              dp1=1;
              while (dp1~=0)
                  pc11(i,m)=unifrnd(pcmn(1),pcmx(1));
                  if (pc11(i,m)>pc11(i,(m-1)))
                      urc1=pc11(i,m)-pc11(i,(m-1));
                     
                      if (urc1>urc(1))
                          dp1=1;  
                      else
                          dp1=0;
                      end
                  elseif (pc11(i,m)<pc11(i,(m-1)))
                      drc1=-pc11(i,m)+pc11(i,(m-1));
                      if (drc1>drc(1))
                          dp1=1;
                      else
                          dp1=0;
                      end
                  end
              end 
              fc11(i,m)=(pc11(i,m))/0.3;
            hr11(i,m)=fc11(i,m)*0.8*(1-0.3);
            hrac11(i,m)=hr11(i,m)/0.7;
            hrh11(i,m)=hr11(i,m)/0.8;
       
              dp2=1;
              while (dp2~=0)
                  pc12(i,m)=unifrnd(pcmn(2),pcmx(2));
                  if (pc12(i,m)>pc12(i,(m-1)))
                      urc2=pc12(i,m)-pc12(i,(m-1));
                      if (urc2>urc(2))
                          dp2=1;  
                      else
                          dp2=0;
                      end
                  elseif (pc12(i,m)<pc12(i,(m-1)))
                      drc2=-pc12(i,m)+pc12(i,(m-1));
                      if (drc2>drc(2))
                          dp2=1;
                      else
                          dp2=0;
                      end
                  end
            end 
            fc12(i,m)=(pc12(i,m))/0.3;
            hr12(i,m)=fc12(i,m)*0.8*(1-0.3);
            hrac12(i,m)=hr12(i,m)/0.7;
            hrh12(i,m)=hr12(i,m)/0.8;
       
        
             dp3=1;
             while (dp3~=0)
                  pc13(i,m)=unifrnd(pcmn(3),pcmx(3));
                  if (pc13(i,m)>pc13(i,(m-1)))
                      urc3=pc13(i,m)-pc13(i,(m-1));
                      if (urc3>urc(3))
                          dp3=1;  
                      else
                          dp3=0;
                      end
                  elseif (pc13(i,m)<pc13(i,(m-1)))
                      drc3=-pc13(i,m)+pc13(i,(m-1));
                      if (drc3>drc(3))
                          dp3=1;
                      else
                          dp3=0;
                      end
                  end
             end 
             
            fc13(i,m)=(pc13(i,m))/0.3;
            hr13(i,m)=fc13(i,m)*0.8*(1-0.3);
            hrac13(i,m)=hr13(i,m)/0.7;
            hrh13(i,m)=hr13(i,m)/0.8;
             

                   
        dvh(i,m)=hd1(m)-(hrh11(i,m)+hrh12(i,m)+hrh13(i,m)); 
        
        if (abs(dvh(i,m))<=0.5)
             dh=0; 
         else
             dh=1;
        end
         dvh(i,m);
  
          end    
             
   dh;
   
    dc=1;
          while (dc~=0)
 pec(i,m)=unifrnd(pecmin,pecmax); 
   
      dvc(i,m)=cd1(m)-(0.9*pec(i,m)+hrac11(i,m)+hrac12(i,m)+hrac13(i,m));
         
           if (abs(dvc(i,m))<=2)        
            dc=0;
        else
            dc=1;
           end
          dvc(i,m);
          end
     dc;
 
           fcth(i,m)=fc11(i,m)+fc12(i,m)+fc13(i,m);     
      co2h(i,m)=2.42*(fcth(i,m));            
     pcch(i,m)=(0.0088*(co2h(i,m)/0.044))/0.9;   
     
     
        dp11=1;
        while (dp11~=0)
            ptp11(i,m)=unifrnd(pt1mn(1),pt1mx(1));
            if (ptp11(i,m)>ptp11(i,(m-1)))
                url1=ptp11(i,m)-ptp11(i,(m-1));
                if (url1>ur1(1))
                    dp11=1;
                   
                else
                    dp11=0;
                end
            elseif (ptp11(i,m)<ptp11(i,(m-1)))
                drl1=-ptp11(i,m)+ptp11(i,(m-1));
                if (drl1>dr1(1))
                    dp11=1;
                    
                else
                    dp11=0;
                end
            end
        end
        dp12=1;
        while (dp12~=0)
            ptp12(i,m)=unifrnd(pt1mn(2),pt1mx(2));
            if (ptp12(i,m)>ptp12(i,(m-1)))
                url2=ptp12(i,m)-ptp12(i,(m-1));
                if (url2>ur1(2))
                    dp12=1;
                   
                else
                    dp12=0;
                end
            elseif (ptp12(i,m)<ptp12(i,(m-1)))
                drl2=-ptp12(i,m)+ptp12(i,(m-1));
                if (drl2>dr1(2))
                    dp12=1;
                    
                else
                    dp12=0;
                end
            end
        end
        
         fcpc11(i,m)=(as(1)+bs(1)*(ptp11(i,m)/1000)+cs(1)*(ptp11(i,m)/1000)^2+abs(es(1)*sin(fs(1)*((pt1mn(1)-ptp11(i,m))/1000))));
         fcpc12(i,m)=(as(2)+bs(2)*(ptp12(i,m)/1000)+cs(2)*(ptp12(i,m)/1000)^2+abs(es(2)*sin(fs(2)*((pt1mn(2)-ptp12(i,m))/1000))));
        
           fctt(i,m)=fcpc11(i,m)+fcpc12(i,m);
          
          co2t(m)=2.42*fctt(m);
      
     pcct(m)=(0.0088*(co2t(m)/0.044))/0.9;
     
     
     vwelectroh(i,m)=unifrnd(vwelecmin,vwelecmax);   
   mpwelectroh(i,m)= (vwelectroh(i,m)*997)/18;   
   pelectroh(i,m)=(mpwelectroh(i,m)*0.0667)/0.9;
    
    methaneh(i,m)=(mpwelectroh(i,m))/4;
   gash(i,m)=0.223*methaneh(i,m);
        
    vwelectrot(i,m)=unifrnd(vwelecmin,vwelecmax);   
   mpwelectrot(i,m)= (vwelectrot(i,m)*997)/18;   
   pelectrot(i,m)=(mpwelectrot(i,m)*0.0667)/0.9;
    
    methanet(i,m)=(mpwelectrot(i,m))/4;
   gast(i,m)=0.223*methanet(i,m);
   


       
      gasstorage(i,m)=-gd1(m)+gash(i,m)+gast(i,m); 
       
     
     
         
           vw1(i,m)=unifrnd(vwmin(m),vwmax(m));
        if ((vw1(i,m)<vin)||(vw1(i,m)>vout))
            pwp11(i,m)=0*stw(m);
            pwp12(i,m)=0*stw(m);           
        else
            if  ((vw1(i,m)>=vin)&&(vw1(i,m)<=vr))
                   pwp11(i,m)=pwr1*((vw1(i,m)-vin)/(vr-vin))*stw(m);
                   pwp12(i,m)=pwr2*((vw1(i,m)-vin)/(vr-vin))*stw(m);
                                  
               else
                   if ((vw1(i,m)>=vr)&&(vw1(i,m)<=vout))
                       pwp11(i,m)=pwr1*stw(m);
                       pwp12(i,m)=pwr2*stw(m);
                     
                   end
               end
            
        end
         
      pg1(i,m)=(pc11(i,m)+pc12(i,m)+pc13(i,m)+pevp11(i,m)+pevp12(i,m)+pwp11(i,m)+pwp12(i,m)+pgs11(i,m)+pgs12(i,m))+php1(i,m)+php2(i,m)+php3(i,m)+ptp11(i,m)+ptp12(i,m);
          dvp(i,m)=pd1(m)+pec(i,m)+pcch(i,m)+pcct(i,m)+pelectroh(i,m)+pelectrot(i,m)-pg1(i,m);
         
           if (abs(dvp(i,m))<=1)
             dpp1=0;
         else
             dpp1=1;             
        end
   
       end
   
   m
 end


  
  
 
tcc(i)=0;

for m=1:24
    tcc(i)=tcc(i)+0.5*(fc11(i,m)+fc12(i,m)+fc13(i,m)); 
end    

tfcp(i)=0;
for m=1:mt
    c=(fc1(1)/1000)*(pt1mn(1)-ptp11(i,m));
    d=ec1(1)*sin(c);
    tfcp(i)=tfcp(i)+ac1(1)+bc1(1)*(ptp11(i,m)/1000)+cfc1(1)*(ptp11(i,m)/1000)^2+abs(d);
    c=(fc1(2)/1000)*(pt1mn(2)-ptp12(i,m));
    d=ec1(2)*sin(c);
    tfcp(i)=tfcp(i)+ac1(2)+bc1(2)*(ptp12(i,m)/1000)+cfc1(2)*(ptp12(i,m)/1000)^2+abs(d);
end


tw(i)=0;
ts(i)=0;
  for m=1:24
      tw(i)=tw(i)+kw*(pwp11(i,m)+pwp12(i,m));
      ts(i)=ts(i)+kd*(pgs11(i,m)+pgs12(i,m));
  end


tfct=tw(i)+ts(i)+tcc(i)+tfcp(i);
 

 tfep(i)=0;
    for m=1:mt
        dc=0.5*fe1(1)*(ptp11(i,m)/1000);
        tfep(i)=tfep(i)+(0.5*ae1(1)/10+0.5*be1(1)*(ptp11(i,m)/1000)+0.5*ce1(1)*(ptp11(i,m)/1000)^2+0.5*ee1(1)*exp(dc));
        dc=0.5*fe1(2)*(ptp12(i,m)/1000);
        tfep(i)=tfep(i)+(0.5*ae1(2)/10+0.5*be1(2)*(ptp12(i,m)/1000)+0.5*ce1(2)*(ptp12(i,m)/1000)^2+0.5*ee1(2)*exp(dc));
        tfep(i)=tfep(i)+0.01*(fc11(i,m)+fc12(i,m)+fc13(i,m));
    end



tfcp
tcc
tfct
tfep
pc11
pc12
pc13

hrh11
hrh12
hrh13

hrac11
hrac12
hrac13

pevp11
pevp12

pwp11
pwp12

pgs11
pgs12

php1
php2
php3
ptp11
ptp12

pec
pcch
pcct

pelectroh
pelectrot


hr11
hr12
hr13

fc11
fc12
fc13
fcth
co2h

fctt
co2t


gash
gast
gasstorage

 
 methanet
 methaneh
 
 vwelectroh
vwelectrot

tw
ts
tcc
tfcp
tfct
tfep

dvf=1;
while (dvf~=0)
for n=1:mtf
          dfp1=1;
      while (dfp1~=0)
          fcnp11(i,n)=unifrnd(fc1mn(1),fc1mx(1));
          fcnp12(i,n)=unifrnd(fc1mn(2),fc1mx(2));
          fcnp13(i,n)=unifrnd(fc1mn(3),fc1mx(3));        
            
          ftnp11(i,n)=unifrnd(ft1mn(1),ft1mx(1));
          
          fgt1=fcnp11(i,n)+fcnp12(i,n)+fcnp13(i,n)+ftnp11(i,n);

          ftnp12(i,n)=fd1(n)-fgt1;
          if ((ftnp12(i,n)>=ft1mn(2))&&(ftnp12(i,n)<=ft1mx(2)))
              dfp1=0; 
          else
              dfp1=1;
          end
      end
end  
  
 dfp1;
 

     fcc11=0;
      for n=1:4
          fcc11=fcc11+(fc11(i,n));
      end
            
      
       vcp11(i,1)= vcp10+fcnp11(i,1)-fcc11;  
       if ((vcp11(i,1)>=vc1mn(1))&& (vcp11(i,1)<=vc1mx(1)))
           dvc11=0;
       else
           dvc11=1;
       end
       
      for mm=2:6
          fcc12=0;
          for m=1:4
              n=4+m;
              fcc12=fcc12+(fc11(i,n));
          end
      
          vcp11(i,mm)= vcp11(i,(mm-1))+fcnp11(i,mm)-fcc12;  
          if ((vcp11(i,mm)>=vc1mn(1))&& (vcp11(i,mm)<=vc1mx(1)))
              dvc112(mm)=0;
          else
              dvc112(mm)=1;
          end
      end
      
      dvc12=0;
      for mm=2:6
          if (dvc112(mm)>dvc12)
              dvc12=dvc112(mm);
          end
      end
      
       fcc21=0;
      for n=1:4
          fcc21=fcc21+(fc12(i,n));
      end
            
       vcp12(i,1)= vcp20+fcnp12(i,1)-fcc21;  
       if ((vcp12(i,1)>=vc1mn(2))&& (vcp12(i,1)<=vc1mx(2)))
           dvc21=0;
       else
           dvc21=1;
       end
       
      for mm=2:6
          fcc22=0;
          for m=1:4
              n=4+m;
              fcc22=fcc22+(fc12(i,n));
          end
      
          vcp12(i,mm)= vcp12(i,(mm-1))+fcnp12(i,mm)-fcc22;  
          if ((vcp12(i,mm)>=vc1mn(2))&& (vcp12(i,mm)<=vc1mx(2)))
              dvc212(mm)=0;
          else
              dvc212(mm)=1;
          end
      end
      
      dvc22=0;
      for mm=2:6
          if (dvc212(mm)>dvc22)
              dvc22=dvc212(mm);
          end
      end 
      
      
      
    fcc31=0;
      for n=1:4
          fcc31=fcc31+(fc13(i,n));
      end
            
       vcp13(i,1)= vcp30+fcnp13(i,1)-fcc31;  
       if ((vcp13(i,1)>=vc1mn(3))&& (vcp13(i,1)<=vc1mx(3)))
           dvc31=0;
       else
           dvc31=1;
       end
       
      for mm=2:6
          fcc32=0;
          for m=1:4
              n=4+m;
              fcc32=fcc32+(fc13(i,n));
          end
      
          vcp13(i,mm)= vcp13(i,(mm-1))+fcnp13(i,mm)-fcc32;  
          if ((vcp13(i,mm)>=vc1mn(3))&& (vcp13(i,mm)<=vc1mx(3)))
              dvc312(mm)=0;
          else
              dvc312(mm)=1;
          end
      end
      
      dvc32=0;
      for mm=2:6
          if (dvc312(mm)>dvc32)
              dvc32=dvc312(mm);
          end
      end 


      fcp11=0;
      for n=1:4
          fcp11=fcp11+(as(1)+bs(1)*(ptp11(i,n)/1000)+cs(1)*(ptp11(i,n)/1000)^2+abs(es(1)*sin(fs(1)*((pt1mn(1)-ptp11(i,n))/1000))));
      end
            
       vtp11(i,1)= vtp10+ftnp11(1)-fcp11;  
       if ((vtp11(i,1)>=vt1mn(1))&& (vtp11(i,1)<=vt1mx(1)))
           dv11=0;
       else
           dv11=1;
       end
       
      for mm=2:6
          fcp12=0;
          for m=1:4
              n=4+m;
              fcp12=fcp12+(as(1)+bs(1)*(ptp11(i,n)/1000)+cs(1)*(ptp11(i,n)/1000)^2+abs(es(1)*sin(fs(1)*((pt1mn(1)-ptp11(i,n))/1000))));
          end
      
          vtp11(i,mm)= vtp11(i,(mm-1))+ftnp11(i,mm)-fcp12;  
          if ((vtp11(i,mm)>=vt1mn(1))&& (vtp11(i,mm)<=vt1mx(1)))
              dv122(mm)=0;
          else
              dv122(mm)=1;
          end
      end
      
      dv12=0;
      for mm=2:6
          if (dv122(mm)>dv12)
              dv12=dv122(mm);
          end
      end
      
      
       fcp21=0;
      for n=1:4
          fcp21=fcp21+(as(2)+bs(2)*(ptp12(i,n)/1000)+cs(2)*(ptp12(i,n)/1000)^2+abs(es(2)*sin(fs(2)*((pt1mn(2)-ptp12(i,n))/1000))));
      end
            
       vtp12(i,1)= vtp20+ftnp12(i,1)-fcp11;  
       if ((vtp12(i,1)>=vt1mn(2))&& (vtp12(i,1)<=vt1mx(2)))
           dv21=0;
       else
           dv21=1;
       end
       
      for mm=2:6
          fcp22=0;
          for m=1:4
              n=4+m;
              fcp22=fcp22+(as(2)+bs(2)*(ptp12(i,n)/1000)+cs(2)*(ptp12(i,n)/1000)^2+abs(es(2)*sin(fs(2)*((pt1mn(2)-ptp12(i,n))/1000))));
          end
      
          vtp12(i,mm)= vtp12(i,(mm-1))+ftnp12(i,mm)-fcp22;  
          if ((vtp12(i,mm)>=vt1mn(2))&& (vtp12(i,mm)<=vt1mx(2)))
              dv212(mm)=0;
          else
              dv212(mm)=1;
          end
      end
      
      dv22=0;
      for mm=2:6
          if (dv212(mm)>dv22)
              dv22=dv212(mm);
          end
      end
      
      
      

      
    if ((dvc11==0)&&(dvc12==0))&&((dvc21==0)&&(dvc22==0))&&((dvc31==0)&&(dvc32==0)&&((dv11==0)&&(dv12==0))&&((dv21==0)&&(dv22==0)))
            dvf=0;
        else
            dvf=1;
        end
  end        
  
tfcp
tcc
tfct
tfep
pc11
pc12
pc13

hrh11
hrh12
hrh13

hrac11
hrac12
hrac13

pevp11
pevp12

pwp11
pwp12

pgs11
pgs12

php1
php2
php3
ptp11
ptp12

pec
pcch
pcct

pelectroh
pelectrot

methaneh
methanet

co2h
co2t


hr11
hr12
hr13

fc11
fc12
fc13
fcth
co2h

fctt
co2t


gash
gast
gasstorage

vwelectroh
vwelectrot

fcnp11
fcnp12
fcnp13

vcp11
vcp12
vcp13

ftnp11
ftnp12

vtp11
vtp12

tw
ts
tcc
tfcp
tfct
tfep