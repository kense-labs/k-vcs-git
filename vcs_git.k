namespace vcs_git;

import std;
import os;

struct Info { branch: u8[..255] = "", oid: u8[..64] = "", detached: bool = false }
fn object_id(s: const u8[:]) -> bool {
    if s.len != 40 && s.len != 64 { return false; } for c in s { if ascii::hex_value(c) < 0 { return false; } } return true;
}
fn detached(s: const u8[:], out: Info&) -> bool {
    if !object_id(s) { return false; } out = Info { "", s, true }; return true;
}
fn repository_info(root: const u8[:], out: Info&) -> bool {
    if root.len == 0 || contains(root, 0) { return false; }
    let dir = str(root, "/.git/"); let path = str(dir, "HEAD"); var data: u8[>..] = [];
    if !read_file(path, data) { return false; }
    let head = trim(data); if !starts_with(head, "ref: ") { return detached(head, out); }
    let ref = head[5..];
    if !starts_with(ref, "refs/heads/") || ref.len <= 11 || ref.len > 255 || find(ref, "..") >= 0 || ends_with(ref, "/") || contains(ref, 92) { return false; }
    for c in ref { if c <= 32 || c == 127 || contains(":?*[~^", c) { return false; } }
    let file = str(dir, ref); var hash: u8[>..] = [];
    if !read_file(file, hash) {
        let packed = str(dir, "packed-refs"); var rows: u8[>..] = []; if !read_file(packed, rows) { return false; }
        for line in split(rows, 10) { let id, name, ok = split_once(line, 32); if ok && name == ref { hash.append(id); break; } } }
    if !object_id(trim(hash)) { return false; }
    out = Info { ref[11..], trim(hash), false }; return true;
}
