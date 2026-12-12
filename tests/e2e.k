import std;
import vcs_git from "..";
import os;

fn main() {
    var info = vcs_git::Info { .. }; assert(vcs_git::repository_info(".", info) && info.oid.len >= 40);
    let root = str("仓库-", random_seed()); let dir = str(root, "/.git"); let head = str(dir, "/HEAD"); let packed = str(dir, "/packed-refs");
    assert(make_dir(root) && make_dir(dir) && write_file(head, "ref: refs/heads/中文\n"));
    assert(!vcs_git::repository_info(root, info)); let old = "0123456789012345678901234567890123456789";
    let line = str(old, " refs/heads/中文\n"); assert(write_file(packed, line) && vcs_git::repository_info(root, info) && info.branch[..] == "中文" && info.oid[..] == old);
    assert(write_file(head, old) && vcs_git::repository_info(root, info) && info.detached);
    assert(delete_file(head) && delete_file(packed) && delete_dir(dir) && delete_dir(root));
    print("E2E OK");
}
