f1 = -200;
f2 = -15;
y = 9;
d1 = 40;
d2 = 60;
d3 = 100;

ra = [y;0];
rb = [y;-0.25];
rc = [y;-0.35];
P1 = [1,d1; 0,1];
r0a = P1*ra;
r0b = P1*rb;
r0c = P1*rc;

figure
% axis and lenses
plot([0,100],[0,0],'k')
hold on
plot([d1,d1],[-10,10],'k')
plot([d2,d2],[-10,10],'k')

% rays
plot([0,d1],[ra(1),r0a(1)],'r')
plot([0,d1],[rb(1),r0b(1)],'b')
plot([0,d1],[rc(1),r0c(1)],'g')
P1 = [1,d1; 0,1];
L1 = [1,0;-1/f1,1];
P2 = [1,d2-d1;0,1];

r1a = L1*P1*ra;
r2a = P2*r1a;
r1b = L1*P1*rb;
r2b = P2*r1b;
r1c = L1*P1*rc;
r2c = P2*r1c;

plot([d1,d2],[r1a(1),r2a(1)],'r')
plot([d1,d2],[r1b(1),r2b(1)],'b')
plot([d1,d2],[r1c(1),r2c(1)],'g')

P3 = [1,d3-d2;0,1];
L2 = [1,0;-1/f2,1];

r3a = L2*r2a;
r4a = P3*r3a;
r3b = L2*r2b;
r4b = P3*r3b;
r3c = L2*r2c;
r4c = P3*r3c;

plot([d2,d3],[r2a(1),r4a(1)],'r')
plot([d2,d3],[r2b(1),r4b(1)],'b')
plot([d2,d3],[r2c(1),r4c(1)],'g')