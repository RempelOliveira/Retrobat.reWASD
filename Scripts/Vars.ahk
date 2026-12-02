GET_EnvVar(Name := "") {
	return Name ? RegRead("HKCU\Environment", Name, "") : ""
}

SET_EnvVar(Name := "", Value := "") {
	if Name && Value {
		RegWrite Value,
			"REG_SZ", "HKEY_CURRENT_USER\Environment", Name

		return Value
	}

	return ""
}