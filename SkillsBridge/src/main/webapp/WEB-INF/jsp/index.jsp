<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Skill Bridge - Bridge the Gap Between Learning & Industry</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <!-- Navigation Header -->
    <nav class="navbar">
        <div class="logo">
             <h1>🌐 Skill Bridge</h1>
        </div>
        <ul class="nav-links">
            <li><a href="#home">Home</a></li>
            <li><a href="#about">About</a></li>
            <li><a href="#programs">Programs</a></li>
            <li><a href="#companies">Companies</a></li>
        </ul>
    </nav>
    <!-- Hero Section -->
    <section class="hero" id="home">
        <div class="hero-content">
            <h1>Bridge the Gap Between Skills & Practical Experience</h1>
            <p>Connect with top companies, gain real-world industry experience through internships and training programs, and earn verified certifications.</p>
            <div class="cta-buttons">
				<a href="${pageContext.request.contextPath}/login">Login</a>
				    &nbsp;&nbsp;&nbsp;
				    <a href="${pageContext.request.contextPath}/register">Register</a>
				    &nbsp;&nbsp;&nbsp;
            </div>
			<h2>Our Features</h2>
			    <table border="1" cellpadding="15">
			        <tr>
			            <td>
			                <h3>Professional Profile</h3>
			                <p>Showcase your skills, education, experience and resume.</p>
			            </td>
			            <td>
			                <h3>Internships</h3>
			                <p>Find internships according to your skills and interests.</p>
			            </td>
			            <td>
			                <h3>Training Programs</h3>
			                <p>Learn through practical and industry-oriented programs.</p>
			            </td>
			        </tr>

			        <tr>
			            <td>
			                <h3>Skill Matching</h3>
			                <p>Connect learners with suitable companies.</p>
			            </td>

			            <td>
			                <h3>Applications</h3>
			                <p>Apply for relevant internships and training programs.</p>
			            </td>

			            <td>
			                <h3>Certificates</h3>
			                <p>Receive certificates after successful completion.</p>
			            </td>
			        </tr>
			    </table>
			    <br>
        </div>
    </section>
        
		<!-- ABOUT SKILL BRIDGE -->
		<section class="roles-section" id="about">

		    <h2 class="section-title">About Skill Bridge</h2>

		    <p class="section-subtitle">
		        Skill Bridge is a platform that connects learners with companies
		        offering internships, training programs, and practical industry
		        opportunities. It helps learners develop job-relevant skills while
		        enabling organizations to discover suitable talent.
		    </p>

		    <div class="grid-container">

		        <div class="card">
		            <div class="card-icon">🎯</div>
		            <h3>Our Mission</h3>
		            <p>
		                To bridge the gap between academic learning and industry
		                requirements by making practical experience and career
		                opportunities more accessible to learners.
		            </p>
		        </div>

		        <div class="card">
		            <div class="card-icon">🔄</div>
		            <h3>How Skill Bridge Works</h3>
		            <p>
		                Learners create professional profiles and explore relevant
		                programs. Companies publish opportunities and review
		                applications to identify candidates matching their needs.
		            </p>
		        </div>

		        <div class="card">
		            <div class="card-icon">🌐</div>
		            <h3>Who Can Use This Platform?</h3>
		            <p>
		                Students and learners looking for practical experience,
		                as well as companies and organizations seeking suitable
		                candidates for internships and training programs.
		            </p>
		        </div>

		    </div>
		</section>


		<!-- EXPLORE PROGRAMS -->
		<section class="roles-section" id="programs">

		    <h2 class="section-title">Explore Programs</h2>

		    <p class="section-subtitle">
		        Discover learning pathways designed to strengthen your technical
		        skills and prepare you for real-world industry challenges.
		    </p>

		    <div class="grid-container">

		        <div class="card">
		            <div class="card-icon">💻</div>
		            <h3>Web Development Internship</h3>

		            <p>
		                Learn to build responsive websites and work with
		                frontend and backend web technologies.
		            </p>

		            <p><strong>Duration:</strong> As specified by the company</p>
		            <p><strong>Skills:</strong> HTML, CSS, JavaScript</p>
		            <p><strong>Eligibility:</strong> Basic web development knowledge</p>
		        </div>

		        <div class="card">
		            <div class="card-icon">☕</div>
		            <h3>Java &amp; Spring Boot Training</h3>

		            <p>
		                Develop backend applications, create REST APIs,
		                and understand database integration.
		            </p>

		            <p><strong>Duration:</strong> As specified by the provider</p>
		            <p><strong>Skills:</strong> Core Java, SQL, OOP concepts</p>
		            <p><strong>Eligibility:</strong> Basic programming knowledge</p>
		        </div>

		        <div class="card">
		            <div class="card-icon">🛠️</div>
		            <h3>Real-World Projects</h3>

		            <p>
		                Apply programming concepts to practical tasks and
		                build projects that demonstrate problem-solving skills.
		            </p>

		            <p><strong>Duration:</strong> Project-dependent</p>
		            <p><strong>Skills:</strong> Programming, debugging, Git</p>
		            <p><strong>Eligibility:</strong> Relevant foundational skills</p>
		        </div>

		        <div class="card">
		            <div class="card-icon">📊</div>
		            <h3>Data Analytics Internship</h3>

		            <p>
		                Explore data cleaning, analysis, visualization,
		                and the process of extracting useful insights.
		            </p>

		            <p><strong>Duration:</strong> As specified by the company</p>
		            <p><strong>Skills:</strong> Excel, SQL, basic statistics</p>
		            <p><strong>Eligibility:</strong> Analytical and numerical skills</p>
		        </div>

		    </div>

		    <p class="section-subtitle" style="margin-top: 20px;">
		        Program examples are illustrative. Actual availability, duration,
		        eligibility, and requirements will depend on published opportunities.
		        Certificates may be provided upon successful completion when offered
		        by the program provider.
		    </p>

		    <div class="cta-buttons" style="text-align: center; margin-top: 25px;">
		        <a href="${pageContext.request.contextPath}/login">
		            Explore Opportunities
		        </a>
		        &nbsp;&nbsp;
		        <a href="${pageContext.request.contextPath}/register">
		            Join as a Learner
		        </a>
		    </div>

		</section>


		<!-- FOR COMPANIES -->
		<section class="roles-section" id="companies">

		    <h2 class="section-title">For Companies</h2>

		    <p class="section-subtitle">
		        Simplify internship recruitment and training management.
		        Publish opportunities, evaluate applications, and organize
		        your recruitment workflow through Skill Bridge.
		    </p>

		    <div class="grid-container">

		        <div class="card">
		            <div class="card-icon">📢</div>
		            <h3>Publish Internship Vacancies</h3>
		            <p>
		                Create internship listings with role descriptions,
		                required skills, eligibility criteria, and duration
		                so candidates understand the opportunity.
		            </p>
		        </div>

		        <div class="card">
		            <div class="card-icon">🔎</div>
		            <h3>Shortlist Candidates</h3>
		            <p>
		                Evaluate candidate profiles, educational backgrounds,
		                skills, and qualifications to identify applicants
		                who match the role requirements.
		            </p>
		        </div>

		        <div class="card">
		            <div class="card-icon">📑</div>
		            <h3>Review Applications</h3>
		            <p>
		                Review submitted applications and assess candidates
		                against the requirements of each internship or
		                training opportunity.
		            </p>
		        </div>

		        <div class="card">
		            <div class="card-icon">📈</div>
		            <h3>Track Recruitment</h3>
		            <p>
		                Organize applicant information and monitor recruitment
		                progress to keep the selection process structured.
		            </p>
		        </div>

		        <div class="card">
		            <div class="card-icon">👥</div>
		            <h3>Manage Training Batches</h3>
		            <p>
		                Organize selected participants by program or batch
		                and coordinate their participation in training
		                activities and practical assignments.
		            </p>
		        </div>

		        <div class="card">
		            <div class="card-icon">🏅</div>
		            <h3>Recognize Completion</h3>
		            <p>
		                Where certification functionality is available,
		                record successful program completion and issue
		                certificates to eligible participants.
		            </p>
		        </div>

		    </div>

		    <div class="cta-buttons" style="text-align: center; margin-top: 25px;">
		        <a href="${pageContext.request.contextPath}/company-register">
		            Register as a Company
		        </a>
		        &nbsp;&nbsp;
		        <a href="${pageContext.request.contextPath}/company-login">Company Login
		        </a>
		    </div>

		</section>
	
	
	
    <!-- Footer -->
    <footer>
        <p>&copy; 2026 Skill Bridge Platform. All rights reserved. Built with Java Spring Boot & Oracle Support.</p>
    </footer>

    <script>
        function handleAuth(type) {
            if(type === 'login') {
                alert("Login modal will open (Will connect to Spring Security Backend later)");
            } else {
                alert("Registration page: Choose role as Student or Company");
            }
        }
		document.addEventListener("DOMContentLoaded", function () {
		    const navLinks = document.querySelectorAll(".nav-links li a");
		    navLinks.forEach(function (link) {
		        link.addEventListener("click", function () {
		            // pehle sabse active hata do
		            navLinks.forEach(function (l) {
		                l.classList.remove("active");
		            });
		            // jispe click hua usko active kar do
		            this.classList.add("active");
		        });
		    });
		});
    </script>
</body>
</html>