# 传感器读数模型接口草案

建议导入名为 `device_sensor`。以下为讨论用伪签名，未承诺 K ABI。

```text
sample_sensor(input, options) -> Result
sensor_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 设备句柄与读写请求，首个夹具使用「为传感器读数模型构造最小有效设备句柄与读写请求，调用 sample_sensor。对照组覆盖模拟设备短读、重连和停用」 |
| 成功 | 返回采样或确认，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。移除后不得继续使用旧句柄 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
