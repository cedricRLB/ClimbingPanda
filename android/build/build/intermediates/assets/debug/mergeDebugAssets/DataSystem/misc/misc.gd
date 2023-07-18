extends Node

func formatPrice(val):
	var res = ""
	var ok=0
	var it=0
	var postColon=0
	var names = ["","k","M","Mi","B","Bi","T"]
	if typeof(val) != TYPE_INT:
		val = int(val)
	while(!ok):
		if val/1000 != 0 && it <6:
			it+=1 
			postColon= (val-((val/1000)*1000))/10
			val = val/1000
		else: ok+=1
	res = str(val)
	if (postColon > 10):
		res += "."+str(postColon)
	elif (postColon != 0):
		res += ".0"+str(postColon)
	res += names[it]
	return res	
