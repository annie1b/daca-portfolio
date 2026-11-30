My role for this week as a Supabase coordinator.

To Create the team's shared Supabase project, create a `team_members` table, and insert all team members' details. 
This is the team's first shared database.

Supabase project URL + which organisation it's under (role B)
https://supabase.com/dashboard/project/gxqjkdmccdykdzbyqsvo

THis is the STEP-BY-STEP GUIDE to create teams shared database and tables:

1. Open supabase.com and sign in (using your GitHub account)
2. Click "New Project"
3. Project name: urbanstyle-[team-name]
   (e.g. urbanstyle-sales-analytics)
4. Database password: generate a strong password and SAVE it
   somewhere safe (a password manager -- do NOT put it on GitHub!)
5. Choose region: eu-central-1 (Frankfurt)
6. Click "Create new project" -> wait about 2 minutes
7. In the left-hand menu, click "SQL Editor"
8. Copy and run the following query to create the table:
   CREATE TABLE team_members (
     id SERIAL PRIMARY KEY,
     name TEXT NOT NULL,
     role_week1 TEXT NOT NULL,
     os TEXT NOT NULL,
     joined_date DATE DEFAULT CURRENT_DATE
   );
9. Add your team members (replace [xxx] with real details):
   INSERT INTO team_members (name, role_week1, os)
   VALUES
     ('[Name 1]', 'A: Data Extraction', '[Win/Mac]'),
     ('[Name 2]', 'B: Data Processing', '[Win/Mac]'),
     ('[Name 3]', 'C: Visualization', '[Win/Mac]'),
     ('[Name 4]', 'D: Business Recommendation', '[Win/Mac]');
10. Check the result:
    SELECT * FROM team_members;
11. Also try:  name, role_week1 FROM team_members ORDER BY name;

12. Take a screenshot of the result
13. Invite team members to the project:
    Settings -> Team -> Invite member (email addresses)

    SELECT name, role_week1 FROM team_members ORDER BY name;

12. Take a screenshot of the result
13. Invite team members to the project:
    Settings -> Team -> Invite member (email addresses)
