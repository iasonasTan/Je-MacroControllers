/++
 + Module for handling configuration.
 +/
module events.manager;

/// EventManager is a component that safely retrieves
/// commands/actions based on the given keycodes.
public final class EventManager {
    /// Plain array that contains commands and keycodes
    private string[int] events;

    /// Creates an EventManager and loads it's configuration
    /// through the given EventLoader
    this(EventLoader loader) {
        events = loader.load();
    }

    /// Returns an action/command if it exists based on the given keycode.
    public string getAction(int keycode) @safe {
        if(string* action = keycode in events) {
            return *action;
        }
        return null;
    }
}

/// EventLoader is a component that knows where
/// configuration is and how to load it.
public interface EventLoader {
    /// Loads the configuration as a `string[int]`.
    string[int] load();
}
