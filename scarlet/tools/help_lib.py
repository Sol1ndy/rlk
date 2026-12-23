"""Shared "help" output for the hand-run test / give / dev commands (README: 명령 도움말). Importing it has no side effects.

A command that takes an id the user has to remember answers {<arg>:"help"} with a list instead of acting:

    $data modify storage rlk:tmp hq set value "$(id)"
    execute if data storage rlk:tmp {hq:"help"} run return run function <its help list>

(check_lines()). A macro function is instantiated as a whole, so every line of it must still parse with "help" in the
argument: a line that needs a number there (scoreboard players set ... $(id)) moves to a <cmd>_do function that the
command calls after the check ($function ..._do {id:$(id)} parses with id = help).

The list is one header line and one line per value, "id — 한국어 이름"; clicking a line suggests the full command. Every
component is plain text whose root is an empty text without style, so nothing inherits a colour, bold or a glyph font.
A list put together at run time uses the same format through F:help/list · row.
"""
HQ = 'rlk:tmp'          # storage of the check (key hq)


def _dq(s):
    return '"' + str(s).replace('\\', '\\\\').replace('"', '\\"') + '"'


def _sq(s):
    return "'" + str(s).replace('\\', '\\\\').replace("'", "\\'") + "'"


def check_lines(arg, help_fn):
    """The two first lines of a command: {<arg>:"help"} runs help_fn (a function id without rlk:) and returns."""
    return [f'$data modify storage {HQ} hq set value "$({arg})"',
            f'execute if data storage {HQ} {{hq:"help"}} run return run function rlk:{help_fn}']


def _plain(s):
    if any(c in str(s) for c in '"\'\\'):
        raise ValueError('help text with a quote or backslash (it is a macro argument of F:help/head · sub): ' + str(s))
    return str(s)


def head(cmd, what):
    """Header line (F:help/head, shared with the runtime lists): the command as typed (its argument shown as …) and
    what the list holds."""
    return f'function rlk:help/head {{cmd:"{_plain(cmd)}",what:"{_plain(what)}"}}'


def sub(title):
    """Group line inside a list (a phase): F:help/sub."""
    return f'function rlk:help/sub {{title:"{_plain(title)}"}}'


def note(text):
    return f'tellraw @s ["",{{text:{_dq(" " + text)},color:"gray"}}]'


def row(cmd, vid, name):
    """One value: '  <vid> — <name>', the whole line suggests cmd (the full command)."""
    return (f'tellraw @s [{{text:"",click_event:{{action:"suggest_command",command:{_sq(cmd)}}},'
            f'hover_event:{{action:"show_text",value:{_sq(cmd)}}}}},{{text:{_dq("  " + str(vid))},color:"yellow"}},'
            f'{{text:" — ",color:"dark_gray"}},{{text:{_dq(name)},color:"white"}}]')
