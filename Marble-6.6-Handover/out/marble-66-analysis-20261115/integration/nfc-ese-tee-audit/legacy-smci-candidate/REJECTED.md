# V1 拒绝整合

该目录的布局、FD 及发布测试不构成完整引用生命周期验证。实际 V1 函数已在 `../legacy-smci-v2-candidate/v1-secure-ref-negative.json` 中复现：INVOKE OO 和 callback OI 在 BO/copy 先失败时分别遗留两份尚未接管的 remote 引用；第二个 file 构造失败时分别遗留一份。

因此本目录 source SHA256 `e1e8d0d94a1cb48d165e4f83f483f9a52e393dc66e452558abfe771d02890fd3`、unsigned module SHA256 `013acc81bff9506728a2e564f40fad042b9e1f6a698532e836e76ef359e23453` 均不得整合、签名、上机或作为已修复证据。保留原始文件用于负控和复核。V2 是另一独立、仍未接受的候选。
