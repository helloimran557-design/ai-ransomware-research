rule Susp_Ransomware_Partial_Encryption_Config
{
    meta:
        description = "Strings suggesting configurable partial/intermittent encryption modes"
        author = "Imran Gulam Kadir Khan - RedKross Research"
        date = "2026-12-05"
        severity = "medium"
        note = "Heuristic; tune on your environment."
    strings:
        $m1 = "SmartPattern" ascii wide nocase
        $m2 = "DotPattern" ascii wide nocase
        $m3 = "fast_mode" ascii wide nocase
        $m4 = "encrypt_percent" ascii wide nocase
        $m5 = "chunk_size" ascii wide nocase
        $m6 = "skip_extensions" ascii wide nocase
        $k1 = "vssadmin" ascii wide nocase
        $k2 = "shadowcopy" ascii wide nocase
    condition:
        uint16(0) == 0x5A4D and filesize < 15MB and 2 of ($m*) and 1 of ($k*)
}
