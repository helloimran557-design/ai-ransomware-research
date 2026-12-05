rule Susp_Ransom_Note_Text
{
    meta:
        description = "Generic ransom note text file"
        author = "Imran Gulam Kadir Khan - RedKross Research"
        date = "2026-12-05"
        severity = "high"
    strings:
        $a1 = "your files have been encrypted" ascii wide nocase
        $a2 = "all your files are encrypted" ascii wide nocase
        $b1 = ".onion" ascii wide nocase
        $b2 = "tor browser" ascii wide nocase
        $c1 = "decrypt" ascii wide nocase
        $c2 = "bitcoin" ascii wide nocase
        $c3 = "do not rename" ascii wide nocase
        $c4 = "your unique id" ascii wide nocase
    condition:
        filesize < 20KB and (1 of ($a*)) and (1 of ($b*)) and (1 of ($c*))
}
