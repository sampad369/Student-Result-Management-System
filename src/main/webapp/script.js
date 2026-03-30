// ===== Login Validation =====
function validateLogin(){

    var role = document.getElementById("role").value;
    var username = document.getElementById("username").value;
    var password = document.getElementById("password").value;

    if(role === ""){
        alert("Please select a role.");
        return false;
    }

    if(username.trim() === ""){
        alert("Please enter username or roll number.");
        return false;
    }

    if(password.trim() === ""){
        alert("Please enter password.");
        return false;
    }

    return true;
}


// ===== Registration Validation =====
function validateRegister(){

    var name = document.getElementById("name").value;
    var roll = document.getElementById("roll").value;
    var pass = document.getElementById("regpass").value;

    if(name.trim() === ""){
        alert("Please enter your name.");
        return false;
    }

    if(roll.trim() === ""){
        alert("Please enter roll number.");
        return false;
    }

    if(pass.trim() === ""){
        alert("Please enter password.");
        return false;
    }

    if(pass.length < 4){
        alert("Password must be at least 4 characters.");
        return false;
    }

    return true;
}