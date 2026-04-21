
																				
																		--WHAT ARE RANKING WINDOW FUNCTION


/*
1. INTEGER BASED RANKING
2. PERCENTAGE BASED RANKING


1. INTEGER BASED RANKING FUNCTIONS
	1. ROW_NUMBER()
	2. RANK()
	3. DENSE_RANK()
	4. NTILE()

2. PERCENTAGE BASED RANKING
	1. CUME_DIST()
	2. PERCENT_RANK()

*/
---------------------------------------------------------------------------------------------------------


																				--RANK FUNCTIONS
																			--INTEGER BASED RANKING

																				--1.ROW_NUMBER()

--1. ASSIGN A UNIQUE NUMBER TO EACH ROW
--2. IT DOES NOT HANDLE TIES (TWO ROWS SHARING THE SAME VALUE DOES NOT SHARE THE SAME RANK)

----------------------------------------------------------------------------------------------------------


																					--TASK-1


--RANK THE ORDERS BASED ON THEIR SALES FROM THE HIGHEST TO LOWEST

--use SalesDB

--select
--OrderID,
--OrderDate,
--productID,
--Sales,
--ROW_NUMBER() over(order by Sales desc) SalesRank_rpw
--from Sales.Orders

---------------------------------------------------------------------------------------------------------



																					--2.RANK()


--1. ASSIGN A RANK TO EACH ROW
--2. IT HANDLE TIES (SAME VALUES SHARE SAME RANK NUMBER)
--3. IT LEAVES GAPS IN RANKING

--select
--OrderID,
--OrderDate,
--ProductID,
--Sales,
--rank() over(Order by Sales desc) as SalesRank_Rank
--from Sales.Orders

--------------------------------------------------------------------------------------------------------


																						--DENSE_RANK()


--1. ASSIGN A RANK TO EACH ROW
--2. IT HANDLE TIES (SAME NUMBER SHARES THE SAME VALUE)
--3. IT DOES NOT LEAVES GAPS IN RANKING

--select
--OrderID,
--OrderDate,
--ProductID,
--Sales,
--dense_rank() over(order by Sales desc) rankDense_rank
--from Sales.Orders

----------------------------------------------------------------------------------------------------------


																					
																				--ALL RANKING FUNCTIONS TOGETHER

--select 
--OrderID,
--OrderDate,
--ProductID,
--Sales,
--row_number() over(order by Sales desc) SalesRank_row_number,
--Rank() over(order by Sales desc) SalesRank_Rank,
--Dense_rank() over(order by Sales desc) SalesRank_denseRank
--from Sales.Orders


--===================================================================================================


																						--TASK-2


--FIND THE TOP HIGHEST SALES FOR EACH PRODUCT

--select
--*
--from(
--	select
--	OrderID,
--	ProductID,
--	OrderDate,
--	Sales,
--	Row_number() over(Partition by ProductID order by Sales desc) RankByProduct
--	from Sales.Orders
--)t where RankByProduct = 1

--------------------------------------------------------------------------------------------------------


																					--TASK-3


--1. FIND THE LOWEST 2 CUSTOMERS BASED ON THEIR TOTAL SALES

--NOTE:-
--USE CASE ----> 
--Bottom-n analysis (help analysis underperformance to manage risks and to do optimizations


--select
--*
--from(
--	select
--	OrderID,
--	OrderDate,
--	CustomerID,
--	Sales,
--	Row_number() over(order by Sales) SalesRank
--	from Sales.Orders
--)t where SalesRank in (1,2)



																			--ANOTHER PERCEPTION

use SalesDB


--select
--*,
--row_number() over(order by rankTotalSales) ranking
--from(
--	select
--	OrderID,
--	CustomerID,
--	Sales,
--	sum(Sales) over(Partition by CustomerID) TotalSales,
--	row_number() Over(partition by CustomerID order by Sales) rankTotalSales
--	From Sales.Orders
--)t where rankTotalSales in (1) and OrderID in (1,8)
--order by TotalSales 


																		--SIMPLE WAY TO SOLVE

--select
--CustomerID,
--sum(Sales) over(partition by CustomerID) groupingCustomerIDSales
--from Sales.Orders


--select
--*
--from
--(
--select
--	CustomerID,
--	sum(Sales) TotalSales,
--	row_number() over(order by sum(Sales)) SalesRanking
--	from Sales.Orders
--	group by CustomerID
--)t where SalesRanking in (1,2)
----where SalesRanking <= 2

--------------------------------------------------------------------------------------------------------


																									--1.
																				--ROW_NUMBER() USE CASE
																				  --GENERATE UNIQUE ID


																							 --TASK-4


--ASSIGN UNIQUE ID'S TO THE ROWS OF THE 'ORDERS ARCHIVE' TABLE

--select
--*
--from Sales.OrdersArchive


--select
--row_number() over(Order by OrderID, OrderDate desc) UniqueID,
--*
--from Sales.OrdersArchive


--------------------------------------------------------------------------------------------------------
--NOTE:: 
--1. PAGINATING---> The process of breaking down a large data into smaller, more managable chunks
--------------------------------------------------------------------------------------------------------
--=======================================================================================================


																						
																										--2.
																						--ROW_NUMBER USE CASE
																						--IDENTIFY DUPLICATES

--IDENTIFY AND REMOVE DUPLICATE ROWS TO IMPROVE DATA QUALITY



																									--TASK-5

--IDENTIFY DUPLLICATE ROWS IN THE TABLE 'ORDERS ARCHIVE' AND RETURN CLEAN RESULT WITHOUT ANY DUPLICATES

--select
--OrderID,
--CreationTime
--from Sales.OrdersArchive


--select
--*
--from(
--select 
--row_number() over(Partition by OrderID order by CreationTime) rn,
--*
--from Sales.OrdersArchive
--)t where rn>1

------------------------------------------------------------------------------------------------------------



																						--ROW_NUMBER()
																						 --USE CASES

--1. TOP-N ANALYSIS
--2. BOTTOM-N ANALYSIS
--3. ASSIGN UNIQUE ID'S
--4. QUALITY CHECKS: IDENTIFY DUPLICATES

----------------------------------------------------------------------------------------------------------


																				
																				--RANK WINDOW FUNCTION
																							--NTILE()


--1. DIVIDES THE ROWS INTO A SPECIFIED NUMBER OF APPROXIMATELY EQUAL GROUPS (BUCKETS)
--2. BUCKET SIZE = NUMBER OF ROWS
--								----------------
--								NUMBER OF BUCKETS



--select
--OrderID,
--Sales,
--NTile(1) over(Order by Sales desc) OneBucket,
--NTile(2) over(Order by Sales desc) TwoBucket,
--NTile(3) over(Order by Sales desc) ThreeBucket,
--NTile(4) over(Order by Sales desc) FourBucket
--from Sales.Orders		

-----------------------------------------------------------------------------------------------------


																					--NTILE() USE CASE
																					--DATA SEGMENTATION


--1. AS a DATA ANALYST --> data segmentation
--2. AS a DATA ENGINEER ---> Equilizing load processing


--1.DATA SEGMENTATION ----> DIVIDES THE DATA INTO DISTINCT SUBSETS BASED ON THE CRITERIA


--3. 📏 IMPORTANT RULE
--	👉 KISI BHI DO BUCKETS KA SIZE DIFFERENCE > 1 NAHI HONA CHAHIYE
----------------------------------------------------------------------------------------------------------


																					
																					--TASK-6

--SEGMENT ALL ORDERS INTO 3 CATEGORIES:
--HIGH, MEDIUM, AND LOW SALES


--select
--*,
--Case when Buckets=1 then 'High'
--		 when Buckets=2 then 'Medium'
--		 when Buckets=3 then 'Low'
--end SalesSegmentation
--from(
--select
--OrderID,
--Sales,
--NTile(3) over(order by Sales desc) Buckets 
--from Sales.Orders
--)t

------------------------------------------------------------------------------------------------------



																						--TASK-7


--IN ORDER TO EXPORT THE DATA, DIVIDE THE ORDERS INTO 2 GROUPS

--select
--NTILE(4) over(order by OrderID) Buckets,
--*
--from Sales.Orders

--------------------------------------------------------------------------------------------------------



																			--PERCENTAGE BASED RANKING

/*
1. CUME_DIST()
2. PERCENT_RANk()


1. CUME_DIST() ---> CUMULATIVE DISTRIBUTION CALCULATES THE DISTRIBUTION OF DATA POINTS WITHIN A WINDOW

	1. FORMULA ------->     POSITION NUMBER
														---------------------
														NUMBER OF ROWS

	2. EXCULSIVE -----> THE CURRENT ROW IS EXCULDED



2. PERCENT_RANK() --> CALCULATE RELATIVE POSITION AS A PERCENTAGE AND ASSIGN TO EACH ROW SO THAT THE OUTPUT GOING TO BE CONTINOUS AND NORMALIZED SCALE BETWEEN 0 AND 1

	1.DEFINATION -----> CALCULATES THE RELATIVE POSITION OF EACH ROW

	2.FORMULA -------->    POSTITON NUMBER - 1
										   -----------------------
											   NUMBER OF ROWS - 1

	3.INCLUSIVE ------> THE CURRENT ROW IS INCLUDED
*/

-----------------------------------------------------------------------------------------------------------


--===========================================================================================
																--PERCENTAGE BASED RANKING
																--COMPLETE EXPLAINATION


--Bilkul 👍 — ab main ekdum **simple, short aur clear definitions** deta hoon (ratne layak + samajhne layak)

-----

--# 🎯 Percentage Based Ranking (Easy Definitions)

--## 🥇 `CUME_DIST()`

--👉 **Definition:**

--> Current row tak (including itself) kitne percent data aa chuka hai

--👉 Easy line:
--👉 **“Mere tak kitna data cover ho gaya”**

-----

--## 🥈 `PERCENT_RANK()`

--👉 **Definition:**

--> Current row se pehle kitne percent data hai

--👉 Easy line:
--👉 **“Mere se pehle kitne log hain”**

-----

--# ⚡ Ekdum simple difference

--* **CUME_DIST → mujhe include karta hai**
--* **PERCENT_RANK → mujhe exclude karta hai**

-----

--# 🧠 Super easy example (1 line)

--👉 Agar tum 4th position pe ho:

--* **CUME_DIST** → “4 log aa chuke hain”
--* **PERCENT_RANK** → “3 log mere se pehle hain”

-----

--# 💥 Final yaad rakhne ka shortcut

--👉 **CUME_DIST = till me**
--👉 **PERCENT_RANK = before me**

-----

--Agar ab bhi halka doubt ho, main ek **visual diagram (step flow)** bana ke samjha deta hoon 👍

--============================================================================================


--============================================================================================

																	--TASK 8
							--EXPLAINATION AND EACH STEP DEEPLY SEGMENTED STEPS


--Great 👍 — ab tumne proper query di hai, chalo isko **step-by-step bilkul clear breakdown** mein samajhte hain.

-----

--# 📊 Tumhari Table: `Sales.Products`

--| ProductID | Product | Category    | Price |
--| --------- | ------- | ----------- | ----- |
--| 101       | Bottle  | Accessories | 10    |
--| 102       | Tire    | Accessories | 15    |
--| 103       | Socks   | Clothing    | 20    |
--| 104       | Caps    | Clothing    | 25    |
--| 105       | Gloves  | Clothing    | 30    |

-----

--# 🧠 Step 1: Inner Query samjho

--```sql
--select
--Product,
--Price,
--Cume_dist() over(Order by Price desc) dist_rank
--from Sales.Products
--```

-----

--## 🔹 `Order by Price desc`

--👉 Sabse pehle data **high → low price** mein sort hoga:

--| Product | Price |
--| ------- | ----- |
--| Gloves  | 30    |
--| Caps    | 25    |
--| Socks   | 20    |
--| Tire    | 15    |
--| Bottle  | 10    |

-----

--## 🔹 `CUME_DIST()` apply hua

--👉 Formula:

--> **(current row tak kitni rows aa chuki hain) / total rows**

--👉 Total rows = **5**

-----

--## 🔹 Step-by-step calculation

--| Product | Price | Rows ≤ current | CUME_DIST |
--| ------- | ----- | -------------- | --------- |
--| Gloves  | 30    | 1              | 1/5 = 0.2 |
--| Caps    | 25    | 2              | 2/5 = 0.4 |
--| Socks   | 20    | 3              | 3/5 = 0.6 |
--| Tire    | 15    | 4              | 4/5 = 0.8 |
--| Bottle  | 10    | 5              | 5/5 = 1   |

-----

--👉 Inner query ka result:

--| Product | Price | dist_rank |
--| ------- | ----- | --------- |
--| Gloves  | 30    | 0.2       |
--| Caps    | 25    | 0.4       |
--| Socks   | 20    | 0.6       |
--| Tire    | 15    | 0.8       |
--| Bottle  | 10    | 1         |

-----

--# 🧠 Step 2: Outer Query

--```sql
--select
--*,
--concat(dist_rank*100, '%') distRankPercentage
--from ( ... ) t
--where dist_rank <= 0.4
--```

-----

--## 🔹 `where dist_rank <= 0.4`

--👉 Sirf wo rows lenge jinka CUME_DIST **0.4 ya usse kam hai**

--👉 Filter ke baad:

--| Product | Price | dist_rank |
--| ------- | ----- | --------- |
--| Gloves  | 30    | 0.2       |
--| Caps    | 25    | 0.4       |

-----

--## 🔹 `concat(dist_rank*100, '%')`

--👉 Decimal ko percentage bana diya

--* 0.2 → 20%
--* 0.4 → 40%

-----

--## 🔹 Final Output

--| Product | Price | dist_rank | distRankPercentage |
--| ------- | ----- | --------- | ------------------ |
--| Gloves  | 30    | 0.2       | 20%                |
--| Caps    | 25    | 0.4       | 40%                |

-----

--# 🎯 Final samajh (sabse important)

--👉 Ye query kya kar rahi hai?

--> **Top 40% expensive products nikaal rahi hai**

-----

--# 🧠 Easy interpretation

--* `CUME_DIST()` → rank ko percentage me convert kar diya
--* `<= 0.4` → top 40% select kiya
--* `concat` → readable format bana diya

-----

--# 💥 Ek line takeaway

--👉 **Query = Top 40% highest priced products**

-----

--Agar chaho to main isi example pe:
--👉 `PERCENT_RANK()` laga ke difference bhi dikha deta hoon 👍

--============================================================================================

																						--TASK - 8


--FIND THE PRODUCTS THAT FALL WITHIN THE HIGHEST 40% OF PRICES

--select *
--from Sales.Products


--select
--*,
--concat(dist_rank*100, '%') distRankPercentage
--from(
--	select
--	Product,
--	Price,
--	Cume_dist() over(Order by Price desc) dist_rank
--	from Sales.Products
--)t where dist_rank <= 0.4

---------------------------------------------------------------------------------------------------------


																					
																					--RANK WINDOW FUNCTION
																								--SUMMARY


/*
1. ASSIGN A RANK FOR EACH ROW WITHIN A WINDOW

2. TYPES
	1. INTEGER BASED RANKING---------
																  |---ROW_NUMBER()
																	|---RANK()
																	|---DENSE_RANK()
																	|---NTILE(N)


	2. PERCENTAGE BASED RANKING--------
																		|---CUME_DIST()
																		|---PERCENT_RANK()


3. RULES:
	1. EXPRESSION ---> EMPTY
	2. ORDER BY -----> REQUIRED
	3. FRAME --------> NOT ALLOWED


4. USE CASES
	1. TOP-N ANALYSIS
	2. BOTTOM-N ANALYSIS
	3. IDENTIFY AND REMOVE DUPLICATES
	4. ASSIGN UNIQUE ID AND PAGINATION
	5. DATA SEGMENTATIOON
	6. DATA DISTRIBUTION ANALYSIS
	7. EQUALIZING LOAD PROCESSING

*/


--==================================================================================================
/*

1. Clip: Boyfriend Is Seriously Injured | Oh My Drama Lover EP15 | 超时空恋人 | iQIYI
2. EP28 Clip 雷宇峥醉酒，深夜出现幻觉把晓苏认作母亲【海上繁花 Tears in Heaven】
3. The Oath of Love | Clip EP25 | Gu Wei pretended to be ill! | WeTV | ENG SUB
4. Lou Yuan fell unconscious | EP2 | Hello, I'm At Your Service 金牌客服董董恩 | iQIYI Malaysia
5. EP21 Clip Xingyan seriously injured in car accident | Go Back Lover
6. Jingmo Gets Injured During Shoot | Double Love EP04 | 墨白 | iQIYI
7. 若白师兄生病 百草贴身照顾感情飞速进展【旋风少女】| 杨洋 白敬亭 谭松韵
8. Sick Gao Shan Fall Over Lin Wo - You Complete Me ENG SUB 小风暴之时间的玫瑰
9. 🚶♀️The CEO took off his coat to shield Cinderella from the rain, but he fainted in her arms
10. Kim Jung Hyun and Seo Hyun Have an Argument.. But He Falls Down!! [Time Ep 1]
11. When Your Newlywed Wife Is Too Cute to Resist | Marriage First | COMPILATION [ENG SUB]
12. Kim Jung Hyun "Once you die, the suffering ends" [Time Ep 10]
13. CEO suddenly fainted, Cinderella finally know the truth, kiss and take care of him allnight!
14. 【狙击蝴蝶】😍心機弟弟故意賣慘，心軟姊姊答應陪她過夜，不料被偷親！
15. She took his life back from Death🔥 | My Lethal Man | Idol Box
16. My first love collapses after knowing his dad forced me to leave him | Because of Love | YOUKU
17. The girl helped the CEO change clothes. The CEO was shy.
18. The CEO suffered a stomach hemorrhage,Cinderella realize how important he was!
19. The Masked Lover (我的愛情不平凡) EP8 - Won't Let Anyone Hurt You 美女救英雄 (興瑄CP)｜Vidol.tv
20. Cinderella agrees to marry the CEO in order to get him to donate a kidney to her brother!
21. Brother discovers sister married CEO for his kidney transplant! Refuses surgery on the spot
22. Bai Jingting was assassinated, Zhang Ruonan was so anxious that she burst into tears!#cdrama
23. Part 19 | Cinderella was thrown into the sea, and prince was so distraught that he vomited blood🥹
24. Lin Yi was stabbed by a scheming girl while trying to protect Cinderella.
25. Possession explodes! Young Marshal traps her close, forcing her to swear she’ll never leave!
26. Cinderella vanishes for an abortion. CEO goes insane—one hug fixes everything 😳
27. [ENG SUB] Lose My Heart To You | EP04 | 心不由己 | NewTV | Joe Xu, Ting Anne, Zhang Xiang, Liu Guanlin
28. Episode 01: Two Spies and a Cute Daughter Create an Unexpected Home!🏠[Disguised Family]
29. EP01 | A Wild & Fiery romance between a bodyguard and an auctioneer | [又野又烈 Wild & Fiery]
30. MULTI-SUB】Marry Him in Her Place 01 | The Face-Swapped Bride Uses Gang Boss's Heart To Seek Revenge
31. Qi fell into the sea, the boss desperately rescued her | EP17 | To Ship Someone | iQIYI Philippines
32. 【HIGHLIGHT】I fell for him the second he clumsily swept me up~🥺💓| Summit of Our Youth | YOUKU
34. Cinderella fainted from shock, and the boss was worried,he carried her into the office to rest.
35. Clip | The young man carried her in his arms when she fainted | [Who Stole My Kiss]
36. The Best Boyfriend Manual | Art In Love EP 20 Clip
37. He's so nice and gentle when I'm sick│Trailer EP03│The Centimeter of Love│Fresh Drama
38. 【FULL】 First Love EP01: Lu Wanwan Says She Will Pursue Ren Chu After Drinking wine | 初次爱你 | iQIYI
39. ENG SUB【Fake Marriage,True Love】01 | Set Up by Ex and Bestie,She Marries Cold CEO in Contract
40. Boy and girl got back together and excitedly announced to everyone: This is my girlfriend!
41. Cinderella ignored him but intimate with others. he is jealous and angrily took her away.
42. He is secretly happy when he eavesdrop she defended him and admitted that she liked him.
43. he is jealous when he saw she flirt with others, he finally realized his feelings for her When I Fly Towards You
44. 【CUT18】🍿Cinderella made a bet and deliberately ran into school hunk's arms☺️
45. 【CUT19】🍿He was jealous, then Cinderella immediately confessed her love☺️
46. Cinderella's "husband" made the male god feel beastly, undressed and kissed seven times a night
47. END!Cinderella is pregnant, he excitedly hugged her tightly to celebrate become a father
48. 🔥"I'm pregnant, don't let me go" the girl confessed, unwilling to break up |谢谢你温暖我#林一#李兰迪
49. How dare you bullied my girlfriend? Boss is angry!💖 #nicetomeetyou  #文詠珊 #張銘恩 #cdrama
50. Cinderella catches boyfriend being intimate with campus belle, leaves heartbroken!
51. Disappointed, she broke up with him and demanded the return of their love token mementos. 剧名(Drama Name)：《追球 Chasing Love》
52. Wife catches cheating husband with mistress, throws ring, leaves—he kneels in regret!
53. Divorce for 7 years! husband followed his wife and finally found he became a father. Time never defeat beauty! 
54. 🎠"I have a son!" The husband left his mistress and returned to the family |#钟楚曦#刘学义
55. Husband chooses mistress, Sad wife gets in CEO's car, husband repents the next day!
56. Cinderella knew her boyfriend was cheating, refused boyfriend's marriage proposal, and was with BOSS
57. 💐Green tea girl confessed to her husband, but was scolded and cried by her wife!
58. CEO imprisoned Cinderella because she pretended to be his first love😳 #Derailment #脱轨 #林一 #刘浩存
59. The mistress tried to act like the wife, but the CEO roared: I love only my wife—get out!
60. Cinderella left without saying goodbye, and the CEO was worried crazy!
61. 🍂Husband learned that his wife was pregnant and abandoned mistress | 最遥远的距离#钟楚曦#张云龙
62. Wife was heartbroken and decided to leave, cheating husband was completely panicked. drama name: The Furthest Distance
63. CEO lost his wife finally regretted, exposed the mistress's planand and fired her!.  Hello Mr. Gu
64. https://www.youtube.com/watch?v=VGwW95iJhUU&pp=0gcJCdkKAYcqIYzv
65. The CEO scolded Cinderella away, Cinderella made a move that made him regret it
66. His wife gave birth to a son after the divorce, and the cheating husband regretted it. （Drama Name）:【Long Distance Relationship 
67. Raid to steal a kiss! The demon master sent a token of love and stole a kiss from the maid. Master Devil Do Not Kiss Me】
68. The husband took his mistress on a date, but unexpectedly met his wife, and regretted it!. Be My Princess
69. 
Cheating Husband Dates His Mistress, Wife Witnesses It and Walks Away Seeking Divorce. 【In Love with Your Dimples】
70. The mistress slapped wife arrogantly, and the wife's sister immediately taught her a lesson!
71. He cheated! Cinderella silently leaves the country. The husband breaks down begging her! 🔥. drama name： 時間都知道 | See You Again
72. Wife fainted and woke up refusing to see cheating husband, he broke down and regretted
73. The CEO brought a marriage prospect home for dinner, and Cinderella got jealous.
74. Cinderella caught her boyfriend being affectionate with another woman on the street
75. Cinderella discovers that the EO still keeps his ex-girlfriend's ring,she broke up with him! 🌸剧名(Drama Name)：《请和这样的我恋爱吧 Men in Love
76. Learning that his crush had returned to the country, CEO immediately stopped the marriage proposal
77. 【MOVIE】Cinderella’s amazing talent defeated all the boys and won the basketball championship!   #HereWeMeetAgain
78. My Handsome BF suddenly appeared at the banquet,and saved me from being bullied by womens |drama
79. Cinderella Meets Ex After 5 Years, This Time She Won’t Let Go!. The Heart of Genius episode
80. https://www.youtube.com/watch?v=w60oHXrL1Js
81. She wore a short skirt to attract the attention of the CEO, who only likes girls with straight bangs. First Love
82. CEO unexpectedly learned she had always loved him, he no longer hide his love to kiss her. Drama Name）：当我飞奔向你 When I Fly Towards You
83. Romantic rendezvous with my crush got stolen by another girl | Chinese Drama | A Love So Beautiful. 
84. Cinderella fell into the arms of the male god, and the scheming girl died of anger.（Drama Name）：【当我飞奔向你 When I Fly Towards You】
85. Due to insecurity, the girl turned him into an ex, but in a minute he became her husband again. Drama Name: The Sweetest Secret
86. Seeing CEO is with mistress, Cinderella ignores him anymore, he is panicking!. 【Rising In The Wind】
87. 【MULTI-SUB】Sugar and Lies 01 | Rekindled Flames with My Ex and His Alter Ego | KeChun
88. 【完整版 ENG SUB】爱你情出于蓝Ⅱ 01 We're meant to beⅡ 01丨双生姐妹深陷爱恨纠葛
89. She shows up in a tank top, captain freaks out and can't sleep all night | A date with the future
90. 【Multi-sub】Since I Met U EP01 | Zhou Junwei, Jin Zixuan | Fresh Drama
91. [Always Have Always Will] EP01 | Highschool Enemies to Lovers | Li Geyang/Chen Fangtong | YOUKU
92. 100 Supermodels Chase CEO, But He Falls for the Clumsy Bridesmaid at Friend's Wedding!
93. Cinderella is not well, he has been tenderly by her side. Lighter&Princess
94. EP10 Midsummer is Full of Hearts 仲夏满天心 | Luo Tianran Paralysed Ater Seeing Zeyi Hugging Tiffany!
95. 小娇妻躲避霸总狂接工作昏倒，霸道总裁探班发现小娇妻失踪，找遍商场及时救妻。
96. Cinderella fainted, and the overbearing CEO went crazy and took her to the hospital
97. Cinderella was stabbed to protect CEO, she dies in CEO's arms,he completely collapses! ⭐ 剧名(Drama Name)：《蓬莱间 Fairyland Lovers
98. Cinderella fainted from shock, the boss was worried and held her and gave her artificial respiration. Love Dream Eater】
99. The boss took the fainted Cinderella away and warned the scheming girl not to bully her again. Master Devil Do Not Kiss Me
100. Ban Hua Fell Ill and Fainted In Rong Xia's Arms - A Girl Like Me 我就是这般女子 ENGSUB
101. Scheming female force kiss superstar, Cinderella was angry to fall coma
102. Chef Son-in-law】 ENG陶茹雪生病乔智悉心照顾，爱情事业两不误！【大厨小婿 Chef Son-in-law】 | 昌隆 / 陈姝君 / 朱容君 / 李泓楷 | 都市 爱情 | 优酷 YOUKU
103. The evil master finally realized his love for Cinderella and vowed never to let her be hurt again.
104.  Did Xiguang fall from a high building?Lin Yusen instinctively shields her and pulls her into his arm
105. Female CEO watches bodyguard husband catch thief, admiration flashes in her eyes
106. Episode 01: Step-Siblings in a Fateful Game of Love and Obsession...💕[Forbidden Love]
107. Female billionaire CEO's secret spouse is company security guard
108. [Affinity] EP01 | Jin Fang / Yuxin Cui【Sentinel Guide affinity】 | YOUKU
109. 美女博士生病住院，竟然害怕打針，帥哥貼心照顧！
110. Trailer】Too Young to Love EP21💗After the Breakup, They Met Again Abroad—Hearts Racing Again
111. Cinderella fell ill and fainted for him, the boss finally realized how important she was! 【Drama Name】：《好想和你在一起 Be with You
112. 💚CEO was kidnapped and the girl was so frightened that she bled profusely | 你和我的倾城时光#赵丽颖 #YouAreMyDestiny​ 
113. 💗He was beaten and suffered intracranial hemorrhage. Cinderella held him in distress and cried 😳. #EmbraceintheDarkNight
114. ENGSUB 惊天反转！幕后阴谋浮出水面，费可在劫难逃！|【新生 Regeneration】| 井柏然/周依然/王砚辉/黄觉 | 爱情 悬疑 | 优酷 YOUKU
115. Cinderella meets ex-boyfriend in elevator on first day after breakup!
116. his heart disease got worse he felt excruciating pain many times. sick male lead cdrama hurt scene. Drama Name : The Whirlwind Girl Season 1 
117. After divorce, she saw his accident news and realized she can’t live without him.  #张凌赫 #孟子义 #章若楠
118. CEO vanished with massive blood loss, no one found him—until her one move revealed all!. Never Say Goodbye
119. 心疼到窒息！霸總病重失控掙扎，被強行摁牀打針，女友一旁看着崩潰痛哭😭#佳期如夢 #陳喬恩 #邱澤. 💞劇名 | Drama name : 佳期如夢 | Girl in Blue
120. When the boss gets hurt, Cinderella realizes how important he is and is afraid of losing him.
121. 🌸剧名(Drama Name)：《心跳》
122. CEO bullies Cinderella to flirt,she pranks him by putting laxatives into his drink secretly ✨【你是我的永恒星辰 My Eternal Star】
123. Mafia boss x Doctor | 绝境逃亡！美女医生亲手为他取子弹疗伤 | EP07-08【恋爱潜伏 Love Lurking】主演：阳兵卓/赵夕汐
124. Gangsters invaded Cinderella's house, and the CEO was seriously injured while protecting Cinderella. （Drama Name)：你和我的倾城时光 The beautiful time between you and me
125. She blamed him in the rain and wanted to escape from him, but he followed closely.
126. Boss sick, sleeps at her house for one night😘.  #confessyourlove 
127. [EP8] Lin Yi was sick and called out Chen Yuqi's name, Chen Yuqi cooked porridge and fed Lin Yi
128. In order to keep Jianqing by his side, Boss Gu pretended to be sick|Hello Mr. Gu原来你是这样的顾先生. #TheFoxsSummer
129. 💄The president fell ill, and his wife stayed by the bed day and night!.   #HousewifesCounterattack
130. The CEO was seriously ill in the hospital , his wife cried bitterly and regretted rejecting him. 该视频剧名（Drama Name）：你给我的喜欢 The Love You Gave Me
131. Male protagonist was in a car accident and fell into coma, the girl crying with heartache!. ✨ ✨ ✨ 剧名（Drama Name）：二进制恋爱 Binary Love
132. Sick Gao Shan Fall Over Lin Wo - You Complete Me ENG SUB 小风暴之时间的玫瑰.  #TheFoxsSummer
133. 🚶‍♀️The CEO took off his coat to shield Cinderella from the rain, but he fainted in her arms.  #YouAreMyDestiny​
134. CEO suddenly fainted, Cinderella finally know the truth, kiss and take care of him allnight!. ⭐ 剧名(Drama Name)：《恋爱湖畔日记 A Love Journal
135. 【狙击蝴蝶】😍心機弟弟故意賣慘，心軟姊姊答應陪她過夜，不料被偷親！🦋#狙击蝴蝶 #周柯宇 #陈妍希 #最新電影#愛情電影. ⭐ 剧名【Drama Name】：【狙击蝴蝶 Sniper Butterfly】
136.Vic Chou got caught in the rain, the girl took care of him all night | Wish to see you again
137. She took his life back from Death🔥 | My Lethal Man | Idol Box
138. My first love collapses after knowing his dad forced me to leave him | Because of Love | YOUKU.  #BecauseOfLove 
139. Taking care of | On The Wings Of Love
140. Kim Myung Soo "How could I live a happy life?" [Angel’s Last Mission: Love Ep 29]
141. 🎂舍我其谁丨围棋男神车祸PSTD，回忆起来就吐了！记者萌妹悉心陪伴在身旁丨舍我其谁 GO Into Your Heart丨李兰迪 牛骏峰
142. Highlight | She comforted him in her arms! | I Don't Want To Fall in Love with Human | 我才不要和人类恋爱呢. #IDontWantToFallinLovewithHuman
143. CEO almost died to save Cinderella,She cried bitterly,finally realized how much he loved her...  #Derailment 
*/
--==================================================================================================







