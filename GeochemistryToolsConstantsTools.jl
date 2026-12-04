# SPDX-FileCopyrightText: Copyright © 2026 Jarred C Lloyd 83tqjge4e@mozmail.com
#
# SPDX-License-Identifier: MPL-2.0

using SHA

function generate_checksums(dir::String)
    out_path = joinpath(dir, "checksums.sha256")
    open(out_path, "w") do io
        for f in sort(readdir(dir))
            endswith(f, ".yaml") || continue
            hash = bytes2hex(open(sha256, joinpath(dir, f), "r"))
            println(io, "$hash  $f")
        end
    end
end

function normalize_yaml_dir(dir::String)
    for f in readdir(dir)
        endswith(f, ".yaml") || continue

        path = joinpath(dir, f)
        bytes = read(path)

        # remove UTF-8 BOM if present
        if length(bytes) >= 3 && bytes[1:3] == UInt8[0xEF, 0xBB, 0xBF]
            bytes = bytes[4:end]
        end

        # CRLF -> LF, lone CR -> LF
        out = UInt8[]
        i = 1
        while i <= length(bytes)
            if i < length(bytes) && bytes[i] == 0x0d && bytes[i+1] == 0x0a
                push!(out, 0x0a)
                i += 2
            elseif bytes[i] == 0x0d
                push!(out, 0x0a)
                i += 1
            else
                push!(out, bytes[i])
                i += 1
            end
        end

        write(path, out)
    end
end
