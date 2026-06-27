component {
	public void function configure() {
		settings = {
			"resources": {
				"skeletons": "#modulePath#/resources/skeletons/",
				"templates": "#modulePath#/resources/templates/"
			},
			"version": "5.0.0"
		};
	}

	public any function onCLIStart( required struct interceptData ) {  }
}