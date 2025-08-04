rule Detect_LUKS_Header
{
    meta:
        description = "Detects presence of a LUKS (Linux Unified Key Setup) volume"
    strings:
        $luks_magic = { 87 48 86 3B 95 5A } // LUKS magic header
    condition:
        $luks_magic at 0
}
