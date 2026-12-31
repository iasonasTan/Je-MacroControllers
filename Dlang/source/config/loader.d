module config.loader;

import events.manager : EventLoader;
import std.stdio : writeln, File;

/// Loads configuration from `.config` folder
/// and returns in as a `string[int]`
public final class ConfigurationLoader : EventLoader {
    private immutable string conffp;

    this(string cfp) {
        conffp = cfp;
    }

    /// Loads keyboard events form configuration file.
    /// Returs: Map of format command[keycode].
    public string[int] load() {
        import std.file : exists, isFile;

        // Check if file exists
        if(!exists(conffp) || !isFile(conffp)) {
            return null;
        }

        string[int] events;

        // Open configuration file, load from it and close it.
        File eventsFile = File(conffp, "r");
        loadFromFile(eventsFile, &events);
        eventsFile.close();

        return events;
    }

    /// Loads configuration from file to given destination (events_ptr)
    /// params:
    ///     eventsFile = Configuration file
    ///     events_ptr = The destination `string[int]` to put each loaded event.
    private void loadFromFile(File eventsFile, string[int]* events_ptr) {
        import std.array : replace, split;
        import std.conv : to;
        import std.algorithm : startsWith;
        import std.string : strip;
        import std.range : empty;

        foreach (char[] line; eventsFile.byLine()) {
            if(line.startsWith("#") || line.strip.empty) {
                continue;
            }
            string[] lineSplit = (line.replace(" ", "").to!string).split("=");
            if(lineSplit.length != 2) {
                writeln("Invalid line found in configuration: '"~line~"'");
                continue;
            }
            writeln(lineSplit);
            int keycode = lineSplit[0].to!int;
            (*events_ptr)[keycode] = lineSplit[1];
        }
    }
}
