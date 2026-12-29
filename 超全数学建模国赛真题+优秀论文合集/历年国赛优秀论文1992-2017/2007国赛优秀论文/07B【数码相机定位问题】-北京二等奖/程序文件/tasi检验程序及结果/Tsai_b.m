% f = Tsai_8b(params, params_const, xw, yw, zw, X, Y)
%
%

function f = Tsai_b(params, params_const, xw, yw, zw, X, Y)

    f  = params(1);
	Tz = params(2);
	k1 = params(3);

	r4 = params_const(1);
	r5 = params_const(2);
	r6 = params_const(3);
	r7 = params_const(4);
	r8 = params_const(5);
	r9 = params_const(6);
	dx = params_const(7);
	dy = params_const(8);
	sx = params_const(9);
	Ty = params_const(10);
    
    rsq = (dx*X).^2 + (dy*Y).^2;
	res = (dy*Y).*(1+k1*rsq).*(r7*xw+r8*yw+r9*zw+Tz) - f*(r4*xw+r5*yw+r6*zw+Ty);
    f = norm(res, 2);