# TODO: Overlapping file paths are not previewed correctly. waiting on gtrash to add API support

function gtrm --description "Permanently delete files currently stored in the trash"
    set deletable_files (gtrash find | string replace -a -r '(\d{4}-\d{2}-\d{2}) (\d{2}:\d{2}:\d{2})\t' '$1 $2  ' | string replace -r '^(\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}  )/home/evilssouls/' '$1~/' | string collect -N)
    set to_delete (echo $deletable_files | _fzf_wrapper --multi --tac --ansi --preview="_fzf_preview_file ~/.local/share/Trash/files/(string replace -r '.+\\/' '' {})")

    if test (count $to_delete) -eq 0
        echo "error: no files selected"
        return
    end

    set date_and_time_regex '\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}  '
    string replace -r $date_and_time_regex '' $to_delete | string replace -r '^~/' /home/evilssouls/ | string escape | xargs -o gtrash rm
end
