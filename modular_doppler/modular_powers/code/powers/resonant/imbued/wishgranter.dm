/datum/power/imbued/wishgranter
	name = "Granter of Wishes"
	desc = "You've always been able to grant wishes to those who accept, though in return you may place an mark on them that can be used to watch, communicate, or even torment. \
	\n Only the chosen can select a wish, beware those who may try to use a wish against you."

	archetype = POWER_ARCHETYPE_RESONANT
	path = POWER_PATH_IMBUED
	priority = POWER_PRIORITY_BASIC
	security_threat = POWER_THREAT_MAJOR
	value = 8
	magic_flags = POWER_MAGIC_STANDARD
	required_powers = list(/datum/power/imbued_root/enchanted)
	action_path = /datum/action/cooldown/power/imbued/wishgranter

/datum/action/cooldown/power/imbued/wishgranter
	name = "Offer"
	desc = "Grant a wish to someone in a short range. \
	Grants piety based on healing done, ends prematurely if the target reaches full health or if it is cast again. Does not work on synthetic bodyparts."
	button_icon = 'modular_doppler/modular_powers/icons/powers/actions_icons.dmi'
	button_icon_state = "burden_revered"
	cooldown_time = 1000
	target_range = 3
	target_type = /mob/living
	click_to_activate = TRUE
	target_self = TRUE

/datum/action/cooldown/power/imbued/wishgranter/use_action(mob/living/user, mob/living/target)
