function kn --description 'kubectl set namespace <ns>, or show current namespace'
    if test (count $argv) -ge 1
        kubectl config set-context --current --namespace $argv[1]
    else
        kubectl config view --minify | grep namespace | cut -d" " -f6
    end
end
