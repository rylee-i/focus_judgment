# 焦点判断任务（Focus） · PsychoPy 复刻版

把原 E-Prime 3 程序 `3_焦点判断\Focus.es3`（听一句话，判断说话人强调的是 主语 / 谓语 / 宾语 / 整句）改写成 PsychoPy 版本：本地脚本 + Pavlovia 工程各一套。条件表来自 `focus_trial_lists (6).xlsx`，素材来自 `3_焦点判断`。

## 一、两种跑法

```
"D:\PsychoPy\python.exe" focus_judgment.py     # 弹窗问 被试编号 / 场次 / 版本 / 全屏
run_experiment.bat                             # 双击等效
```

参数：`--participant 101`、`--session 1`、`--list 3`（强制版本）、`--windowed`、`--dry-run`（只打印计划）、`--autotest`（0.05 倍时长 + 自动按键自检）。

线上：Builder 打开 `focus_judgment.psyexp` → 登录 → Sync → PILOTING 点 Pilot 拿 1 小时临时链接 → RUNNING 拿长期链接：

```
https://run.pavlovia.org/<用户名>/focus_judgment/html/?participant=101
```

资源约 **100 MB**（640 + 56 个 wav、73 张 png），已写进 Builder 的 Resources 列表。

## 二、被试分配

- 版本：`Ver = (ID-1) % 4 + 1`（与表格 `(p-1) mod 4 + 1` 一致；32 人每版 8 人，超过 32 继续循环）
- 键位**固定**，不区分被试：主键盘 `1=主语  2=谓语  3=宾语  4=整句`；反应屏 `resp_<组>_T<V>T<O>.png` 从左到右就是 主语 动词 宾语 整句，与键位一一对应（同句的所有焦点/语调/操纵版本共用一张反应屏）

## 三、流程与时间线

指导语 `instruction_focus.png`（Enter）→ 练习 12 试次（**按表格既定顺序**、每题前有哔声）：答对显示「正确」；答错显示「错误，正确答案是<屏幕上那个选项的词>」，如「错误，正确答案是饼」「错误，正确答案是整句」；超时未按显示「未作答，正确答案是…」。键 1/2/3 分别显示该句的主语/动词/宾语原词，键 4 显示「整句」（与反应屏第四列的文字一致）
→ 练习结束屏 `5_Pra_end.png`（1=进入正式 / 2=重新练习，最多 3 轮）→ `6_Exp.png`（空格）
→ 640 试次 = **5 部分 × 128**，每部分后休息（共 4 次），`7_break.png` + 「第 k / 5 部分结束」→ `8_end.png`

单试次（按 `Focus-999-1.txt` 反推：原始 onset-to-onset 中位数 6600 ms = 5050 ms 固定部分 + 句长）：

1. 哔声 0.1 s
2. 空白 0.300 s
3. 句子（`StiDuration/1000`）
4. 空白 0.500 s
5. 注视点「+」0.500 s
6. 反应屏 ≤3.000 s（按键即结束；E-Prime 的 `OnsetToOnsetTime` 就是 3000 ms）
7. 空白 0.650 s（ITI）

练习每题后 2.000 s 反馈屏。

## 四、试次构成（640）

- 512 自然录音 = 4 组 × 16 声调组合 × 4 焦点 × 2 语调（`Scored=1`，可算正确率）
- 128 操纵刺激 = 64 个中焦陈述句 × {noExp, noPFC}（`Cue≠Nat`，`Scored=0`）：**没有唯一正确答案**，CorrectKey 只填来源句的中焦答案（谓语）作参照；分析时按 `Scored=1` 筛选后再算正确率，操纵刺激不参与剔除判断
- 每 block（数据里的 blockcount 1–8，每 block 80 试次）：64 自然 + 16 操纵；休息按 128 试次的“部分”切，所以休息落在 block 中间（block 2 的第 49 试次后 = 第 128 试次）

## 五、数据

`data\focus_<被试>_ver<版本>_<时间戳>.csv`，UTF-8-SIG，一行 = 一次呈现。

字段：`Ver, listNo, listName, phase, event, part, blockcount, trialcount, trialinblock, stimuNO, Group, VTone, OTone, Focus, Inton, Wav, StiDuration, Answer, AnsKey, CorrectKey, Cue, FocusAns, Scored, HalfSet, RespImg, Subj, Verb, Obj, Sentence` + `resp, respKey, acc, rt`（毫秒）+ 各阶段绝对时刻 `t_audio_onset`…`t_trial_end`、`audioDur`、`feedback`、`frameRate`、`winSize`。

线上结果 CSV 额外带 loop 变量与 `ansKey`、`Ver`。

自检（`--autotest`，被试 99 → 版本3）：660 行 = 1 指导语 + 12 练习 + 1 练习结束 + 1 正式提示 + 640 正式 + 4 休息 + 1 结束；Trialcount 1–640 连续、5 部分各 128；640 条 Wav 无重复、64 张反应屏无缺；AnsKey 分布 128/256/128/128（谓语占 40%，与表格说明一致）；acc 全 1、无负 RT。

## 六、与原程序的差异 / 待确认

1. **练习顺序不随机**：直接按「练习」页给出的 12 条顺序（第一条陈述、相邻不同句、各键各 3 条），因为表格是按这个顺序设计的。
2. **正式不反馈**；练习反馈按你的要求改为显示**具体词语**：`CorrectKey=1/2/3` 取该句的 `Subj/Verb/Obj` 原词（如「小红」「搬」「床」），`CorrectKey=4` 显示「整句」，不再出现「主语/谓语/宾语」这类类别名，也不再带「（按N）」。
3. **640 = 5 部分 × 128，休息 4 次**（按你确认的结构）。注意这与表格“8 个 block×80”的 block 边界不一致：休息点（128/256/384/512）落在 block 中间，数据里 `blockcount` 仍按原表 1–8、`part` 按 1–5。
4. `HalfSet` 列只是备选方案（576 试次）用的，当前是**全量 640**。
5. 每试次哔声沿用你在前两个实验里确认的口径。

## 七、文件清单

- `focus_judgment.py` — 本地主程序
- `focus_judgment.psyexp` — Builder/Pavlovia 工程（4 个版本 loop，`nReps=nrep[i]`）
- `run_experiment.bat`
- `resources\` — `list1.csv`…`list4.csv`（各 640）、`practice_trials.csv`（12）、`assignment.csv`（32）、`audio\IF`（640 wav）、`audio\IFP`（56 wav）、`img\`（64 张正式反应屏 + 8 张练习反应屏 + `instruction_focus.png`）、`5_Pra_end.png`、`6_Exp.png`、`7_break.png`、`8_end.png`、`Beep.wav`
- `data\` — 运行结果（含一份 autotest 自检 CSV，可删）
