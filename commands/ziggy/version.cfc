/**
* Ziggy Commands Version Info
*/
component displayname="Ziggy Commands Version Info"
	excludeFromHelp=false
{
	property name="settings" inject='commandbox:moduleSettings:ziggy-commands';

	public string function run() {
		return "Ziggy Commands Version #settings.version#";
	}
}