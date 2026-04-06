%%
clear
clc
%%

% Obtained from SolidWorks
m_axle = 0.78 /1000;
m_motor = 76.66 / 1000;
m_connector = 1.23 /1000;
m_brick = 23.49 /1000;
m_arduino = 16.58 / 1000;
m_battery = 64.3 / 1000;

m_pend = m_battery + m_arduino + m_brick + m_connector + ...
    m_motor + m_axle;
Km = 0.312 / m_pend;

m_axle = m_axle* Km;
m_motor = m_motor*Km;
m_connector = m_connector*Km;
m_brick = m_brick*Km;
m_arduino = m_arduino* Km;
m_battery = m_battery*Km;
m_wheel = 25/2000;
ts = 0.01;

%% parameters
Rm=5.263; %ohms
kb=0.495; %Vs/rad2deg
kt=0.323; %Nm/A
bm=0.0006; %Nms/rad (viscous friction)
Lm=0.0047; %H
Jm=0.0013; %kgm^2
Tf=0.0073; %Nm (columb friction)
k_t=0.323;
k_b=0.495;
R=5.9;
m_p=0.312;
m_w=0.025;
r_w=0.021;
I_p=0.0008;
I_cmw=7.46e-6;
g=9.81;
L=0.108;

%%
M=zeros(2,2);
C=M;
K=M;
T=zeros(2,1);
M(1,1)=I_p+L^2*m_p;
M(1,2)=L*m_p;
M(2,1)=L*m_p;
M(2,2)=(I_cmw/(r_w^2)+m_p+m_w);
C(1,1)=k_b*k_t/R;
C(1,2)=-k_b*k_t/R/r_w;
C(2,1)=-k_b*k_t/R/r_w;
C(2,2)=k_b*k_t/R/(r_w^2);
K(1,1)=-g*L*m_p;
T(1,1)=-k_t/R;
T(2,1)=k_t/R/r_w;
A0=-inv(M)*C;
A1=-inv(M)*K;
B0=inv(M)*T;
A(1,1)=0;A(1,2)=1;A(1,3)=0;A(1,4)=0;
A(2,1)=A1(1,1);A(2,2)=A0(1,1);A(2,3)=A1(1,2);A(2,4)=A0(1,2);
A(3,1)=0;A(3,2)=0;A(3,3)=0;A(3,4)=1;
A(4,1)=A1(2,1);A(4,2)=A0(2,1);A(4,3)=A1(2,2);A(4,4)=A0(2,2);

B(1,1)=0;B(2,1)=B0(1,1);B(3,1)=0;B(4,1)=B0(2,1);

C=eye(4,4);

D=zeros(4,1);

Q=zeros(4,4);
Q(1,1)=190;
Q(2,2)=80;
Q(3,3)=100;
Q(4,4)=100;
R=1;
K=lqr(A,B,Q,R);
K = K.*[1 1 -1 -1];



%%
% KKKK=[-83.5 -13.734 10 52.916];  K for prof
% A=[0 1 0 0;268.53 -121.82 0 5800.9;0 0 0 1;-25.566 15.244 0 -725.93];
% B=[0;-246.1;0;30.797];
% C=eye(4);
% D=zeros(4,1);
% Q=[100 0 0 0;0 100 0 0;0 0 100 0;0 0 0 100];
% R=1;
% x0=[0;0;0;0];



