rule LUKS_Container
{
    meta:
        description = "Detects LUKS encrypted container"
        author = "EthicalHackerProfessor"
        last_modified = "2025-08-02"
    strings:
        $header = "LUKS\xba\xbe" ascii
    condition:
        $header at 0
}
