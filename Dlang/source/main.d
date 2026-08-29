import std.stdio : writeln, writefln;
import std.string : strip;
import std.process : executeShell;

import parameters : ACTION_START, WHERE_ACTION, ParameterManager;
import service : startService;

int main(string[] args) {
	ParameterManager params  = new ParameterManager(args);

	// Check if user is root
	auto result = executeShell("whoami");
	string name = result.output.strip();
	if(name == "root") {
		writeln("It seems like you're running application as sudo.");
		writeln("This won't work! Run it as a regular user.");
		return -1;
	}

	switch(params.get(WHERE_ACTION)) {
		case ACTION_START: return startService(params);
		default:
			writefln("Error: expected '%s' as first argument.", ACTION_START);
	}

	return 0;
}
