$files = @(
  ".\index.html",
  ".\_next\static\chunks\181-25e96164227bdc7f.js",
  ".\_next\static\chunks\app\layout-461c346edec8cc20.js",
  ".\_next\static\chunks\app\page-3028af9e69298fba.js"
)

$replacements = [ordered]@{
  'A Arup Kumar Patra | Full Stack Developer &amp; AI Automation Expert' = 'A Arup Kumar Patra | Data Scientist &amp; AI/ML Enthusiast'
  'A Arup Kumar Patra | Full Stack Developer \u0026 AI Automation Expert' = 'A Arup Kumar Patra | Data Scientist \u0026 AI/ML Enthusiast'
  'Explore the portfolio of A Arup Kumar Patra, a Professional Full Stack Developer specializing in Next.js, AI Automation, and modern web solutions. Built for performance and user experience.' = 'Explore the portfolio of A Arup Kumar Patra, a Data Scientist focused on analytics, machine learning, and data-driven problem solving.'
  'A Arup Kumar Patra,Full Stack Developer,Next.js Portfolio,AI Automation,Software Engineer,React Developer' = 'A Arup Kumar Patra,Data Scientist,Machine Learning,Python,Analytics,Data Visualization'
  'Full Stack Developer &amp; AI Automation Expert &#8226; Building the future of the web.' = 'Data Scientist &#8226; Turning raw data into meaningful insights.'
  'Full Stack Developer \u0026 AI Automation Expert &#8226; Building the future of the web.' = 'Data Scientist \u0026 AI/ML Enthusiast'
  'A Arup Kumar Patra | Full Stack Developer' = 'A Arup Kumar Patra | Data Scientist'
  'Building modern web applications and AI automations.' = 'Turning raw data into insights, models, and data-driven decisions.'
  'Professional Full Stack Developer dedicated to crafting immersive, high-performance digital experiences with cutting-edge technology.' = 'Professional Data Scientist focused on transforming raw data into clear insights, predictive models, and measurable impact.'
  'designationAlternateWords:["Developer.","Engineer.","Architect.","Innovator.","Designer."]' = 'designationAlternateWords:["Analyst.","Researcher.","Modeler.","Strategist.","Scientist."]'
  'Full-Stack Web' = 'Data Scientist'
  'Frontend Developer Intern' = 'Data Analyst Intern'
  'Frontend Developer (Remote)' = 'Junior Data Analyst (Remote)'
  'Self-Employed / Full Stack Learner' = 'Self-Employed / Data Science Learner'
  'Full Stack Learner' = 'Data Science Learner'
  'Built and maintained Node.js backend APIs for AI-driven calling, booking, and conversation workflows.' = 'Collected, cleaned, and analyzed structured and unstructured data to uncover actionable business insights.'
  'Designed and optimized MongoDB schemas for conversations, users, appointments, and analytics data.' = 'Built predictive models and machine learning workflows for forecasting, classification, and trend analysis.'
  'Developed Next.js frontend dashboards with responsive UI for managing AI agents and integrations.' = 'Performed exploratory data analysis, feature engineering, and hypothesis testing to improve model performance.'
  'Created automation workflows in n8n to streamline AI agent operations and data pipelines.' = 'Designed dashboards and visual reports to communicate KPIs, patterns, and model outcomes clearly.'
  'Collaborated with product and AI teams to ship scalable features used by business clients.' = 'Collaborated with product and business teams to translate raw data into data-driven strategies and decisions.'
  'Improved performance, data handling, and API reliability across the full stack.' = 'Improved data quality, reporting accuracy, and analytics reliability across end-to-end workflows.'
  'Developing and maintaining feature-rich web applications using Next.js and TypeScript.' = 'Cleaned and transformed datasets using Python and SQL to support reporting and analysis tasks.'
  'Collaborating with senior developers to implement high-performance UI components using Tailwind CSS and Radix UI.' = 'Built visual dashboards and summary reports to present business metrics in a clear, actionable format.'
  'Integrating AI-powered features and automation workflows to enhance user productivity.' = 'Assisted in exploratory data analysis to identify trends, anomalies, and performance opportunities.'
  'Optimizing application performance and ensuring cross-browser compatibility.' = 'Worked with teams to validate data, automate recurring reports, and improve data consistency.'
  'Worked on IoT-based platform interfaces for micro-mobility solutions.' = 'Analyzed operational and product data to identify patterns that supported decision-making.'
  'Translated complex Figma designs into responsive, interactive React components.' = 'Prepared datasets, created visual reports, and tracked key metrics for ongoing business performance.'
  'Utilized modern state management and data fetching patterns with React Query.' = 'Applied statistical thinking to evaluate trends, user behavior, and growth opportunities.'
  'Contributed to the development of the JUHUU Marketplace and promotional sites.' = 'Supported remote collaboration by documenting findings and communicating insights clearly.'
  'Dedicated 1000+ hours to mastering full-stack development with a focus on the T3 stack (TypeScript, Tailwind, tRPC).' = 'Dedicated 1000+ hours to learning data science, machine learning, statistics, and data visualization.'
  'Built multiple production-ready SaaS clones and original applications.' = 'Built hands-on projects using Python, Pandas, NumPy, scikit-learn, and real-world datasets.'
  'Consistently learning new technologies like Framer Motion, GSAP, and advanced AI SDKs.' = 'Practiced model building, feature engineering, and storytelling through dashboards and notebooks.'
  'Active contributor to open-source and local developer communities.' = 'Continuously exploring AI, deep learning, and modern analytics tools through self-driven projects.'
  'Full Stack Developer' = 'Data Scientist'
}

foreach ($file in $files) {
  $path = Resolve-Path $file
  $content = [IO.File]::ReadAllText($path)
  foreach ($entry in $replacements.GetEnumerator()) {
    $content = $content.Replace($entry.Key, $entry.Value)
  }
  [IO.File]::WriteAllText($path, $content, [Text.UTF8Encoding]::new($false))
}
