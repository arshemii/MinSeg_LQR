close all
clear
clc

%% Robot params

k_t = 0.323;
k_b = 0.495;
R = 5.9;
m_p = 0.312;
m_w = 0.025;
r_w = 0.021;
I_p = 0.0008;
I_cmw = 7.46e-6;
g = 9.81;
L = 0.108;

% Sensors and encoder params
GS = single(1/32768*250/180*pi);
AS = single(g/16384);
ES = single(2*pi/720);
G_bias_x = single(-411);
A_bias_y = single(500);
A_bias_z = single(500);

% Simulation params
Ts = 0.05;
a = 0.95; % Gyro dims weight

%% State space realization

M=zeros(2,2); C=M; K=M; T=zeros(2,1);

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

A0=-inv(M)*C; A1=-inv(M)*K; B0=inv(M)*T;

A(1,1)=0;A(1,2)=1;A(1,3)=0;A(1,4)=0;
A(2,1)=A1(1,1);A(2,2)=A0(1,1);A(2,3)=A1(1,2);A(2,4)=A0(1,2);
A(3,1)=0;A(3,2)=0;A(3,3)=0;A(3,4)=1;
A(4,1)=A1(2,1);A(4,2)=A0(2,1);A(4,3)=A1(2,2);A(4,4)=A0(2,2);

B(1,1)=0; B(2,1)=B0(1,1);B(3,1)=0; B(4,1)=B0(2,1);

C = eye(4,4);
 
D = zeros(4,1);

%% LQR
% state vector is: [alpha
%                   alpha_dot
%                   x
%                   x_dot]

Q1 = [190   0   0   0;
      0    80   0   0;
      0     0  100  0;
      0   0   0   50];
R1 = 0.9;


K_lqr1 = lqr(A, B, Q1, R1);
