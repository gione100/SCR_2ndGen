FUNCTION_BLOCK pid_reg4_calc_1


VAR_IN_OUT
	v: struct_reg3_pid;
END_VAR

VAR

END_VAR
v.Err := v.K * (v.Ref - v.Fdb);

IF (v.PreSet = 1) THEN
	v.OutPreSat := v.Ui := v.OutPreSet;
	
ELSE
	IF (ABS(v.Err) >v.ErrDev) THEN
		v.Up := v.Kp * v.rdt * (v.Err-v.ErrPre);
(*		 // Compute the proportional output *)
		v.Ui := v.Ki * v.rdt * v.Err;
(*		// + (v.Kc * v.SatErr); // Compute the integral output *)
		v.Ud := v.Kd * v.rdt * (v.Err - 2.0*v.ErrPre+v.ErrPre2); 
(*		// Compute the derivative output *)
		v.OutPreSat := v.Out+ v.Up + v.Ui + v.Ud;
(*		 // Compute the pre-saturated output *)
	ELSE
		v.OutPreSat := v.Out;
	END_IF
END_IF

v.OutRate := v.OutPreSat - v.OutPre;
IF (v.PreSet = 0) THEN
	IF (ABS(v.OutRate) > v.OutMaxRate) THEN
		IF (v.OutRate>0) THEN
			v.OutRate:=v.OutMaxRate;

		ELSE
			v.OutRate:=-1.0*v.OutMaxRate;
		END_IF
	 	v.OutPreSat:=v.OutPre+v.OutRate;
		
	END_IF
	
END_IF;	
(* // Saturate the output *)

IF (v.OutPreSat > v.OutMax) THEN
	v.OutTemp := v.OutMax;
ELSIF (v.OutPreSat < v.OutMin) THEN
	v.OutTemp :=  v.OutMin;
ELSE
	v.OutTemp := v.OutPreSat;
END_IF
 
 
v.Out := v.OutTemp; 
(* // Resut out; *)
v.OutPre :=v.Out;
v.SatErr := v.Out - v.OutPreSat; 
(* // Compute the saturate difference *)
v.Up1 := v.Up;
(* // Update the previous proportional output *)
v.ErrPre2 :=v.ErrPre;  
(* // Update the error *)
v.ErrPre :=v.Err;		
(* // Update the error old *)

END_FUNCTION_BLOCK