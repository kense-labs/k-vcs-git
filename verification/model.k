import std;
import vcs_git from "..";
import os;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 132 { let n = i % 66; var s = str(""); for j in n { s.push(97); } if i >= 66 && n > 0 { s[n - 1] = 103; }
        var info = vcs_git::Info { "main", .. }; let ok = vcs_git::detached(s, info);
        law(i, i == 40 || i == 64, ok, if ok { info.detached && info.oid[..] == s[..] } else { info.branch[..] == "main" && !info.detached }); }
}
