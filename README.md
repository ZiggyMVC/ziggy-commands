# Ziggy Commands
### A collection of CommandBox commands for working with Ziggy MVC

Ziggy Commands is based on the FW1-Commands project (https://github.com/framework-one/fw1-commands), originally created for Framework-1 (https://github.com/framework-one/fw1) and then forked by South of Shasta (https://southofshasta.com/) and other members of the CFML community. Extra special thanks to Sean Corfield, the original creater or FW/1.


## Installation

1. First, make sure you have <a href="http://ortus.gitbooks.io/commandbox-documentation/content/setup/installation.html" target="_blank">CommandBox installed</a>.
2. Fire up your terminal and drop into CommandBox by entering `box`.
3. Install Ziggy MVC Commands by entering `install ziggy-commands`.
4. Done!

<br>

## Getting Started

#### Application Skeleton Generation With `ziggy create app`

To get started quickly, _Ziggy Commands_ comes with a `create app` command that can be used to generate a ready-to-go application skeleton for you.

###### _A simple example:_

> `ziggy create app MyApp Basic`

To break it down further, `ziggy` is the alias used that tells CommandBox that we are using _Ziggy Commands_. `create app` is instructing to use the `app` command located in the `create` driectory (check out the actual file structure of the command bundle to get a better idea). `MyApp` is the first parameter to be passed to the `app` command. This is the name of your application. `Basic` is the skeleton we chose to use as the base medium for out application structure.

<br>

## A Deeper Look Into `create app`

###### `create app` can take up to 5 parameters.

- `name` (type: string) - The name of your application. Defaults to "My Ziggy App" if no name is supplied.
- `skeleton` (type: string) - The skeleton structure to generate. Defaults to `basic`.
- `directory` (type: string) - The directory to generate the application skeleton in. If it does not exist, it will be created. Defaults to the current working directory.
- `installZiggy` (type: boolean) - Flags whether to install the latest version Ziggy MVC. Defaults to `false`.
- `package` (type: boolean) - Flags whether to create a `box.json`. Defaults to `true`.

<br>

#### Available Skeletons

- *Examples*: (the examples and introduction folders from the Ziggy MVC repo) - `ziggy create app myApp examples`
- *Skeleton*: (the skeleton folder from the Ziggy repo) - `ziggy create app myApp skeleton`
- *Basic*: (a bare bones setup for a single application) - `ziggy create app myApp basic`
- *Subsystem*: (a bare bones setup for a application using subsystems 2.0) - `ziggy create app myApp subsystem`
- *Subsystem Legacy*: (a bare bones setup for a application using subsystems prior to 2.0) - `ziggy create app myApp subsystem-legacy`

<br>

#### Choosing A Directory to Generate In

By default, _Ziggy Commands_ assumes that the current directory you are in on the command line is your current working directory and will generate the application in said directory. Should you need to install elsewhere, you can override this by passing in a path as the third parameter.

###### _Example:_

> `ziggy create app MyApp basic path/to/my/directory`

<br>

#### Including Ziggy MVC With Your New Application

By default, Ziggy is not included with generated skeletons. The option to to use the master or development release is up to you.

`create app` comes with a fourth parameter, `installZiggy`, that when set to `true` will install the latest stable release of Ziggy MVC. When you are in the working directory you want Ziggy to be installed in, you can pass the parmaeter in with double dashes.

###### _Examples installing Ziggy MVC:_

> _Create in current working directory._ - `ziggy create app MyApp basic --installZiggy`  
> _Create in a specified directory._ - `ziggy create app MyApp basic path/to/directory true`

To manually install the latest version of Ziggy all you need to do is enter this command in the command line: `install ziggy-mvc`. To include the dev release, it's the same command but with that release's version number. For example: `install ziggy-5.0.0`. Note that the version number must reflect what is available on ForgeBox. To install directly from Github you can do this: `install https://github.com/ZiggyMVC/ZiggyMVC/archive/develop.zip`.

<br>

#### Generating Your Application as a Package

To follow in the CommandBox/ForgeBox scheme of things, a `box.json` with basic package information is generated with your application. This makes your app capable of being added to ForgeBox for others to use and also makes installing it with CommandBox super simple.

By default this option is set to `true` but can be altered like so: `ziggy create app MyApp basic / false false`

<br>

## Scaffolding Individual Parts of Your Application

#### Generating Views With `ziggy create view`

###### `create view` takes up to 2 parameters.

- `name` (type: string, _required_) - The name of your view.
- `directory` (type: string) - The directory to generate the view in. If it does not exist, it will be created. Defaults to looking for the `views` directory in your current working directory.

###### _Examples:_

> _Create in current working directory._ - `ziggy create view myView`  
> _Create in specified directory._ - `ziggy create view myView my/directory`

<br>

#### Generating Controllers With `ziggy create controller`

###### `create controller` takes up to 6 parameters.

- `name` (type: string, _required_) - The name of your controller.
- `actions` (type: string) - The actions to be included in your controller. A comma delimited list of action names can be passed to create multiple actions. By default, only `default` is generated in the controller.
- `directory` (type: string) - The directory to generate the controller in. If it does not exist, it will be created. Defaults to looking for the `controllers` directory in your current working directory.
- `views` (type: boolean) - A flag to determine whether to generate views for each action. Defaults to `true`.
- `viewsDirectory` (type: string) - The directory to generate the controller's views in. If it does not exist, it will be created. Defaults to looking for the `views` directory in path supplied to the `directory` parameter.
- `open` (type: boolean) - A flag to determine whether to open the generated controller for editing right away. Opens in your machine's default editor. Defaults to `false`.

###### _Examples:_

> _Create in current working directory._ - `ziggy create controller myController`  
> _Create with multiple actions._ - `ziggy create controller myController list,add,edit,delete`  
> _Create and open in editor._ - `ziggy create controller myController myAction --open`  
> _Create in specified directory._ `ziggy create controller myController myAction my/controller/directory`  
> _Create and generate views for each action._ - `ziggy create controller myController myAction controllers true`  
> _Create controller, views and specify the views directory._ - `ziggy create controller myController myAction controllers true my/view/directory`  
> _Create controller, views and open in editor._ -  `ziggy create controller myController myAction controllers true my/view/directory true`

<br>

#### Generating Layouts With `ziggy create layout`

###### `create layout` takes up to 2 parameters.

- `name` (type: string, _required_) - The name of your layout.
- `directory` (type: string) - The directory to generate the layout in. If it does not exist, it will be created. Defaults to looking for the `layouts` directory in your current working directory.

###### _Examples:_

> _Create in current working directory._ - `ziggy create layout myLayout`  
> _Create in specified directory._ `ziggy create layout myLayout my/layouts`

<br>

#### Generating Beans With `ziggy create bean`

###### `create bean` takes up to 4 parameters.

- `name` (type: string, _required_) - The name of your bean. A comma delimited list of beans can be passed to be created in bulk. To specify "package" directories, include the base path to be found/generated. Example: package/path/to/Bean.
- `directory` (type: string) - The directory to generate the bean in. If it does not exist, it will be created. Defaults to looking for the `model/beans` directory in your current working directory.
- `camelCase` (type: boolean) - A flag to determine the naming convention of the bean file to be in _camel case_ format. For example: _MyBean.cfc_. Defaults to `true`.
- `open` (type: boolean) - A flag to determine whether to open the generated bean for editing right away. Opens in your machine's default editor. Defaults to `false`.

###### _Examples:_

> _Create in current working directory._ - `ziggy create bean MyBean`  
> _Create and open in editor._ - `ziggy create bean MyBean --open`  
> _Create and specify package directory structure._ - `ziggy create bean package/path/for/MyBean`  
> _Create multiple beans._ - `ziggy create bean MyBean,MyOtherBean`  
> _Create in specified directory._ - `ziggy create bean MyBean path/to/beans`  
> _Create without camel case formatted file name._ - `ziggy create bean MyBean model/beans false`  
> _Create without camel case formatted file name and open in editor._ - `ziggy create bean MyBean model/beans false true`

<br>

#### Generating Services With `ziggy create service`

###### `create service` takes up to 4 parameters.

- `name` (type: string, _required_) - The name of your service. A comma delimited list of services can be passed to be created in bulk. To specify "package" directorys, include the base path to be found/generated. Example: package/path/to/Service.
- `directory` (type: string) - The directory to generate the service in. If it does not exist, it will be created. Defaults to looking for the `model/services` directory in your current working directory.
- `camelCase` (type: boolean) - A flag to determine the naming convention of the service file to be in _camel case_ format. For example: _MyService.cfc_. Defaults to `true`.
- `open` (type: boolean) - A flag to determine whether to open the generated service for editing right away. Opens in your machine's default editor. Defaults to `false`.

###### _Examples:_

> _Create in current working directory._ - `ziggy create service MyService`  
> _Create and open in editor._ - `ziggy create service MyService --open`  
> _Create and specify package directory structure._ - `ziggy create service package/path/for/MyService`  
> _Create multiple services._ - `ziggy create service MyService,MyOtherService`  
> _Create in specified directory._ - `ziggy create service MyService path/to/services`  
> _Create without camel case formatted file name._ - `ziggy create service MyService model/services false`  
> _Create without camel case formatted file name and open in editor._ - `ziggy create service MyService model/services false true`

<br>

#### Generating Subsytem Skeletons With `ziggy create subsystem`

###### `create subsystem` takes up to 2 parameters and will generate a bare bones subsytem file structure.

- `name` (type: string, _required_) - The name of your subsystem.
- `directory` (type: string) - The directory to generate the subsystem in. If it does not exist, it will be created. Defaults to looking for the `subsystems` directory in your current working directory based on the Subsystem 2.0 convention.

###### _Examples:_

> _Create from current working directory._ - `ziggy create subsystem mysubsystem`  
> _Create in specified directory._ - `ziggy create subsystem mysubsystem my/subsystems`

<br>


