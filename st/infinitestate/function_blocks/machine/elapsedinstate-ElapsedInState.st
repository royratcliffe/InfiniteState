(* --- Interface --- *)
METHOD ElapsedInState : STAMP
VAR_INPUT
	state : STATE;
END_VAR
VAR
	stamp : STAMP;
END_VAR

(* --- Implementation --- *)
ElapsedInState := EMPTY_STAMP;
stamp          := StampInState(state);

IF stamp = EMPTY_STAMP OR now < stamp THEN
	RETURN;
END_IF

(* Subtract two ULINT 64-bit values.
   This make an assumption about the ULINT values being valid timestamps,
   and that the subtraction will not result in an underflow. *)
ElapsedInState := now - stamp;
