/datum/admin_secret_item/admin_secret/admin_logs
	name = "Admin Logs"

/datum/admin_secret_item/admin_secret/admin_logs/execute(mob/user)
	. = ..()
	if(!.)
		return
	var/dat = "<b>Admin Log</b><hr>"
	if(length(GLOB.admin_log))
		dat += "<pre style='white-space:pre-wrap'>[html_encode(GLOB.admin_log.Join("\n"))]</pre>"
	else
		dat += "No-one has done anything this round!"
	show_static_document(user, dat, "window=admin_log")
