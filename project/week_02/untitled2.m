% Let the gravitational force acting on the object be F , so the force pulling the object forward will be F*sin(15), and so the frictional force will be µ*F*sin(15) for the first 10m. For 10-15m, the frictional force increases linearly from µ*F*sin(15) to 2µ*F*sin(15). And from 15-20m the frictional force will stay at 2µ*F*sin(15).
% So the force acting on the object is:
% From 0-10m: F*sin(15) - µ*F*sin(15)
% From 10-15m: start linearly from  F*sin(15) - µ*F*sin(15) to  F*sin(15) - 2µ*F*sin(15)
% From 15-20m: F*sin(15) - 2µ*F*sin(15)
% So, F is a piecewise linear function, then accelerate is also a piecewise linear function. Take the integral of acceleration, and we have the function for velocity.  From 0-10m, the velocity would be a linear function, from 10-15m, it is a second-order polynomial, and from 15-20m, it is a linear function.

% suppose  F*sin(15)=1 and mass m=1 then, from 0-10m, a=1-µ, then
% from 10-15m, a go from 1-µ to 1-2µ, and from 15-20m, a=1-2µ

% let simulation step dt=0.01s, 
dt=0.01;
t=0:dt:10; % let the total time be 10s
a=zeros(size(t));
v=zeros(size(t));
x=zeros(size(t));
mu=0.3; % friction coefficient
t_end = 0; % to record the time when x>20m
for i=2:length(t)
    if x(i-1)<=10
        a(i)=1-mu;
    elseif x(i-1)>10 && x(i-1)<=15
        a(i)=(1-mu)-(x(i-1)-10)*(mu/5);
    elseif x(i-1)>15 && x(i-1)<=20
        a(i)=1-2*mu;
    else
        a(i)=0; % after 20m, no more force acting on the object
        % mark t when x>20
        if x(i-1)>20 && x(i-2)<=20
            fprintf('The object reaches 20m at t=%.2f s\n', t(i-1));
            t_end = t(i-1);
        end
    end
    v(i)=v(i-1)+a(i)*dt;
    x(i)=x(i-1)+v(i)*dt;
end

% plot the a, v, x
figure;
% increase dot size for better visibility
plot(t,a,'o','MarkerSize',4);
title('Acceleration vs Time');
xlabel('Time (s)');
ylabel('Acceleration (m/s^2)');
grid on;

figure;
plot(t,v);
title('Velocity vs Time');
xlabel('Time (s)');
ylabel('Velocity (m/s)');
grid on;

figure;
plot(t,x);
title('Position vs Time');
xlabel('Time (s)');
ylabel('Position (m)');
grid on;