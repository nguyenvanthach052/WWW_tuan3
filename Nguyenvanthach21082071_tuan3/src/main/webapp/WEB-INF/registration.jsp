<%--
  Created by IntelliJ IDEA.
  User: Student
  Date: 9/7/2025
  Time: 10:29 AM
  To change this template use File | Settings | File Templates.
--%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8"/>
    <title>Registration Form</title>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>

    <style>
        /* ===== Light theme tokens ===== */
        :root{
            --bg: #f2fbfe;                /* nền trang rất nhạt */
            --card: #a2dae7;              /* màu form theo yêu cầu */
            --text: #0b1324;              /* chữ đậm cho độ tương phản cao */
            --muted: #4a6b73;             /* chữ phụ */
            --border: #6dbfd1;            /* viền tông đậm hơn từ #a2dae7 */
            --primary: #0f8fa8;           /* màu nút chính (đậm hơn accent để nổi bật) */
            --primary-600: #0d7f95;
            --danger: #d64545;
            --radius: 14px;
            --shadow: 0 10px 28px rgba(16,24,40,.12);
            --focus: 0 0 0 3px color-mix(in srgb, var(--primary) 28%, transparent);
        }

        /* ===== Layout ===== */
        html,body{height:100%}
        body{
            margin:0;
            background:
                    radial-gradient(1200px 800px at 10% -10%, #eaf7fb 0%, transparent 60%),
                    var(--bg);
            color:var(--text);
            font: 500 16px/1.6 ui-sans-serif, system-ui, -apple-system, Segoe UI, Roboto, Arial;
            display:grid; place-items:center; padding:28px;
        }
        .container{width:min(980px, 100%)}

        .form-card{
            background:var(--card);
            color:var(--text);
            border:1px solid var(--border);
            border-radius:var(--radius);
            box-shadow:var(--shadow);
            padding:28px 28px 24px;
        }

        .form-head{display:flex; align-items:center; gap:14px; margin-bottom:18px}
        .logo{
            width:40px; height:40px; border-radius:12px; display:grid; place-items:center;
            background:#fff; border:1px solid var(--border); font-weight:700; color:var(--primary)
        }
        .title{margin:0; font-size:22px; letter-spacing:.2px}
        .subtitle{margin:2px 0 0; color:var(--muted); font-size:14px}

        /* ===== Grid ===== */
        .grid{display:grid; gap:16px}
        @media (min-width: 760px){
            .grid.cols-2{grid-template-columns: repeat(2, minmax(0,1fr))}
            .full-row{grid-column:1/-1}
        }

        /* ===== Field ===== */
        .field{display:flex; flex-direction:column; gap:8px}
        .label{font-size:14px; color:var(--muted)}
        .req{color:var(--danger)}

        /* Inputs trắng để tương phản với nền form màu #a2dae7 */
        .control{
            border:1px solid var(--border);
            background:#fff;
            color:var(--text);
            border-radius:12px;
            padding:12px 14px;
            outline:none;
            transition: border-color .15s, box-shadow .15s, background-color .15s;
        }
        .control::placeholder{color:color-mix(in srgb, var(--muted) 60%, transparent)}
        .control:focus-visible{border-color:var(--primary); box-shadow:var(--focus)}
        .control:invalid[required]{border-color: color-mix(in srgb, var(--danger) 70%, var(--border))}

        /* Select arrow */
        select.control{appearance:none; background-image:
                linear-gradient(45deg, transparent 50%, var(--muted) 50%),
                linear-gradient(135deg, var(--muted) 50%, transparent 50%),
                linear-gradient(to right, transparent, transparent);
            background-position: calc(100% - 20px) 16px, calc(100% - 14px) 16px, 100% 0;
            background-size:6px 6px, 6px 6px, 2.5em 100%;
            background-repeat:no-repeat;
        }

        .inline{display:flex; gap:14px; flex-wrap:wrap}

        /* Chips có nền trắng mờ để nổi trên card xanh */
        .chip{
            display:inline-flex; align-items:center; gap:8px; padding:8px 12px;
            border:1px dashed var(--border); border-radius:999px; cursor:pointer; user-select:none;
            background: rgba(255,255,255,.85);
            transition: background-color .15s, border-color .15s;
        }
        .chip:hover{border-color:var(--primary)}
        .chip input{accent-color: var(--primary); transform:translateY(1px)}

        /* ===== Actions ===== */
        .actions{margin-top:6px; display:flex; gap:12px; align-items:center; justify-content:flex-end}
        .btn{
            border:1px solid var(--border);
            background:rgba(255,255,255,.9);
            color:var(--text);
            border-radius:12px; padding:12px 18px; cursor:pointer; font-weight:600;
        }
        .btn-primary{
            background:var(--primary); border-color:var(--primary-600); color:white;
            box-shadow: 0 6px 20px color-mix(in srgb, var(--primary) 22%, transparent);
        }
        .btn-primary:hover{filter:brightness(1.04)}

        .hint{color:var(--muted); font-size:13px}
        a:focus-visible, .btn:focus-visible, .chip:focus-within{box-shadow:var(--focus); outline:none}
    </style>
</head>
<body>
<div class="container">
    <div class="form-card">

        <div class="form-head">
            <div class="logo">JW</div>
            <div>
                <h1 class="title">Course Registration</h1>
                <p class="subtitle">Nhập thông tin sinh viên. <span class="hint">(<span class="req">*</span> bắt buộc)</span></p>
            </div>
        </div>

        <form action="${pageContext.request.contextPath}/registration-form" method="post" accept-charset="UTF-8" class="grid cols-2">

            <!-- Names -->
            <div class="field">
                <label class="label" for="txtFName">First name <span class="req">*</span></label>
                <input id="txtFName" name="txtFName" class="control" type="text" required placeholder="Nguyen Van"/>
            </div>

            <div class="field">
                <label class="label" for="txtLName">Last name <span class="req">*</span></label>
                <input id="txtLName" name="txtLName" class="control" type="text" required placeholder="An"/>
            </div>

            <!-- Birthday -->
            <div class="field">
                <label class="label">Birthday <span class="req">*</span></label>
                <div class="inline">
                    <select name="day" class="control" required aria-label="Day">
                        <option value="">Day</option>
                        <% for (int d=1; d<=31; d++) { %>
                        <option value="<%=d%>"><%=d%></option>
                        <% } %>
                    </select>
                    <select name="month" class="control" required aria-label="Month">
                        <option value="">Month</option>
                        <% for (int m=1; m<=12; m++) { %>
                        <option value="<%=m%>"><%=m%></option>
                        <% } %>
                    </select>
                    <select name="year" class="control" required aria-label="Year">
                        <option value="">Year</option>
                        <% for (int y=1980; y<=2015; y++) { %>
                        <option value="<%=y%>"><%=y%></option>
                        <% } %>
                    </select>
                </div>
            </div>

            <!-- Email -->
            <div class="field">
                <label class="label" for="txtEmail">Email <span class="req">*</span></label>
                <input id="txtEmail" name="txtEmail" class="control" type="email" required placeholder="you@example.com"/>
            </div>

            <!-- Mobile -->
            <div class="field">
                <label class="label" for="txtMobileNumber">Mobile</label>
                <input id="txtMobileNumber" name="txtMobileNumber" class="control" type="tel" pattern="[0-9+ ]{8,20}" placeholder="+84 912 345 678"/>
                <span class="hint">Chỉ số và dấu “+”, 8–20 ký tự.</span>
            </div>

            <!-- Gender -->
            <div class="field">
                <label class="label">Gender <span class="req">*</span></label>
                <div class="inline">
                    <label class="chip"><input type="radio" name="gender" value="Male" required/> Male</label>
                    <label class="chip"><input type="radio" name="gender" value="Female" required/> Female</label>
                </div>
            </div>

            <!-- Address (full row) -->
            <div class="field full-row">
                <label class="label" for="txtAddress">Address</label>
                <input id="txtAddress" name="txtAddress" class="control" type="text" placeholder="Số nhà, đường, phường/xã"/>
            </div>

            <div class="field">
                <label class="label" for="txtCity">City</label>
                <input id="txtCity" name="txtCity" class="control" type="text" placeholder="TP. Hồ Chí Minh"/>
            </div>

            <div class="field">
                <label class="label" for="txtPinCode">Pin code</label>
                <input id="txtPinCode" name="txtPinCode" class="control" type="text" inputmode="numeric" placeholder="700000"/>
            </div>

            <div class="field">
                <label class="label" for="txtState">State</label>
                <input id="txtState" name="txtState" class="control" type="text" placeholder="HCMC"/>
            </div>

            <div class="field">
                <label class="label" for="txtCountry">Country</label>
                <input id="txtCountry" name="txtCountry" class="control" type="text" placeholder="Vietnam"/>
            </div>

            <!-- Hobbies -->
            <div class="field full-row">
                <label class="label">Hobbies</label>
                <div class="inline">
                    <label class="chip"><input type="checkbox" name="chkHobbies" value="Reading"/> Reading</label>
                    <label class="chip"><input type="checkbox" name="chkHobbies" value="Music"/> Music</label>
                    <label class="chip"><input type="checkbox" name="chkHobbies" value="Sports"/> Sports</label>
                    <label class="chip"><input type="checkbox" name="chkHobbies" value="Coding"/> Coding</label>
                </div>
            </div>

            <!-- Course -->
            <div class="field">
                <label class="label" for="txtCourse">Course <span class="req">*</span></label>
                <select id="txtCourse" name="txtCourse" class="control" required>
                    <option value="">-- Select course --</option>
                    <option value="JavaWeb">Java Web</option>
                    <option value="DataStructure">Data Structure</option>
                    <option value="Database">Database</option>
                </select>
            </div>

            <!-- Actions -->
            <div class="actions full-row">
                <a class="btn" href="${pageContext.request.contextPath}/index.jsp">Cancel</a>
                <button class="btn btn-primary" type="submit">Submit</button>
            </div>
        </form>

    </div>
</div>
</body>
</html>
