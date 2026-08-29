module service;

import parameters : ParameterManager, STR_RET_UNKNOWN;
import events.manager : EventManager;
import std.stdio : writeln, writefln;
import std.typecons : Nullable;
import input.linux_input : InputEvent;

/// Starts the service
/// Params:
///   params = parameters manager of the program aruments
/// Returns: 0 on success, -1 on fail
int startService(ParameterManager params) {
    import core.sys.linux.unistd : read, close;
    import core.sys.linux.fcntl : ssize_t;
    import input.linux_input : EV_KEY;

    // Open device
	int fd;
	if(openDevice(&fd, params) == -1) return -1;

	// Get EventManager
	Nullable!EventManager eventManagerNullable = createEventManager(params);
	if(eventManagerNullable.isNull) return -1;
	EventManager eventManager = eventManagerNullable.get;

	// Start infinite reading loop
	InputEvent event;
	while(true) {
		// Get event
		ssize_t bytes = read(fd, &event, event.sizeof);
		// Check event
		if(bytes != event.sizeof) {
			writeln("Error reading event...");
			writeln("Aborting.");
			return -1;
		}

		// Check if action was key_down
		if(event.type != EV_KEY || event.value != 1) {
			continue;
		}

		execute(params, event, eventManager);
	}

	// Close and return 0.
	close(fd);
	return 0;
}

/// Executes shell command based on given event
/// Params:
///   params = Parameters manager of the program aruments
///   event  = Last input event
///   eventManager = Manages the actions
private void execute(ParameterManager params, InputEvent event, EventManager eventManager) {
    import std.conv : to;
    import std.process : executeShell;

	writefln("Pressed key with code: %d.", event.code);

	// Get related command and check if it's not null
	string action = eventManager.getAction(event.code);
	if(action !is null) {
		// Execute related command and write it's output
		auto r = executeShell(action);
		writeln("Executed command returned exit code " ~ r.status.to!string);
	}
}

/// Opens an input device based on ParameterManager.DEVICE_PATH
/// Params:
///   fd_ptr = Destination pointer to fd
///   params = parameters manager of the program aruments
/// Returns: 0 on success, -1 on fail
int openDevice(int* fd_ptr, ParameterManager params) {
    import std.string : toStringz;
    import parameters : DEVICE_PATH_IDX;

    // Linux low-level file handling
    import core.sys.linux.fcntl : open, O_RDONLY;
    import input.linux_input : EVIOCGRAB;
    import core.sys.posix.sys.ioctl : ioctl;

    const string value = params.get(DEVICE_PATH_IDX);
	if(value==STR_RET_UNKNOWN) {
		writeln("Error: expected device as second argument.");
		return -1;
	}
	(*fd_ptr) = open(value.toStringz(), O_RDONLY);
	if(*fd_ptr == -1) {
		writeln("Error: Cannot open device.");
		writeln("Help: Make sure your user is in group 'input'");
		return -1;
	}
	// Steal Device
	ioctl(*fd_ptr, EVIOCGRAB, cast(void*)1);
	return 0;
}

/// Creates an event manager based on given parameters
/// Params:
///   params = parameters manager of the program aruments
/// Returns: Nullable!EventManager, null on error
Nullable!EventManager createEventManager(ParameterManager params) {
    import events.manager : EventLoader;
    import config.loader : ConfigurationLoader;
    import parameters : EVENTS_CONFIG_PATH_IDX;

	const string configuration_file_path = params.get(EVENTS_CONFIG_PATH_IDX);
	if(configuration_file_path==STR_RET_UNKNOWN) {
		writeln("Error: expected configuration file as third argument.");
		return Nullable!EventManager.init;
	}
	EventLoader loader = new ConfigurationLoader(configuration_file_path);
	return Nullable!EventManager(new EventManager(loader));
}
