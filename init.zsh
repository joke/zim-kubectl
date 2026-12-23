((${+commands[kubectl]})) && () {

  local command=${commands[kubectl]}

  # mise: prefer the global version over one pinned for the current directory
  local MATCH MBEGIN MEND
  local -a match mbegin mend
  if [[ $command =~ '^(.*/installs/[^/]+)/([^/]+)(/.*)$' ]]; then
    local tooldir=$match[1] version=$match[2] rest=$match[3]
    # some tools repeat the version number further down the path
    local from=${${:-$tooldir/$version}:A:t} to=${${:-$tooldir/global}:A:t}
    local global=$tooldir/global${rest//$from/$to}
    [[ -x $global ]] && command=$global
  fi

  # Writes the output of a command to a file if the binary changed since the last
  # run. A failed or empty run keeps the previous file.
  zmodload -F zsh/stat b:zstat
  local moddir=$1
  __zim_kubectl_generate() {
    local target=$1
    shift
    local stampfile=$moddir/.${target:t}.stamp tmpfile=$moddir/.${target:t}.tmp.$$
    local stamp="${command:A} $(zstat +mtime ${command:A})"
    [[ -s $target && -r $stampfile && "$(<$stampfile)" == "$stamp" ]] && return 1
    if "$@" >|$tmpfile && [[ -s $tmpfile ]]; then
      command mv -f $tmpfile $target && print -r -- $stamp >|$stampfile
    else
      command rm -f $tmpfile
      return 1
    fi
  }

  local compfile=$moddir/functions/_kubectl
  if __zim_kubectl_generate $compfile $command completion zsh; then
    print -u2 -PR "* Detected a new version 'kubectl'. Regenerated completions."
  fi

  local kprefix
  zstyle -s ':zim:kubectl' aliases-prefix 'kprefix' || kprefix=k

  # kubectl
  alias "${kprefix}"='kubectl'

  # kubectl get
  alias "${kprefix}g"='kubectl get'
  alias "${kprefix}gf"='kubectl get -f'
  alias "${kprefix}gk"='kubectl get -k'
  alias "${kprefix}gl"='kubectl get -l'
  alias "${kprefix}gw"='kubectl get -o wide'
  alias "${kprefix}gwa"='kubectl get --watch'
  alias "${kprefix}gy"='kubectl get -o yaml'

  # kubectl edit
  alias "${kprefix}e"='kubectl edit'
  alias "${kprefix}ef"='kubectl edit -f'
  alias "${kprefix}ek"='kubectl edit -k'
  alias "${kprefix}el"='kubectl edit -l'

  # delete
  alias "${kprefix}del"='kubectl delete'
  alias "${kprefix}delf"='kubectl delete -f'
  alias "${kprefix}delk"='kubectl delete -k'
  alias "${kprefix}dell"='kubectl delete -l'

  # describe
  alias "${kprefix}d"='kubectl describe'
  alias "${kprefix}dk"='kubectl describe -k'
  alias "${kprefix}dl"='kubectl describe -f'
  alias "${kprefix}dl"='kubectl describe -l'

  # config
  alias "${kprefix}ccc"='kubectl config current-context'
  alias "${kprefix}cdc"='kubectl config delete-context'
  alias "${kprefix}cgc"='kubectl config get-contexts'
  alias "${kprefix}csc"='kubectl config set-context'
  alias "${kprefix}cscn"='kubectl config set-context --current --namespace'
  alias "${kprefix}cuc"='kubectl config use-context'

  # label
  alias "${kprefix}la"='kubectl label'
  alias "${kprefix}lal"='kubectl label -l'

  # annotate
  alias "${kprefix}an"='kubectl annotate'
  alias "${kprefix}anl"='kubectl annotate -l'

  # apply
  alias "${kprefix}af"='kubectl apply -f'
  alias "${kprefix}ak"='kubectl apply -k'

  # log
  alias "${kprefix}l"='kubectl logs'
  alias "${kprefix}l1h"='kubectl logs --since 1h'
  alias "${kprefix}l1m"='kubectl logs --since 1m'
  alias "${kprefix}l1s"='kubectl logs --since 1s'
  alias "${kprefix}lf"='kubectl logs -f'
  alias "${kprefix}lf1h"='kubectl logs --since 1h -f'
  alias "${kprefix}lf1m"='kubectl logs --since 1m -f'
  alias "${kprefix}lf1s"='kubectl logs --since 1s -f'

  # exec
  alias "${kprefix}eti"='kubectl exec -t -i'

  # port-forward
  alias "${kprefix}pf"='kubectl port-forward'

  # top
  alias "${kprefix}tno"='kubectl top node'
  alias "${kprefix}tnol"='kubectl top node -l'
  alias "${kprefix}tpo"='kubectl top pod'
  alias "${kprefix}tpol"='kubectl top pod -l'

  # describe/edit/get/delete resources
  local -A resources
  resources=([a]=all [cj]=cronjob [cm]=configmap [cr]=clusterrole [crb]=clusterrolebinding [ds]=daemonset [dep]=deployment [deploy]=deployment [hpa]=horizontalpodautoscaler [ing]=ingress [j]=job [no]=node [ns]=namespace [pc]=priorityclass [pdb]=poddisruptionbudget [po]=pod [pv]=persistentvolume [pvc]=persistentvolumeclaim [rc]=replicationcontroller [rs]=replicaset [sa]=serviceaccount [sec]=secret [sts]=statefulset [svc]=service)
  for r in ${(k)resources}; do
    alias "${kprefix}d${r}"="kubectl describe ${resources[$r]}"
    alias "${kprefix}g${r}"="kubectl get ${resources[$r]}"
    alias "${kprefix}g${r}l"="kubectl get ${resources[$r]} -l"
    alias "${kprefix}g${r}w"="kubectl get ${resources[$r]} -o wide"
    alias "${kprefix}g${r}wa"="kubectl get ${resources[$r]} --watch"
    alias "${kprefix}g${r}y"="kubectl get ${resources[$r]} -o yaml"
    alias "${kprefix}e${r}"="kubectl edit ${resources[$r]}"
    alias "${kprefix}e${r}l"="kubectl edit ${resources[$r]} -l"
    alias "${kprefix}del${r}"="kubectl delete ${resources[$r]}"
  done

  # scale/rollout resources
  local -A resources
  resources=([dep]=deployment [deploy]=deployment [rc]=replicationcontroller [rs]=replicaset [sts]=statefulset)
  for r in ${(k)resources}; do
    alias "${kprefix}s${r}"="kubectl scale ${resources[$r]} --replicas"
    alias "${kprefix}rh${r}"="kubectl rollout history ${resources[$r]}"
    alias "${kprefix}rp${r}"="kubectl rollout pause ${resources[$r]}"
    alias "${kprefix}rr${r}"="kubectl rollout restart ${resources[$r]}"
    alias "${kprefix}rres${r}"="kubectl rollout resume ${resources[$r]}"
    alias "${kprefix}rs${r}"="kubectl rollout status ${resources[$r]}"
    alias "${kprefix}ru${r}"="kubectl rollout undo ${resources[$r]}"
  done

  # create resources
  local -A resources
  resources=([cj]=cronjob [cm]=configmap [cr]=clusterrole [crb]=clusterrolebinding [dep]=deployment [deploy]=deployment [ing]=ingress [j]=job [ns]=namespace [pc]=priorityclass [pdb]=poddisruptionbudget [sa]=serviceaccount [sec]=secret [svc]=service)
  for r in ${(k)resources}; do
    alias "${kprefix}c${r}"="kubectl create ${resources[$r]}"
  done

  # misc
  alias "${kprefix}?=kubectl-alias-lookup $1"

  unfunction __zim_kubectl_generate
} ${0:h}
