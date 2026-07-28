module input.linux_input;

extern(C):

enum EVIOCGRAB = 0x40044590;

// TODO: Write documentation

enum : ubyte {
    EV_SYN = 0,
    EV_KEY = 1,
    EV_REL = 2,
    EV_ABS = 3,
}

enum : ushort {
    KEY_ESC = 1,
    KEY_1 = 2,
    KEY_A = 30,
    KEY_SPACE = 57,
    KEY_ENTER = 28,
}

struct Timeval {
    long tv_sec;
    long tv_usec;
}

struct InputEvent {
    Timeval time;
    ushort type;
    ushort code;
    int value;
}