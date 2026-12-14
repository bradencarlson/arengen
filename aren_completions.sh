#!/usr/bin/env bash

_aren_complete() {
        local cur prev words cword
        _init_completion || return

        if [[ "${cur}" != "" && "--box" =~ "${cur}" ]]; then 
                COMPREPLY=( $(compgen -W "--box" -- "--box") )
        elif [[ "${cur}" != "" && "--version" =~ "${cur}" ]]; then 
                COMPREPLY=( $(compgen -W "--version" -- "--version") )
        elif [[ "${prev}" =~ mv|edit|rm|show|ls ]]; then 
                #_filedir
                # TODO
        else
                COMPREPLY=( $( compgen -W "box use add edit rm show ls config import search mv help" -- "${cur}" ) )
        fi
}

complete -F _aren_complete aren
