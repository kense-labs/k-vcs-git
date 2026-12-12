# k-vcs-git

K 语言的仓库元数据读取库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 读取普通 Git 仓库 HEAD、松散分支或 packed-refs，支持 SHA-1、SHA-256 和分离头。未支持 worktree 指针、对象遍历、重命名或合并分析。

## 使用

```k
import vcs_git from "kense-labs/k-vcs-git@main";
```

[实际接口](vcs_git.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为分离头长度 0 至 65 与十六进制破坏，检查错误不覆盖旧值。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
