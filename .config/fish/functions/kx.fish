function kx --description 'kubectl use-context <ctx>, or show current context'
    if test (count $argv) -ge 1
        kubectl config use-context $argv[1]
    else
        kubectl config current-context
    end
end
