# SPDX-License-Identifier: Apache-2.0

begin
    set -l top 'test (count (commandline -opc)) -eq 1'
    set -l next 'test (count (commandline -opc)) -eq 2'
    set -l help "$next; and __fish_seen_subcommand_from help"
    set -l cmd "$help; or $top"
    set -l sub "$next; and __fish_seen_subcommand_from cache"

    complete -c ghasum -f -n "$cmd" -a cache \
        -d 'Manage the ghasum cache.'
    complete -c ghasum -f -n "$cmd" -a help \
        -d 'Show help for a command.'
    complete -c ghasum -f -n "$cmd" -a init \
        -d 'Initialize ghasum for a repository.'
    complete -c ghasum -f -n "$cmd" -a list \
        -d 'View the list of GitHub Actions dependencies.'
    complete -c ghasum -f -n "$cmd" -a update \
        -d 'Update the checksums for a repository.'
    complete -c ghasum -f -n "$cmd" -a verify \
        -d 'Verify the checksums for a repository.'
    complete -c ghasum -f -n "$cmd" -a version \
        -d 'Print the ghasum version.'
    complete -c ghasum -f -n "$sub" -a clear \
        -d 'Remove all data from the cache.'
    complete -c ghasum -f -n "$sub" -a evict \
        -d 'Remove old data from the cache.'
    complete -c ghasum -f -n "$sub" -a path \
        -d 'Show the path to the cache.'
end
