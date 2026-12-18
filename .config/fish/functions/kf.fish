function kf --description 'kubectl port-forward <pod> [ports]'
    if test (count $argv) -ge 2
        kubectl port-forward $argv[1] $argv[2]
    else
        kubectl port-forward $argv[1]
    end
end
