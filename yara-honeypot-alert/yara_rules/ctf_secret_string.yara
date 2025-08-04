rule CTF_Secret_Message
{
    meta:
        description = "Detects hidden CTF message"
    strings:
        $msg = "Top secret CTF üzenet"
    condition:
        $msg
}
