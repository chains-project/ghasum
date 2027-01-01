# SPDX-License-Identifier: Apache-2.0

_ghasum() {
    local choices candidate
    COMPREPLY=()
    case "$COMP_CWORD:${COMP_WORDS[1]}" in
        1:*|2:help) choices='cache help init list update verify version' ;;
        2:cache) choices='clear evict path' ;;
        *) return ;;
    esac
    for candidate in $choices; do
        if [[ $candidate == "${COMP_WORDS[COMP_CWORD]}"* ]]; then
            COMPREPLY+=("$candidate")
        fi
    done
}

complete -o default -F _ghasum ghasum
