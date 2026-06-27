/**
* Ziggy Commands - Install Ziggy MVC
*/
component displayname="Ziggy Commands - Install Ziggy MVC"
	excludeFromHelp=false
{
	public string function run( boolean dev = false ) {
		dev
		? command( "install" ).params( id = "ziggy-dev", directory = fileSystemUtil.resolvePath( getCWD() ) ).run()
		: command( "install" ).params( id = "ziggy", directory = fileSystemUtil.resolvePath( getCWD() ) ).run();
	}
}