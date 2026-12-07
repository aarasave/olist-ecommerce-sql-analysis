# Olist Brazilian E-Commerce – SQL Query Results

This document presents the results and key business insights obtained by executing 26 SQL analysis queries on the Olist Brazilian E-Commerce dataset using PostgreSQL.

**Dataset:** [Olist Brazilian E-Commerce Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)  
**Database:** PostgreSQL  
**SQL Editor:** pgAdmin 4  
**Total Business Analysis Queries:** 26

---

## 1. Data Quality Checks

Before performing business analysis, the dataset was examined to assess data quality and reliability.

The following checks were performed:

- Total records in each table
- NULL values in important columns
- Duplicate IDs
- Missing or blank values
- Invalid or suspicious values
- Relationships between tables

## 2. Business Analysis – Query Results

The following sections present the results of all 26 SQL queries, along with brief findings from each analysis.

## Q1. What is the total number of orders, customers, and products?

**Query Result**

| Metric | Total |
|:---|---:|
| Total Orders | 99,441 |
| Total Customers | 99,441 |
| Total Products | 32,951 |

**Finding:** The dataset contains 99,441 orders, 99,441 customers, and 32,951 products.

---

## Q2. What is the distribution of orders by order status?

**Query Result**

| Order Status | Total Count |
|:---|---:|
| Delivered | 96,478 |
| Shipped | 1,107 |
| Canceled | 625 |
| Unavailable | 609 |
| Invoiced | 314 |
| Processing | 301 |
| Created | 5 |
| Approved | 2 |

**Finding:** Delivered orders account for the majority of orders in the dataset, while canceled and unavailable orders represent a much smaller share.

---

## Q3. What is the overall delivery success rate?

**Query Result**

| Delivery Success Rate |
|---:|
| 97.02% |

**Finding:** Approximately 97.02% of orders were successfully delivered, indicating a high delivery success rate in the dataset.

---

## Q4. What are the total revenue, average order value, and highest order value?

**Query Result**

| Metric | Value |
|:---|---:|
| Total Revenue | 13,591,643.70 |
| Average Order Value | 137.75 |
| Highest Order Value | 13,440.00 |

**Finding:** The total revenue is 13.59 million, with an average order value of 137.75 and a highest order value of 13,440.00.

---

## Q5. What are the top 10 product categories by total revenue?

**Query Result**

| Product Category | Total Revenue |
|:---|---:|
| health_beauty | 1,258,681.34 |
| watches_gifts | 1,205,005.68 |
| bed_bath_table | 1,036,988.68 |
| sports_leisure | 988,048.97 |
| computers_accessories | 911,954.32 |
| furniture_decor | 729,762.49 |
| cool_stuff | 635,290.85 |
| housewares | 632,248.66 |
| auto | 592,720.11 |
| garden_tools | 485,256.46 |

**Finding:** Health and beauty generated the highest revenue, followed by watches and gifts and bed, bath and table products.

---

## Q6. What are the top 10 product categories by number of items sold?

**Query Result**

| Product Category | Items Sold |
|:---|---:|
| bed_bath_table | 11,115 |
| health_beauty | 9,670 |
| sports_leisure | 8,641 |
| furniture_decor | 8,334 |
| computers_accessories | 7,827 |
| housewares | 6,964 |
| watches_gifts | 5,991 |
| telephony | 4,545 |
| garden_tools | 4,347 |
| auto | 4,235 |

**Finding:** Bed, bath and table had the highest number of items sold, while health and beauty ranked second.

---

## Q7. How does revenue change month by month?

**Query Result**

| Month | Revenue |
|:---|---:|
| 2016-09 | 267.36 |
| 2016-10 | 49,507.66 |
| 2016-12 | 10.90 |
| 2017-01 | 120,312.87 |
| 2017-02 | 247,303.02 |
| 2017-03 | 374,344.30 |
| 2017-04 | 359,927.23 |
| 2017-05 | 506,071.14 |
| 2017-06 | 433,038.60 |
| 2017-07 | 498,031.48 |
| 2017-08 | 573,971.68 |
| 2017-09 | 624,401.69 |
| 2017-10 | 664,219.43 |
| 2017-11 | 1,010,271.37 |
| 2017-12 | 743,914.17 |
| 2018-01 | 950,030.36 |
| 2018-02 | 844,178.71 |
| 2018-03 | 983,213.44 |
| 2018-04 | 996,647.75 |
| 2018-05 | 996,517.68 |
| 2018-06 | 865,124.31 |
| 2018-07 | 895,507.22 |
| 2018-08 | 854,686.33 |
| 2018-09 | 145.00 |

**Finding:** November 2017 recorded the highest monthly revenue at 1,010,271.37. Revenue remained relatively high through much of 2018, with a sharp drop in September 2018.

---

## Q8. Which months recorded the highest number of orders?

**Query Result**

| Month | Total Orders |
|:---|---:|
| 2017-11 | 7,544 |
| 2018-01 | 7,269 |
| 2018-03 | 7,211 |
| 2018-04 | 6,939 |
| 2018-05 | 6,873 |

**Finding:** November 2017 had the highest number of orders, followed by January and March 2018.

---

## Q9. Which product categories have the highest average product prices?

**Query Result**

| Product Category | Average Price |
|:---|---:|
| computers | 1,098.34 |
| small_appliances_home_oven_and_coffee | 624.29 |
| home_appliances_2 | 476.12 |
| agro_industry_and_commerce | 342.12 |
| musical_instruments | 281.62 |
| small_appliances | 280.78 |
| portateis_cozinha_e_preparadores_de_alimentos | 264.57 |
| fixed_telephony | 225.69 |
| construction_tools_safety | 208.99 |
| watches_gifts | 201.14 |
| air_conditioning | 185.27 |
| furniture_bedroom | 183.75 |
| pc_gamer | 171.77 |
| cool_stuff | 167.36 |
| kitchen_dining_laundry_garden_furniture | 164.87 |
| office_furniture | 162.01 |
| music | 158.80 |
| construction_tools_construction | 155.73 |
| costruction_tools_tools | 154.41 |
| industry_commerce_and_business | 148.02 |
| la_cuisine | 146.79 |
| security_and_services | 141.65 |
| auto | 139.96 |
| audio | 139.25 |
| consoles_games | 138.49 |
| home_construction | 137.56 |
| furniture_living_room | 137.01 |
| construction_tools_lights | 135.13 |
| home_confort | 134.96 |
| baby | 134.34 |
| health_beauty | 130.16 |
| luggage_accessories | 128.60 |

**Finding:** Computers had the highest average product price at 1,098.34, significantly higher than the other categories in the displayed results.

---

## Q10. Which customers have placed the highest number of orders?

**Query Result**

The query returned **876 customer records**. The following table shows the first 10 records from the result.

| Customer Unique ID | Total Orders |
|:---|---:|
| 8d50f5eadf50201ccdcedfb9e2ac8455 | 17 |
| 3e43e6105506432c953e165fb2acf44c | 9 |
| 1b6c7548a2a1f9037c1fd3ddfed95f33 | 7 |
| 6469f99c1f9dfae7733b25662e7f1782 | 7 |
| ca77025e7201e3b30c44b472ff346268 | 7 |
| f0e310a6839dce9de1638e0fe5ab282a | 6 |
| dc813062e0fc23409cd255f7f53c7074 | 6 |
| de34b16117594161a6a89c50b289d35a | 6 |
| 12f5d6e1cbf93dafd9dcc19095df0b3d | 6 |
| 47c1a3033b8b77b3ab6e109eb4d5fdf3 | 6 |

**Finding:** The most frequent customer in the displayed results placed 17 orders, indicating repeat purchasing activity. The query returned 876 customer records in total.

---
## Q11. Who are the top 10 highest-spending customers?

**Query Result**

| Customer Unique ID | Total Spent |
|:---|---:|
| 0a0a92112bd4c708ca5fde585afaa872 | 13,440.00 |
| da122df9eeddfedc1dc1f5349a1a690c | 7,388.00 |
| 763c8b1c9c68a0229c42c9fc6f662b93 | 7,160.00 |
| dc4802a71eae9be1dd28f5d788ceb526 | 6,735.00 |
| 459bef486812aa25204be022145caa62 | 6,729.00 |
| ff4159b92c40ebe40454e3e6a7c35ed6 | 6,499.00 |
| 4007669dec559734d6f53e029e360987 | 5,934.60 |
| eebb5dda148d3893cdaf5b5ca3040ccb | 4,690.00 |
| 5d0a2980b292d049061542014e8960bf | 4,599.90 |
| 48e1ac109decbb87765a3eade6854098 | 4,590.00 |

**Finding:** The highest-spending customer spent 13,440.00, considerably more than the other customers in the top 10.

---

## Q12. What is the average spending per customer?

**Query Result**

| Metric | Average Spending |
|:---|---:|
| Average Customer Spending | 142.44 |

**Finding:** The average customer spending across the dataset is 142.44.

---

## Q13. How can customers be segmented based on their spending?

**Query Result**

The following table shows the first 10 records from the result.

| Customer Unique ID | Total Spent | Customer Segment |
|:---|---:|:---|
| 0a0a92112bd4c708ca5fde585afaa872 | 13,440.00 | High Value |
| da122df9eeddfedc1dc1f5349a1a690c | 7,388.00 | High Value |
| 763c8b1c9c68a0229c42c9fc6f662b93 | 7,160.00 | High Value |
| dc4802a71eae9be1dd28f5d788ceb526 | 6,735.00 | High Value |
| 459bef486812aa25204be022145caa62 | 6,729.00 | High Value |
| ff4159b92c40ebe40454e3e6a7c35ed6 | 6,499.00 | High Value |
| 4007669dec559734d6f53e029e360987 | 5,934.60 | High Value |
| eebb5dda148d3893cdaf5b5ca3040ccb | 4,690.00 | High Value |
| 5d0a2980b292d049061542014e8960bf | 4,599.90 | High Value |
| 48e1ac109decbb87765a3eade6854098 | 4,590.00 | High Value |

**Finding:** All 10 displayed customers belong to the High Value segment, based on the spending classification used in the query.

---

## Q14. Which customer states generate the highest revenue?

**Query Result**

| Customer State | Total Revenue |
|:---:|---:|
| SP | 5,202,955.05 |
| RJ | 1,824,092.67 |
| MG | 1,585,308.03 |
| RS | 750,304.02 |
| PR | 683,083.76 |
| SC | 520,553.34 |
| BA | 511,349.99 |
| DF | 302,603.94 |
| GO | 294,591.95 |
| ES | 275,037.31 |
| PE | 262,788.03 |
| CE | 227,254.71 |
| PA | 178,947.81 |
| MT | 156,453.53 |
| MA | 119,648.22 |
| MS | 116,812.64 |
| PB | 115,268.08 |
| PI | 86,914.08 |
| RN | 83,034.98 |
| AL | 80,314.81 |
| SE | 58,920.85 |
| TO | 49,621.74 |
| RO | 46,140.64 |
| AM | 22,356.84 |
| AC | 15,982.95 |
| AP | 13,474.30 |
| RR | 7,829.43 |

**Finding:** São Paulo (SP) generated the highest revenue at 5.20 million, followed by Rio de Janeiro (RJ) and Minas Gerais (MG).

---

## Q15. Which states have the highest average order value?

**Query Result**

| Customer State | Average Order Value |
|:---:|---:|
| PB | 216.67 |
| AP | 198.15 |
| AC | 197.32 |
| AL | 195.41 |
| RO | 186.80 |
| PA | 184.48 |
| TO | 177.86 |
| PI | 176.30 |
| MT | 173.26 |
| RN | 172.27 |
| CE | 171.25 |
| SE | 170.79 |
| RR | 170.21 |
| MS | 164.76 |
| MA | 161.69 |
| PE | 159.46 |
| BA | 152.28 |
| AM | 152.09 |
| GO | 146.78 |
| SC | 144.12 |
| RJ | 142.93 |
| DF | 142.40 |
| RS | 138.13 |
| MG | 137.33 |
| PR | 136.67 |
| ES | 135.82 |
| SP | 125.75 |

**Finding:** Paraíba (PB) recorded the highest average order value at 216.67, while São Paulo (SP) had the lowest at 125.75.

---

## Q16. Which states have the highest number of customers?

**Query Result**

| Customer State | Total Customers |
|:---:|---:|
| SP | 40,302 |
| RJ | 12,384 |
| MG | 11,259 |
| RS | 5,277 |
| PR | 4,882 |
| SC | 3,534 |
| BA | 3,277 |
| DF | 2,075 |
| ES | 1,964 |
| GO | 1,952 |
| PE | 1,609 |
| CE | 1,313 |
| PA | 949 |
| MT | 876 |
| MA | 726 |
| MS | 694 |
| PB | 519 |
| PI | 482 |
| RN | 474 |
| AL | 401 |
| SE | 342 |
| TO | 273 |
| RO | 240 |
| AM | 143 |
| AC | 77 |
| AP | 67 |
| RR | 45 |

**Finding:** São Paulo (SP) has the largest customer base with 40,302 customers, followed by Rio de Janeiro (RJ) and Minas Gerais (MG).

---

## Q17. What are the most commonly used payment methods?

**Query Result**

| Payment Type | Total Payments |
|:---|---:|
| Credit Card | 76,795 |
| Boleto | 19,784 |
| Voucher | 5,775 |
| Debit Card | 1,529 |
| Not Defined | 3 |

**Finding:** Credit cards are the most frequently used payment method, followed by boleto payments.

---

## Q18. What is the contribution of each payment method to total payment value?

**Query Result**

| Payment Type | Payment Value | Percentage of Total |
|:---|---:|---:|
| Credit Card | 12,542,084.19 | 78.34% |
| Boleto | 2,869,361.27 | 17.92% |
| Voucher | 379,436.87 | 2.37% |
| Debit Card | 217,989.79 | 1.36% |
| Not Defined | 0.00 | 0.00% |

**Finding:** Credit card payments account for 78.34% of the total payment value, making them the dominant payment method in the dataset.

---
## Q19. What is the average number of installments for each payment method?

**Query Result**

| Payment Type | Average Installments |
|:---|---:|
| Credit Card | 3.51 |
| Not Defined | 1.00 |
| Boleto | 1.00 |
| Debit Card | 1.00 |
| Voucher | 1.00 |

**Finding:** Credit card payments have the highest average number of installments at 3.51, while all other payment methods average 1 installment.

---

## Q20. What is the average delivery time for orders?

**Query Result**

| Metric | Average Delivery Days |
|:---|---:|
| Average Delivery Time | 12.50 days |

**Finding:** On average, customers received their orders within approximately 12.5 days.

---

## Q21. Which product categories have the longest average delivery time?

**Query Result**

| Product Category | Average Delivery Days |
|:---|---:|
| office_furniture | 20.79 |
| christmas_supplies | 15.67 |
| fashion_shoes | 15.40 |
| security_and_services | 15.00 |
| home_comfort_2 | 14.53 |
| furniture_mattress_and_upholstery | 14.41 |
| home_appliances_2 | 13.86 |
| furniture_living_room | 13.78 |
| garden_tools | 13.66 |
| fashion_underwear_beach | 13.61 |
| consoles_games | 13.54 |
| home_confort | 13.46 |
| computers | 13.44 |
| audio | 13.27 |
| furniture_bedroom | 13.17 |
| computers_accessories | 13.15 |
| home_construction | 13.15 |
| tablets_printing_image | 12.96 |
| musical_instruments | 12.93 |
| fashion_male_clothing | 12.90 |
| dvds_blu_ray | 12.85 |
| furniture_decor | 12.84 |
| electronics | 12.81 |
| telephony | 12.80 |
| bed_bath_table | 12.75 |
| Unknown | 12.74 |
| stationery | 12.67 |
| fixed_telephony | 12.67 |
| watches_gifts | 12.59 |
| baby | 12.45 |
| cool_stuff | 12.31 |
| air_conditioning | 12.19 |
| auto | 12.16 |
| market_place | 12.12 |
| sports_leisure | 12.08 |
| costruction_tools_tools | 12.07 |
| fashio_female_clothing | 11.98 |
| health_beauty | 11.91 |
| construction_tools_safety | 11.86 |
| costruction_tools_garden | 11.84 |
| kitchen_dining_laundry_garden_furniture | 11.80 |
| fashion_sport | 11.79 |
| perfumery | 11.70 |
| toys | 11.63 |
| agro_industry_and_commerce | 11.58 |
| music | 11.55 |
| books_general_interest | 11.55 |
| art | 11.30 |
| home_appliances | 11.22 |
| pet_shop | 11.17 |
| flowers | 11.12 |
| fashion_bags_accessories | 11.03 |
| housewares | 10.87 |
| food_drink | 10.81 |
| small_appliances | 10.74 |
| industry_commerce_and_business | 10.65 |
| diapers_and_hygiene | 10.65 |
| construction_tools_construction | 10.64 |
| luggage_accessories | 10.62 |
| books_technical | 10.58 |
| cds_dvds_musicals | 10.57 |
| cine_photo | 10.50 |
| signaling_and_security | 10.43 |
| drinks | 10.34 |
| small_appliances_home_oven_and_coffee | 9.79 |
| construction_tools_lights | 9.67 |
| food | 9.50 |
| pc_gamer | 9.50 |
| party_supplies | 9.14 |
| fashion_childrens_clothes | 8.86 |
| books_imported | 7.96 |
| portateis_cozinha_e_preparadores_de_alimentos | 7.93 |
| la_cuisine | 7.64 |
| arts_and_craftmanship | 5.67 |

**Finding:** Office furniture has the longest average delivery time at 20.79 days, considerably higher than most other product categories.

---

## Q22. How can orders be classified as On Time, Late, or Not Delivered?

**Query Result**

The following table shows the first 10 records from the query result.

| Order ID | Order Status | Estimated Delivery Date | Actual Delivery Date | Delivery Status |
|:---|:---|:---|:---|:---|
| e481f51cbdc54678b7cc49136f2d6af7 | delivered | 2017-10-18 | 2017-10-10 | On Time |
| 53cdb2fc8bc7dce0b6741e2150273451 | delivered | 2018-08-13 | 2018-08-07 | On Time |
| 47770eb9100c2d0c44946d9cf07ec65d | delivered | 2018-09-04 | 2018-08-17 | On Time |
| 949d5b44dbf5de918fe9c16f97b45f8a | delivered | 2017-12-15 | 2017-12-02 | On Time |
| ad21c59c0840e6cb83a9ceb5573f8159 | delivered | 2018-02-26 | 2018-02-16 | On Time |
| a4591c265e18cb1dcee52889e2d8acc3 | delivered | 2017-08-01 | 2017-07-26 | On Time |
| 136cce7faa42fdb2cefd53fdc79a6098 | invoiced | 2017-05-09 | Not Available | Not Delivered |
| 6514b8ad8028c9f2cc2374ded245783f | delivered | 2017-06-07 | 2017-05-26 | On Time |
| 76c6e866289321a7c93b82b54852dc33 | delivered | 2017-03-06 | 2017-02-02 | On Time |
| e69bfb5eb88e0ed6a785585b27e16dbf | delivered | 2017-08-23 | 2017-08-16 | On Time |

**Finding:** The query uses conditional logic to classify orders based on their actual delivery date compared with the estimated delivery date. The displayed records include both On Time and Not Delivered orders.

---

## Q23. What percentage of delivered orders were delivered late?

**Query Result**

| Metric | Percentage |
|:---|---:|
| Late Delivery Percentage | 8.11% |

**Finding:** Approximately 8.11% of delivered orders were delivered later than their estimated delivery dates.

---

## Q24. What is the average review score for each order status?

**Query Result**

| Order Status | Average Review Score |
|:---|---:|
| Delivered | 4.16 |
| Approved | 2.50 |
| Created | 2.33 |
| Shipped | 2.01 |
| Canceled | 1.81 |
| Invoiced | 1.66 |
| Unavailable | 1.53 |
| Processing | 1.28 |

**Finding:** Delivered orders have the highest average review score at 4.16, while processing orders have the lowest at 1.28.

---

## Q25. How do review scores differ between late and on-time deliveries?

**Query Result**

| Delivery Category | Average Review Score | Total Reviews |
|:---|---:|---:|
| On Time | 4.29 | 88,658 |
| Late | 2.57 | 7,701 |

**Finding:** On-time deliveries received a significantly higher average review score of 4.29 compared with 2.57 for late deliveries. This suggests a strong relationship between delivery performance and customer satisfaction.

---

## Q26. Who are the top 10 customers with spending above the average?

**Query Result**

| Customer Unique ID | Total Spent |
|:---|---:|
| 0a0a92112bd4c708ca5fde585afaa872 | 13,440.00 |
| da122df9eeddfedc1dc1f5349a1a690c | 7,388.00 |
| 763c8b1c9c68a0229c42c9fc6f662b93 | 7,160.00 |
| dc4802a71eae9be1dd28f5d788ceb526 | 6,735.00 |
| 459bef486812aa25204be022145caa62 | 6,729.00 |
| ff4159b92c40ebe40454e3e6a7c35ed6 | 6,499.00 |
| 4007669dec559734d6f53e029e360987 | 5,934.60 |
| eebb5dda148d3893cdaf5b5ca3040ccb | 4,690.00 |
| 5d0a2980b292d049061542014e8960bf | 4,599.90 |
| 48e1ac109decbb87765a3eade6854098 | 4,590.00 |

**Finding:** The top-spending customer spent 13,440.00, substantially exceeding the average customer spending of 142.44.

---
## 3. Key Business Findings

The analysis of the Olist Brazilian E-Commerce dataset revealed the following insights:

### Sales and Revenue
- Total item-price revenue was 13,591,643.70.
- Health and beauty was the highest-revenue product category, generating 1,258,681.34.
- November 2017 recorded the highest monthly revenue at 1,010,271.37.
- Computers had the highest average product price at 1,098.34.

### Customer Behaviour
- The most frequent customer placed 17 orders.
- The highest-spending customer spent 13,440.00.
- Average customer spending was 142.44.
- The top 10 highest-spending customers were classified as High Value in the segmentation results.

### Geographic Performance
- São Paulo (SP) generated the highest revenue at 5,202,955.05.
- São Paulo also had the largest customer base, with 40,302 customers.
- Paraíba (PB) recorded the highest average order value at 216.67.

### Payment Analysis
- Credit cards were the most frequently recorded payment method.
- Credit cards accounted for 78.34% of the total payment value.
- Credit card payments had the highest average number of installments at 3.51.

### Delivery Performance
- Average delivery time was 12.50 days.
- Office furniture had the longest average delivery time at 20.79 days.
- The late delivery percentage was 8.11%.

### Customer Satisfaction
- Delivered orders had an average review score of 4.16.
- On-time deliveries received an average review score of 4.29, compared with 2.57 for late deliveries.
- The results suggest that delivery performance is associated with customer satisfaction.

---

## 4. Conclusion

This project used PostgreSQL to analyse the Olist Brazilian E-Commerce dataset and extract insights into sales performance, product categories, customer purchasing behaviour, geographic distribution, payment preferences, delivery efficiency, and customer satisfaction.

Through 26 business analysis queries, the project demonstrated the practical application of SQL concepts such as aggregate functions, joins, grouping, sorting, subqueries, Common Table Expressions (CTEs), CASE statements, date operations, and filtering.

The analysis helped identify high-performing product categories, valuable customers, major revenue-generating states, popular payment methods, and delivery-related customer satisfaction patterns.

Overall, this project strengthened practical SQL skills and demonstrated how relational data can be transformed into meaningful business insights to support data-driven decision-making.
