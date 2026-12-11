<!DOCTYPE html> 
<html> <head> 
<meta charset="UTF-8">
 <title>Insert Employee</title> 
 <style> * 
 { margin: 0;
  padding: 0; 
  box-sizing: border-box; 
  font-family: Arial, sans-serif; } 
  body { background: #f4f6f9; } /* Navbar */ 
  .navbar { height: 65px; 
  background: #1e3a8a; 
  color: white; 
  display: flex; 
  align-items: center; 
  justify-content: space-between; 
  padding: 0 35px; } 
  .navbar h2 { font-size: 22px; } 
  .home-btn { background: white; 
  color: #1e3a8a; 
  padding: 9px 18px; 
  border-radius: 6px; 
  text-decoration: none; 
  font-weight: bold; } 
  .home-btn:hover
   { background: #e8ecf7; } /* Main Container */
    .container { width: 90%; max-width: 1000px; 
    margin: 40px auto; } /* Card */ 
    .card { background: white; 
    padding: 30px; border-radius: 12px;
     box-shadow: 0 4px 15px rgba(0,0,0,0.1);
      margin-bottom: 30px; } 
      .card h1, .card h2 { color: #1e3a8a; margin-bottom: 10px; }
       .card p { color: #777; margin-bottom: 25px; } /* Form */ 
       .form-group { margin-bottom: 18px; } 
       .form-group label { display: block; margin-bottom: 7px; font-weight: bold; } .form-group input { width: 100%; padding: 12px; border: 1px solid #ccc; border-radius: 6px; font-size: 15px; } .form-group input:focus { outline: none; border-color: #1e3a8a; } /* Button */ .btn { width: 100%; padding: 13px; border: none; border-radius: 6px; background: #1e3a8a; color: white; font-size: 16px; cursor: pointer; } .btn:hover { background: #162d6b; } /* Table */ .table-container { overflow-x: auto; } table { width: 100%; border-collapse: collapse; } th { background: #1e3a8a; color: white; padding: 13px; text-align: left; } td { padding: 12px; border-bottom: 1px solid #ddd; } tr:hover { background: #f5f7fb; } /* Footer */ .footer { text-align: center; padding: 20px; color: #777; } </style> </head> <body> <!-- Navbar --> <div class="navbar"> <h2>Employee Management System</h2> <a href="home.jsp" class="home-btn"> Home </a> </div> <div class="container"> <!-- Insert Employee --> <div class="card"> <h1>Insert Employee</h1> <p>Enter employee details below</p> <form action="InsertEmployeeServlet" method="post"> <div class="form-group"> <label>Employee Number</label> <input type="number" name="empno" placeholder="Enter employee number" required > </div> <div class="form-group"> <label>Employee Name</label> <input type="text" name="ename" placeholder="Enter employee name" required > </div> <div class="form-group"> <label>Job</label> <input type="text" name="job" placeholder="Enter job" required > </div> <div class="form-group"> <label>Salary</label> <input type="number" name="sal" step="0.01" placeholder="Enter salary" required > </div> <button type="submit" class="btn"> Insert Employee </button> </form> </div> <!-- Existing Employees --> <div class="card"> <h2>Existing Employees</h2> <div class="table-container"> <table> <tr> <th>Employee No.</th> <th>Employee Name</th> <th>Job</th> <th>Salary</th> </tr> <tr> <td>Data loaded from database</td> <td>Data loaded from database</td> <td>Data loaded from database</td> <td>Data loaded from database</td> </tr> </table> </div> </div> </div> <div class="footer"> <p>© 2026 Employee Management System</p>
  </div> 
  </body>
   </html>

