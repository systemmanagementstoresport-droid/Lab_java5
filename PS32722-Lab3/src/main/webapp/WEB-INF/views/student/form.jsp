<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Form Student</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-1BmE4kWBq78iYhFldvKuhfTAU6auU8tT94WrHftjDbrCEXSU1oBoqyl2QvZ6jIW3"
	crossorigin="anonymous">
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"
	integrity="sha384-ka7Sk0Gln4gmtz2MlQnikT1wXgYsOg+OMhuP+IlRH9sENBO0LRn5q+8nbTov4+1p"
	crossorigin="anonymous"></script>
	<style>
	
	</style>
</head>
<body>
	<div class="col-6 m-auto mt-5" id="main">
		<form:form class="p-5" action="/student/save"
		 modelAttribute="sv" enctype="multipart/form-data">
			<h4 class="alert alert-info">Student Information</h4>
			<div class="mb-3">
				<label for="student-name" class="form-label">Name</label>
				<form:input id="student-name" class="form-control" path="name" />
				<form:errors class="alert alert-danger m-1" element="h6" path="name"/>
			</div>
				
			<div class="mb-3">
				<label for="student-email" class="form-label">Email</label>
				<form:input id="student-email" class="form-control" path="email" />
				<form:errors class="alert alert-danger m-1" element="h6" path="email"/>
			</div>
				
			<div class="mb-3">
				<label for="student-marks" class="form-label">Marks</label>
				<form:input type="number" class="form-control" path="marks" />
				<form:errors class="alert alert-danger m-1" element="h6" path="marks"/>
			</div>	
				
			<div class="mb-3">
				<label class="form-label">Gender</label> <br/>
				<form:radiobuttons class="form-check-input" items="${genders}" path="gender" />
				<form:errors class="alert alert-danger m-1" element="h6" path="gender"/>
			</div>
		
			<div class="mb-3">
				<label class="form-label">Hobbies</label> <br/>
				<form:checkboxes class="form-check-input" items="${hobbies}" path="hobbies" />
				<form:errors class="alert alert-danger m-1" element="h6" path="hobbies"/>
			</div>
			
			<div class="mb-3">
				<label class="form-label">Faculty</label> <br/>
				<form:select class="form-select" path="faculty.id">
					<form:options items="${faculties}" itemValue="id" itemLabel="name"></form:options>
				</form:select>
				<form:errors class="alert alert-danger m-1" element="h6" path="faculty.id"/>
			</div>
			
			<div class="mb-3">
				<label class="form-label" for="file-attach">File Attachment: </label> 
				<br/>
				<input class="form-control" name="attach-file" type="file" id="file-attach"/>
			</div>
			<h6>${message}</h6>
			
			<button type="submit" class="btn btn-primary w-100">Save</button>
			<h6 class="alert mt-4">${errorMessage}</h6>
		</form:form>
	</div>

</body>
</html>