(* --- Interface --- *)
FUNCTION SysTimeHighResSet : BOOL
VAR_INPUT
	(* Candidate high-resolution RTC timestamp. *)
	SysTimeHighRes : STAMP;
END_VAR

(* --- Implementation --- *)
IF now < SysTimeHighRes THEN
	now               := SysTimeHighRes;
	SysTimeHighResSet := TRUE;
ELSE
	SysTimeHighResSet := FALSE;
END_IF
