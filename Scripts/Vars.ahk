GET_EnvVar(Name := "") {
  if Name
    Return RegRead("HKEY_CURRENT_USER\Environment", Name, "")
}

SET_EnvVar(Name := "", Value := "") {
  if Name and Value
    RegWrite Value,
      "REG_SZ", "HKEY_CURRENT_USER\Environment", Name

    Return Value
}
