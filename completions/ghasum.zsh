# SPDX-License-Identifier: Apache-2.0

_ghasum() {
    local -a choices
    case "$CURRENT:${words[2]}" in
        2:*|3:help)
            choices=(
                'cache:Manage the ghasum cache.'
                'help:Show help for a command.'
                'init:Initialize ghasum for a repository.'
                'list:View the list of GitHub Actions dependencies.'
                'update:Update the checksums for a repository.'
                'verify:Verify the checksums for a repository.'
                'version:Print the ghasum version.'
            )
            ;;
        3:cache)
            choices=(
                'clear:Remove all data from the cache.'
                'evict:Remove old data from the cache.'
                'path:Show the path to the cache.'
            )
            ;;
        *) _files; return ;;
    esac
    _describe 'command' choices
}

compdef _ghasum ghasum
