public static String getCommandParameter(HashMap cmdparams, String paramName){
	String param = (String) cmdparams.get(paramName);
	return param != null ? param : "";
}