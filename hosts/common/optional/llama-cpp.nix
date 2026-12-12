{
    config,
    pkgs,
    lib,
    ...
}:

{
    environment.systemPackages = with pkgs; [
        llama-cpp
    ];
}
