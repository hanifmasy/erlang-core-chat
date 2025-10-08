-module(start_http).
-export([start/0]).

start() ->
    inets:start(),
    {ok, _} = inets:start(httpd, [
        {port, 8080},
        {server_name, "yaws"},
        {server_root, "/tmp"},
        {document_root, "/var/yaws/www"},
        {bind_address, {0,0,0,0}}
    ]),
    receive after infinity -> ok end.