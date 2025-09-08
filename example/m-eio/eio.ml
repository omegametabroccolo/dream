open Lwt.Syntax

let () =
  Eio_main.run
  @@ fun env ->
  Lwt_eio.with_event_loop ~clock:env#clock
  @@ fun _ ->
  Lwt_eio.run_lwt
  @@ fun () ->
  Dream.serve
  @@ fun _ ->
  let* () =
    Lwt_eio.run_eio
    @@ fun () -> Eio.Flow.copy_string "Sending response\n" (Eio.Stdenv.stdout env)
  in
  Dream.html "Good morning, world!"
;;
