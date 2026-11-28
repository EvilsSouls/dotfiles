function yazi-filechooser --description "A wrapper for yazi to choose a file"
    set tmp_cwd (mktemp --tmpdir "yazi-chooser.cwd.XXXXXX")
    set tmp_selfil (mktemp --tmpdir "yazi-chooser.selfil.XXXXXX")

    kitty -T 'Temp Cat' yazi $argv --chooser-file $tmp_selfil --cwd-file $tmp_cwd

    read -z cwd <"$tmp_cwd"
    read -z -a -d \n selfil <"$tmp_selfil"

    if test -n "$selfil"
        echo $selfil
    else if test -n "$cwd"
        echo $cwd
    end

    rm -f -- "$tmp_cwd"
    rm -f -- "$tmp_selfil"
end
