function kp --description 'kubectl get pods [name]'
    if test (count $argv) -ge 1
        kubectl get pods $argv[1]
    else
        kubectl get pods
    end
end
