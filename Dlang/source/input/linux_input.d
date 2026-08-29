/++
 + Module for interacting with Linux input devices via kernel event structures.
 +/
module input.linux_input;

extern(C):

/// IOCTL request code to grab or release an input device exclusively.
enum EVIOCGRAB = 0x40044590;

/// Linux input event types (`EV_*`).
enum : ubyte {
    /// Synchronization event.
    EV_SYN = 0,
    /// Key or button state change.
    EV_KEY = 1,
    /// Relative axis movement (e.g., mouse movement).
    EV_REL = 2,
    /// Absolute axis movement (e.g., touchscreen position).
    EV_ABS = 3,
}

/// Linux key code constants.
enum : ushort {
    /// Escape key.
    KEY_ESC = 1,
    /// Top-row number 1 key.
    KEY_1 = 2,
    /// Letter 'A' key.
    KEY_A = 30,
    /// Spacebar.
    KEY_SPACE = 57,
    /// Enter / Return key.
    KEY_ENTER = 28,
}

/// Represents timestamp components matching the C `timeval` structure.
struct Timeval {
    /// Seconds elapsed since UNIX epoch.
    long tv_sec;
    /// Microseconds component of the timestamp.
    long tv_usec;
}

/// Encapsulates a single Linux input subsystem event read from `/dev/input/event*`.
struct InputEvent {
    /// Timestamp indicating when the event occurred.
    Timeval time;
    /// Event type (e.g., `EV_KEY`, `EV_REL`).
    ushort type;
    /// Event code specific to the type (e.g., `KEY_A`).
    ushort code;
    /// Value associated with the event (e.g., 1 for key press, 0 for release, 2 for repeat).
    int value;
}
