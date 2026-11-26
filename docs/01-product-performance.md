# Business Question 

Which products generate the highest and lowest sales revenue, and how does their performance change during the report period? 

### Analysis Plan 

To answer this question, the analysis will investigate:

| Analysis Area | Why we are Investigating it | 
| --- | --- |
| Revenue by product category | Identify which areas of the product range contribute most and least to sales value. |
| Units sold compared with revenue | Check whether high sales volume also means high revenue |
| Average revenue per unit | Understand weather some categories generate more value from each unit sold |
| Performance by product type | Move beyond broad categories and identify the actual products driving performance. |
| Performance over time | Determine whether strong and weak products remain consistent throughout |

---

<span id="q1-1"></span>

### Q1.1 - Which product categories generate the most and least sales revenue across the whole business?

### Visual Result

![Sales Revenue by Product Category](../assets/images/q1-1-category-sales-revenue.png)

### What I found? 

Coffee generated the highest sales revenue at £269,952.45, followed by Tea at £196,405.95.

There is a noticeable gap between these two categories and the rest of the product range, with the Bakery third at £82,312.64.

Packaged Chocolate generated the lowest sales revenue at £4,407.64

At this stage, this only tells me **which categories generate the most and least revenue**. It does not yet explain whether Coffee and Tea lead because they sell more units, generate more revenue from each unit, or a combination of both.

### What I think it means 

Coffee and Tea clearly generate the most sales revenue, but this result alone does not explain what is driving performance.

Their higher revenue could come from selling more units, generating more revenue from each unit sold, or a combination of both. 

The next step is therefore to compare sales volume with total revenue to understand whether more units is the main reason these categories lead.

[View the supporting notebook](../python/notebooks/01-product-performance.ipynb)

---

<span id="q1-2"></span>

## Q1.2 — Does Selling More Units Mean More Revenue?

### Why This Matters

Q1.1 showed that Coffee and Tea generate the highest total sales revenue.

The next question is whether they generate more revenue simply because they sell more units, or whether other categories can generate strong revenue while selling far fewer units.

To investigate this, I compared the **number of units sold** with the **sales revenue generated** by each product category.

### How I Investigated It

I used the category totals already calculated earlier and ranked the categories by the **number of units sold**.

I then calculated the business-wide average revenue generated per unit:

$$
\frac{\text{Total sales revenue}}{\text{Total units sold}}
= £3.26\text{ per unit}
$$

This gave a reference point for comparing the categories.

```mermaid
flowchart LR
   A[Rank Categories<br>by units sold]
   B[Compare units sold<br>with sales revenue]
   C[Calculate business-wide<br>£3.26 revenue per unit]
   D[Plot both measures<br>on a scatter chart]
   E[Compare categories<br>with the £3.26 reference]

   A --> B --> C --> D --> E
```

The scatter plot places the **number of units sold  on the x-axis** and **sales revenue on the y-axis**

The dashed line represents the business-wide average of **£3.26 revenue per unit**. Categories above the line generate more revenue per unit than the business average, while categories below the line generate less. 

### Visual Analysis
![Sales revenue vs Units Sold by Product Category](../assets/images/q1-2-units-vs-revenue.png)

### Results

1. **Coffee and Tea lead in both units sold and total sales revenue.** This suggests that the large number of units they sell is an important reason why they generate the most revenue.

2. **Bakery follows the general pattern.** It ranks third for units sold and also generates the third-highest sales revenue.

3. **Coffee beans stand out from the general pattern.** Only `1,828` units were sold, yet the category generated `£40,085.25` in revenue. This is much more revenue than several categories that sold a similar or greater number of units.

4. **Flavours shows the opposite pattern.** It sold `10,511` units but generated only `£8,408.80`, while Coffee beans sold far fewer units and generated considerably more revenue.

Overall, selling more units generally appears to increase total revenue, but the number of units sold does **not fully explain** the differences between product categories.

### What I Think This Means

Selling more units generally helps a category generate more total revenue, which is clear with Coffee and Tea.

However, the number of units sold does not explain everything. Coffee beans generate strong revenue despite selling far fewer units, while Flavours sells considerably more units but generates much less revenue.

This suggests that another factor is affecting performance: **how much revenue is generated from each unit sold**.

The next step is therefore to compare the **revenue per unit** for each product category.

[View the supporting notebook](../python/notebooks/01-product-performance.ipynb)

---

<span id="q1-3"></span>

## Q1.3 — Which Product Categories Generate the Most Revenue per Unit?

### Why This Matters

Q1.2 showed that the number of units sold does not fully explain the revenue generated by each product category.

Coffee beans generated strong revenue despite selling far fewer units, while Flavours sold considerably more units but generated much less revenue.

This suggested that the amount of **revenue generated from each unit sold** could help explain why some categories perform differently.

The next step was therefore to calculate and compare **revenue per unit** for each product category.

### How I Investigated It

I calculated the revenue generated per unit for each product category using:

$$
\frac{\text{category sales revenue}}{\text{total units sold}}
$$

I then ranked the categories from highest to lowest revenue per unit.

To make the comparison easier to interpret, I used the business-wide average of **£3.26 revenue per unit** from Q1.2 as a reference point. 

Finally, I displayed the results in a horizontal bar chart so that each category could be compared differently with the business average.

### Visual Analysis
![Revenue per Unit by Product Category](../assets/images/q1-3-revenue-per-unit.png)

### Results

1. **Coffee beans** generate the highest revenue per unit at `£21.93`, followed by **Branded** at `£17.53`.

2. **Loose Tea** and **Packaged Chocolate** also generate substantially more revenue per unit than the business-wide average, at `£9.27` and `£9.05` respectively.

3. **Drinking Chocolate** and **Bakery** are slightly above the business-wide average of `£3.26`, at `£4.15` and `£3.55` per unit.

4. **Coffee** and **Tea** both fall below the business-wide average at `£3.02` and `£2.82` per unit.

5. **Flavours** generates the lowest revenue per unit at `£0.80`.


### What I Think This Means

The results show that product categories can generate revenue in very different ways.

Coffee beans and Branded generate much more revenue from each unit sold, which helps them produce meaningful revenue despite selling relatively few units.

Coffee and Tea show the opposite pattern. Their revenue per unit is below the business average, but they still generate the highest total revenue because they sell far more units than the other categories.

Flavours highlights why looking only at the number of units sold can be misleading. It sells a relatively large number of units, but the low revenue generated from each unit limits its total revenue.

Overall, product performance is better understood by looking at both the **number of units sold** and the **revenue generated per unit**, rather than either measure on its own.

[View the supporting notebook](../python/notebooks/01-product-performance.ipynb)

---

<span id="q1-4"></span>

## Q1.4 - Which Product Types Generate the Highest and Lowest Sales Revenue?

### How I Investigated It.
I used SQL to select the product_category and the product_type, this was then grouped together to I could see the individual performance of the product type and how it did within it's category.

For each product type, I calculated the total number of units sold and the total sales revenue generated. I then ranked the results from highest to lowest based on sales revenue.

Using pandas, I selected the five highest and five lowest revenue-generating product types. Rather than displaying all 29 product types, this allowed me to focus on the differences between the strongest and weakest performers. 

I included the product category alongside each product type in the chart to make it easier to identify which categories appear most frequently among the highest and lowest performers, and whether any product types from other categories stand out.

### Visual Analysis

![Highest and lowest Revenue Product Type](../assets/images/q1-4-product-type-revenue.png)

### What I Found

- **Barista Espresso** was the highest-performing product type, generating $£91,406.20$ in sales revenue.

- **Brewed Chai Tea**, **Hot chocolate**, and **Gourmet brewed coffee** performed at fairly similar levels, generating between $£70,034.60$ and $£77,081.95$.

- The five lowest-performing product types are much closer together, generating between approximately $£1,340$ and $£2,712$. **Green beans** was the lowest performer at $£1,340.00$.

- Both **Coffee** and **Tea** have two product types within the top five. Coffee contains Barista Espresso and Gourmet brewed coffee, while Tea contains Brewed Chai tea and Brewed Black tea.

- **Hot chocolate** also performs strongly, ranking third among the product types even though Drinking Chocolate does not generate as much total category revenue as Coffee or Tea.

### What do I Think This Means
In Q1.1, when we looked at sales revenue by product category, Coffee generated $£269{,}952.45$ and Tea generated $£196{,}405.95$.

```math
\begin{aligned}
\text{Combined revenue} &=
\underbrace{£91{,}406.20}_{\text{Barista Espresso}}
+

\underbrace{£70{,}034.60}_{\text{Gourmet brewed coffee}}
= £161{,}440.80 \\[20pt]

\text{Revenue contribution} &=
\frac{161{,}440.80}{269{,}952.45}
\times 100 \approx 59.80\%
\end{aligned}
```

So, two of the top five product types accounted for 59.80% of the total category sales revenue in Coffee.

```math
\begin{aligned}
\text{Combined revenue} &=
\underbrace{£77{,}081.95}_{\text{Brewed Chai tea}}
+
\underbrace{£47{,}932.00}_{\text{Brewed Black tea}}
= £125{,}013.95 \\[20pt]

\text{Revenue contribution} &=
\frac{125{,}013.95}{196{,}405.95}
\times 100 \approx 63.65\%
\end{aligned}
```
For Tea, this was even more noticeable, with two product types accounting for 63.65% of its total category revenue.

Drinking Chocolate ranked fourth in category revenue, but Hot chocolate ranked third in revenue across all product types. It performs well on its own, alongside the leading product types from Coffee and Tea.

As we saw in Q1.1, Flavours ($£8{,}408.80$) and Packaged Chocolate ($£4{,}407.64$) generated the lowest category revenues. However, Organic Chocolate accounts for around **38.11%** of Packaged Chocolate's revenue, while Sugar free syrup accounts for **27.64%** of Flavours' revenue.

Although these product types generate relatively low revenue compared with others, they still contribute a noticeable amount to their own categories.

This is useful information because it allows the business to see which product types are performing best within each category and which may be worth focusing on further.

Even if a category is not performing as well in total revenue, we can still identify which product types are making the largest and smallest contributions within it.

[View the supporting notebook](../python/notebooks/01-product-performance.ipynb)

---

