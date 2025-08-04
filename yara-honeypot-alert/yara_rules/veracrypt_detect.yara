rule Detect_VeraCrypt_Container
{
    meta:
        description = "Detects presence of a VeraCrypt container based on magic bytes"
        author = "D4ll4s"
        reference = "https://veracrypt.fr"
    strings:
        $vc_magic1 = { 56 43 52 54 01 }
        $vc_magic2 = { 56 43 52 54 02 }
    condition:
        $vc_magic1 at 0 or $vc_magic2 at 0
}

