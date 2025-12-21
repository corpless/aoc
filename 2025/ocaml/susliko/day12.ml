let get_areas lines =
  lines
  |> List.filter_map (fun line ->
      if String.contains line 'x' then
        match String.split_on_char ':' line with
        | [ size; counts ] ->
            let area =
              match String.split_on_char 'x' size with
              | [ a; b ] -> int_of_string a * int_of_string b
              | _ -> failwith "oops"
            in
            let presents =
              String.split_on_char ' ' counts
              |> List.filter (( <> ) "")
              |> List.map int_of_string
            in
            Some (area, presents)
        | _ -> failwith "oops"
      else None)

let () =
  let lines = Utils.read_input 12 in
  let areas = get_areas lines in
  areas
  |> List.filter (fun (area, needs) ->
      let needed_area = List.fold_left ( + ) 0 needs * 9 in
      area >= needed_area)
  |> List.length |> print_int
