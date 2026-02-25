function mark {
    m="`pwd`"
    echo $1=$m >> ~/.bash_plugins/mark/hist.sh
    export $1=$m
}

function unmark {
    if printenv $1; then
        unset $1;
        sed "\|$1|d" ~/.bash_plugins/mark/hist.sh
    fi
}

function load_hist {
    f=~/.bash_plugins/mark/hist.sh
    if [ -f $f ]; then
        for i in $(cat $f); do
            export $i
        done
    fi
}

shopt -s cdable_vars
load_hist
