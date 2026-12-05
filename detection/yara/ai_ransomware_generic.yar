rule Susp_LLM_Driven_Loader_Strings
{
    meta:
        description = "Binary embedding LLM API usage together with file enumeration and interpreter strings (PromptLock-style behaviour, heuristic)"
        author = "Imran Gulam Kadir Khan - RedKross Research"
        date = "2026-12-05"
        reference = "ESET PromptLock research 2025"
        severity = "medium"
        note = "Heuristic. Test against goodware (developer tools, AI clients) before deploying."
    strings:
        $llm1 = "/api/generate" ascii wide
        $llm2 = "/api/chat" ascii wide
        $llm3 = ":11434" ascii wide
        $llm4 = "gpt-oss" ascii wide nocase
        $lua1 = "gopher-lua" ascii
        $lua2 = "lua_State" ascii
        $enum1 = "filepath.Walk" ascii
        $enum2 = "WalkDir" ascii
        $ransom1 = "encrypt" ascii wide nocase
        $ransom2 = "exfiltrat" ascii wide nocase
    condition:
        uint16(0) == 0x5A4D and filesize < 20MB and
        (1 of ($llm*)) and (1 of ($lua*)) and (1 of ($enum*)) and (1 of ($ransom*))
}
