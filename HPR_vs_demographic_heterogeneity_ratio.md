# Matrices HPR 与 Demographic Heterogeneity Ratio 的区别

## 核心结论

Matrices 计算的 HPR 与 `exp1_subgroups_c.pdf` 中的 Heterogeneity Ratio
虽然都采用“模型异质性除以 Human 异质性”的形式，但测量的是不同层次的
异质性，数值不能互换，也不能直接相互比较。

- **Matrices HPR** 测量总体受访者之间的方差保留程度，不使用 demographic
  labels。
- **Demographic Heterogeneity Ratio** 测量 gender、age、education 等人口群体
  之间的回答分布差异是否被模型保留。

两项分析在概念上互补，但没有必要把两张完整图都放在主文中。

## 方法对比

| 方面 | Matrices HPR | `exp1_subgroups_c.pdf` 中的 ratio |
|---|---|---|
| 核心问题 | 对同一问题，不同个体之间的总体差异保留了多少？ | 不同 demographic subgroups 之间的差异保留了多少？ |
| 是否使用 demographics | 否 | 是，覆盖 8 个 demographic attributes |
| 分析单位 | Question x run | Question x demographic attribute |
| Human heterogeneity | 个体 expected scores 的样本方差 | Subgroup ordinal distributions 之间的 weighted pairwise Wasserstein-1 distance |
| Ratio | `Var_Mistral / Var_Human` | `H_Mistral / H_Human` |
| Run 处理 | 每个 run 单独计算，再跨 runs 汇总 | 先在 respondent-item 层级平均 model runs，再计算 subgroup heterogeneity |
| 不确定性 | 当前报告 run-to-run variation | 2,000 次 respondent-cluster bootstrap confidence intervals |
| 科学解释 | Overall between-respondent diversity | Demographic structure fidelity |

## 1. Matrices HPR

Matrices 分析将两个实验都表示为：

```text
respondent x item
```

其中：

- Experiment 1 的 item 是 survey question；
- Experiment 2 的 item 是 scene image。

对每个 item \(j\)，在 Human 和 Mistral 均有有效值的同一组 respondents 上分别
计算样本方差：

$$
\operatorname{Var}_{H}(j)
=
\operatorname{Var}_{i\in S_j}\!\left(Y_H(i,j)\right),
$$

$$
\operatorname{Var}_{M}(j)
=
\operatorname{Var}_{i\in S_j}\!\left(Y_M(i,j)\right).
$$

然后定义：

$$
\mathrm{HPR}_j
=
\frac{\operatorname{Var}_{M}(j)}
     {\operatorname{Var}_{H}(j)}.
$$

解释为：

- `HPR = 1`：Mistral 完整保留 Human 的 between-respondent variance；
- `HPR < 1`：总体个体异质性被压低；
- `HPR > 1`：总体个体异质性被放大。

Experiment 1 当前 condition-level median HPR 为：

| Condition | HPR |
|---|---:|
| W Persona | 0.025 |
| W No Persona | 0.002 |
| W+Pro Persona | 0.100 |
| W+Pro No Persona | 0.056 |

这些结果表明，在当前 expected-score matrix representation 下，Mistral 在同一
问题上的 respondents 总体方差远低于 Human。

该指标的实现位于：

```text
analysis_matrices/mistral_common_heterogeneity/
diagnostics/run_common_heterogeneity.py
```

## 2. Demographic Heterogeneity Ratio

`exp1_subgroups_c.pdf` 不计算所有 respondents 的总体方差。它首先针对每个：

```text
question x demographic attribute x subgroup
```

构造 ordinal response distribution。

对于具有两个或更多 subgroup levels 的 attribute，Human heterogeneity 定义为
subgroup distributions 之间的 sample-size-weighted average pairwise
Wasserstein-1 distance：

$$
H_{q,a}
=
\frac{
\sum_{g<h} n_g n_h
W_1\!\left(P_{q,g},P_{q,h}\right)
}{
\sum_{g<h} n_g n_h
}.
$$

然后计算：

$$
A_{q,a}
=
\frac{H^{M}_{q,a}}{H^{H}_{q,a}}.
$$

解释为：

- `A = 1`：模型保留 Human 的 demographic subgroup spread；
- `A < 1`：模型压平 demographic group differences；
- `A > 1`：模型放大 demographic group differences。

因此，这个 ratio 回答的不是“模型是否保留总体个体多样性”，而是：

> 模型是否复现了 Human 数据中与 gender、age、education 等人口属性相关的
> subgroup structure？

核心实现位于：

```text
response_aggregation/analysis_notebooks/
bootstrap_experiment1_ordinal_heterogeneity.py
```

## 3. 为什么两个 ratio 可能得出不同结果

一个模型可能保留大量个体差异，但这些差异与 demographic attributes 无关。
这种情况下：

- Matrices HPR 可能较高；
- Demographic Heterogeneity Ratio 可能接近零。

相反，模型也可能依据 persona labels 为不同群体分配高度刻板化的固定回答，
导致不同群体之间差异明显，但每个群体内部的人都非常相似。这种情况下：

- Demographic Heterogeneity Ratio 可能较高甚至超过 1；
- Matrices HPR 仍可能较低。

因此：

> Overall individual diversity 不等于 demographic structure fidelity。

两个 ratio 不能被当作同一个指标，也不应该直接比较，例如不能因为一个 ratio
是 0.10、另一个是 0.40，就认为后者在同一意义上保留了四倍异质性。

## 4. 当前 `exp1_subgroups_c.pdf` 的特别限制

论文模板中的：

```text
figures/exp1/exp1_subgroups_c.pdf
```

与源项目中的以下文件完全相同：

```text
results/exp1_heterogeneity_final/
figure_exp1_heterogeneity_ratio_all_attributes_all_items.pdf
```

这是一个使用全部 10 个 items、没有应用 Human practical-zero filter 的
descriptive figure。源分析说明明确指出，它不能替代 thresholded primary figure，
因为 Human subgroup heterogeneity 很小时，ratio denominator 会不稳定。

当前各 attributes 的 point-stable item 数包括：

| Attribute | Point-stable items |
|---|---:|
| Gender | 4/10 |
| Age | 2/10 |
| Education | 6/10 |
| Employment status | 4/10 |
| Financial situation | 6/10 |
| Household size | 0/10 |
| Region | 4/10 |
| Municipality size / urbanicity | 1/10 |

特别是 Household size 没有任何 point-stable item，Municipality size 只有一个。
因此，不建议把当前这个 all-items 版本未经说明直接作为主论文的正式 subgroup
结论图。

## 5. 两项分析是否都需要保留

建议保留两项分析，因为它们分别回答论文中的两个不同问题：

1. **Overall heterogeneity preservation**：Mistral 是否保留同一 item 上的总体
   between-respondent variance？
2. **Demographic heterogeneity fidelity**：Persona conditioning 是否恢复 Human
   数据中真实的 demographic subgroup structure？

但是，没有必要把两套完整图都放在主文中。更合适的论文安排是：

- 主文使用一个紧凑的 cross-experiment HPR table 或 figure，报告 Experiment 1
  和 Experiment 2 的 overall variance preservation；
- 同时保留 demographic subgroup analysis，用于回答 Persona 是否恢复真实群体
  结构；
- 完整的 8-attribute subgroup figure 放入 appendix；
- 主文只报告最重要且 Human denominator 稳定的 demographic attributes，或者
  使用 thresholded primary summary；
- Household size 等 denominator 不稳定的结果只能作为描述性结果，不进行强
  substantive interpretation。

## 6. 推荐命名

为了避免 FAccT 读者把两个 ratio 混为一谈，建议不要在论文中都简称为
“Heterogeneity Ratio”。可以分别命名为：

### Overall matrix metric

**Within-item Variance Preservation Ratio (HPR or VPR)**

$$
\mathrm{HPR}
=
\frac{\operatorname{Var}_{Mistral}}
     {\operatorname{Var}_{Human}}.
$$

### Demographic metric

**Demographic Subgroup Heterogeneity Ratio (DHR)**

$$
\mathrm{DHR}
=
\frac{H^{Mistral}_{\text{subgroup }W_1}}
     {H^{Human}_{\text{subgroup }W_1}}.
$$

这样的命名能清楚区分：

- HPR/VPR：总体个体差异的保留；
- DHR：人口群体差异结构的保留。

## 7. 解释限制

Matrices HPR 还需要保留一个重要 caveat：Human values 来自实际选择，而
Mistral matrices 使用 probability-weighted expected scores。概率平均可能在数学
上压低模型方差，因此 observed attenuation 可能部分来自 probabilistic smoothing。

最稳妥的论文表述是：

> Across the Mistral simulations, both experiments show substantial and
> systematic attenuation of between-respondent heterogeneity under the
> validated matrix representations.

不应仅根据 matrices HPR 就断言模型在所有可能的 response representations 下都
发生同等程度的 heterogeneity collapse。
