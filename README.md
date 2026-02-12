###### **🧾 HR Workforce Analytics \& Employee Distribution Report**

###### Analyzing employee demographics, workforce distribution, and attrition trends to support HR planning and organizational decision-making using MySQL and Power BI.

###### 

###### **📌 Table of Contents**

* ###### Overview
* ###### Business Problem
* ###### Dataset
* ###### Tools \& Technologies
* ###### Data Cleaning \& Preparation
* ###### Exploratory Data Analysis (EDA)
* ###### Research Questions \& Key Findings
* ###### Dashboard
* ###### How to Run This Project
* ###### Final Recommendations
* ###### Author \& Contact



###### **📖 Overview**

###### This project focuses on analyzing HR employee data to uncover workforce distribution patterns, demographic insights, and employee attrition trends. Raw HR data was cleaned and transformed using MySQL, and analytical queries were written to extract insights. An interactive Power BI dashboard was developed to visualize key HR metrics and support data-driven HR decision-making.

###### 

###### **❓ Business Problem**

###### Organizations often struggle to gain insights into employee demographics, hiring trends, and attrition patterns due to inconsistent and unstructured HR data. This project aims to standardize HR data, derive key workforce metrics, and provide visual analytics to help HR teams improve workforce planning and retention strategies.

###### 

###### **📂 Dataset**

###### The dataset contains HR employee records with demographic and employment attributes, including:

* ###### Employee ID
* ###### Birthdate
* ###### Hire Date
* ###### Termination Date
* ###### Gender
* ###### Race/Ethnicity
* ###### Department
* ###### Job Title
* ###### Location and State



**The dataset contained inconsistent date formats, missing values, and required transformation before analysis.**

###### 

###### **🛠️ Tools \& Technologies**

* ###### Database: MySQL
* ###### Visualization: Power BI
* ###### Query Language: SQL
* ###### Data Cleaning \& Transformation: MySQL , SQL Scripts
* ###### Version Control: Git \& GitHub



###### **🧹 Data Cleaning \& Preparation**

###### **🔹 data\_cleaning.sql**

###### This script performs all data preprocessing and transformation tasks, including:

* ###### Renaming corrupted column headers
* ###### Standardizing date formats for birthdate, hire date, and termination date
* ###### Converting date columns to proper DATE datatype
* ###### Creating an Age column using TIMESTAMPDIFF()
* ###### Handling null and invalid termination dates
* ###### Filtering underage and invalid employee records



**This step ensures the dataset is structured and ready for analysis.**

###### 

###### **🔍 Exploratory Data Analysis (EDA)**

###### **🔹 data\_analysis.sql**

###### This script contains all analytical queries used to generate insights, including:

* ###### Gender distribution analysis
* ###### Race/Ethnicity breakdown
* ###### Age group segmentation
* ###### Department-wise employee distribution
* ###### Location-based workforce analysis
* ###### Hiring vs termination trends over time
* ###### Employee tenure and average duration of employment
* ###### Department-wise employee turnover rate



**These queries were used to build KPIs and visuals in Power BI.**

###### 

###### **❓ Research Questions \& Key Findings**

###### **✔ Gender Breakdown**

###### Analyzed gender distribution across the organization.

###### **✔ Race/Ethnicity Distribution**

###### Identified workforce diversity patterns.

###### **✔ Age Distribution**

###### Segmented employees into age groups (18–25, 26–35, 36–45, etc.)

###### **✔ Location \& Remote Workforce**

###### Compared headquarters and remote workforce distribution.

###### **✔ Turnover Rate**

###### Identified departments with the highest attrition rates.

###### **✔ Hiring vs Termination Trends**

###### Observed workforce growth and net employee change trends over time.

###### **✔ Tenure Analysis**

###### Calculated average employee tenure by department.

###### 

###### **📊 Report**

* ###### The Power BI dashboard provides:
* ###### Employee demographic distribution charts
* ###### Hiring and attrition trend analysis
* ###### Department-wise workforce insights
* ###### Geographic employee distribution maps
* ###### Visuals showing employee counts by department, gender, and location



###### **▶️ How to Run This Project**

###### **1️⃣ Clone the Repository**

###### Gautam-Data-Portfolio/HR-Workforce-Analytics-Employee-Distribution-Report-MYSQL-PowerBI



###### **2️⃣ Load Dataset into MySQL**

* ###### Import the HR dataset into MySQL
* ###### Execute data\_cleaning.sql to clean and transform the data



###### **3️⃣ Run Analysis Queries**

* ###### Execute data\_analysis.sql to generate insights and KPIs



###### **4️⃣ Open Power BI Dashboard**

* ###### Open the .pbix file in Power BI Desktop
* ###### Connect Power BI to MySQL database
* ###### Refresh the dataset



###### **✅ Final Recommendations**

* ###### HR teams can use this dashboard to monitor workforce demographics and attrition patterns
* ###### Departments with high turnover should be analyzed for retention strategies
* ###### Workforce planning can be improved using hiring and tenure trends
* ###### Future predictive analytics models can help forecast employee attrition

###### 

###### **👤 Author \& Contact**

###### **Gautam Kumar Paul**

###### **🎓 BCA Graduate | Aspiring Data Analyst**

###### **💼 Skills: SQL, Power BI, Excel, Python**

###### **📧 Email: goutamkumarpaul22@gmail.com**

###### **🔗 LinkedIn: www.linkedin.com/in/gautam-kumar-paul-7a71602a1**

###### **🧑‍💻 GitHub: https://github.com/Gautam-Data-Portfolio**

###### 

