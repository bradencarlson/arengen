#!/usr/bin/env bash

_aren_complete() {
        local current
        current="${COMP_WORDS[COMP_CWORD]}"
        COMPREPLY=( $( compgen -W "box use add edit rm show ls config import search mv help" -- "${current}" ) )
}

complete -F _aren_complete aren
