function nvr --wraps='nvim --server /tmp/nvimsocket --remote' --description 'alias nvr=nvim --server /tmp/nvimsocket --remote'
    if ! test -S /tmp/nvimsocket
        echo "Start nvim with nvim --listen /tmp/nvimsocket" 2>&1
        return 1
    end
    if count $argv > /dev/null
        nvim --server /tmp/nvimsocket --remote (realpath $argv)
    end
end
