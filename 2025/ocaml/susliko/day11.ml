module SSet = Set.Make (String)
module SMap = Map.Make (String)

let graph =
  Utils.read_input 11
  |> List.filter (( <> ) "")
  |> List.map (fun line ->
      match line |> String.split_on_char ' ' |> List.filter (( <> ) "") with
      | from :: edges ->
          let vertex = String.sub from 0 (String.length from - 1) in
          (vertex, SSet.of_list edges)
      | _ -> failwith @@ Printf.sprintf "Oops: %s" line)
  |> SMap.of_list

let topo_sort graph v =
  let rec dfs node (visited, order) =
    if SSet.mem node visited then (visited, order)
    else
      let visited = SSet.add node visited in
      let neighbors =
        match SMap.find_opt node graph with Some s -> s | None -> SSet.empty
      in
      let visited, order =
        SSet.fold (fun n (v, o) -> dfs n (v, o)) neighbors (visited, order)
      in
      (visited, node :: order)
  in

  snd (dfs v (SSet.empty, []))

let count_paths graph sorted s =
  let rec go vs counts =
    match vs with
    | [] -> counts
    | v :: rest ->
        let get counts v = Option.value ~default:0 (SMap.find_opt v counts) in
        let cv = if v = s then 1 else get counts v in
        let neib =
          match SMap.find_opt v graph with Some ns -> ns | None -> SSet.empty
        in
        let counts =
          SSet.fold (fun n acc -> SMap.add n (get acc n + cv) acc) neib counts
        in
        go rest counts
  in
  go sorted SMap.empty

let () =
  let sorted = topo_sort graph "svr" in
  Utils.print_str_list sorted;
  let from_svr = count_paths graph sorted "svr" in
  let from_dac = count_paths graph sorted "dac" in
  let from_fft = count_paths graph sorted "fft" in
  SMap.iter (fun el c -> print_endline @@ Printf.sprintf "%s: %d" el c) from_svr;
  let get visits s = SMap.find_opt s visits |> Option.value ~default:0 in
  let svr_dac = get from_svr "dac" in
  let svr_fft = get from_svr "fft" in
  let dac_fft = get from_dac "fft" in
  let fft_dac = get from_fft "dac" in
  let dac_out = get from_dac "out" in
  let fft_out = get from_fft "out" in
  let res = (svr_dac * dac_fft * fft_out) + (svr_fft * fft_dac * dac_out) in
  print_int res
