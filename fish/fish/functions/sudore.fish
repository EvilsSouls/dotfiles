function sudore --description "Permanently delete files currently stored in the trash"
    set recoverable_files (sudo gtrash find | string replace -a -r '(\d{4}-\d{2}-\d{2}) (\d{2}:\d{2}:\d{2})\t' '$1 $2  ' | string collect -N)
    # Cursed af privilege function access
    set to_recover (echo $recoverable_files | _fzf_wrapper --multi --tac --ansi --preview="sudo fish -c \"source /home/evilssouls/.config/fish/functions/_fzf_preview_file.fish; _fzf_preview_file /root/.local/share/Trash/files/(string replace -r '.+\\/' '' {})\"")

    if test (count $to_recover) -eq 0
        echo "error: no files selected"
        return
    end

    set date_and_time_regex '\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}  '
    string replace -r $date_and_time_regex '' $to_recover | string escape | xargs -o sudo gtrash restore
end
