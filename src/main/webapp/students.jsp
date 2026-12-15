<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Student directory | Academy</title>
<link rel="stylesheet" href="academy.css">
</head>
<body>
<header><nav>
<a class="brand" href="students"><svg viewBox="0 0 24 24" fill="none" stroke="white" stroke-width="1.7" stroke-linejoin="round" aria-hidden="true"><path d="M1 9L12 3L23 9L12 15Z M5 11V17Q12 23 19 17V11 M23 9V17"/></svg>Academy</a>
<a href="students" aria-current="page">Directory</a>
<a href="register.jsp">Register</a>
</nav></header>
<main>
<section class="hero">
<svg viewBox="0 0 480 200" preserveAspectRatio="xMaxYMax meet" aria-hidden="true">
<circle cx="313" cy="112" r="85" fill="#ffce85"/>
<path fill="#205668" d="M0 200Q91 64 219 135T480 96V200"/>
<path fill="#34877e" d="M0 200Q87 105 210 167T480 110V200"/>
<path stroke="#a3d9cf" stroke-width="2" fill="none" d="M95 49q7 -3 12 4q4 -7 11 -7m5 17q6 -3 10 3q4 -7 10 -7m247 -28q7 -4 11 2q4 -7 11 -7"/>
<path fill="#ebbb86" d="M138 131H392V187H138Z"/>
<path fill="#142f42" d="M127 133L143 113H381L399 133Z"/>
<path stroke="#254d60" stroke-width="12" stroke-dasharray="10 9" d="M146 148H390M146 170H390"/>
<path fill="#fff0cc" d="M205 101H325V188H205Z"/>
<path fill="#e3a36e" d="M199 105L265 65L331 105V111H199Z"/>
<path fill="none" stroke="#fff0cc" stroke-width="6" d="M195 105L265 63L335 105"/>
<path stroke="#fff0cc" stroke-width="2" d="M265 64V25"/>
<path fill="#ff805f" d="M266 25H297L288 33L297 41H266Z"/>
<circle cx="265" cy="88" r="11" fill="#fff0cc"/><path d="M265 80V88L270 90" fill="none" stroke="#10364a" stroke-width="2"/>
<path fill="#234959" d="M216 119H314V181H216Z"/>
<path stroke="#fff0cc" stroke-width="10" stroke-dasharray="10 17" d="M219 150H252M279 150H311" transform="translate(0 0)" opacity="0"/>
<path stroke="#fff0cc" stroke-width="10" d="M221 118V181M244 118V181M286 118V181M309 118V181"/>
<path fill="#10364a" d="M253 182V151A12 12 0 0 1 277 151V182Z"/>
<path fill="#edc799" d="M199 181H331V187H199ZM192 188H338V195H192Z"/>
<g fill="#6cc7a6"><ellipse cx="126" cy="137" rx="20" ry="48"/><ellipse cx="416" cy="124" rx="19" ry="62"/></g>
<path stroke="#164557" stroke-width="4" d="M126 130V194M416 111V194"/>
<path fill="#0b615e" d="M0 200Q45 147 82 175Q121 110 154 172Q189 148 211 200H328Q354 144 390 170Q432 117 480 149V200Z"/>
</svg>
<div class="copy"><small>Student services</small><h1>Student directory</h1><p>Find a student by name or browse a course roster.</p></div>
</section>
<section class="panel" aria-label="Student records">
<div class="tools">
<form class="search" action="students" method="get" role="search">
<input type="search" name="keyword" aria-label="Name or course" placeholder="Search by name or course" value="<c:out value='${keyword}'/>">
<button class="btn dark" type="submit">Search</button>
<a href="students">Reset</a>
</form>
<a class="btn" href="register.jsp">＋ Register student</a>
</div>
<table aria-label="Students">
<thead><tr><th>ID</th><th>Student</th><th>Email</th><th>Age</th><th>Course</th></tr></thead>
<tbody>
<c:forEach var="s" items="${students}">
<tr>
<td>#<c:out value="${s.studentId}"/></td>
<td><div class="person"><span class="avatar" aria-hidden="true"><c:out value="${empty s.fullName ? '?' : fn:toUpperCase(fn:substring(s.fullName,0,1))}"/></span><c:out value="${s.fullName}"/></div></td>
<td><c:out value="${s.email}"/></td>
<td><c:out value="${s.age}"/></td>
<td><span class="badge"><c:out value="${s.course}"/></span></td>
</tr>
</c:forEach>
<c:if test="${empty students}">
<tr><td class="empty" colspan="5">No students found. <a href="students">Show all students</a></td></tr>
</c:if>
</tbody></table>
<p class="count">Students shown &middot; <c:out value="${fn:length(students)}"/></p>
</section>
</main></body></html>