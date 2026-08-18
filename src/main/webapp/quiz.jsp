<!DOCTYPE html>
<html>
<head>
    <title>Tangail Quiz</title>
    <link rel="stylesheet" href="style.css">

    <style>
        .quiz-card {
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.15);
            max-width: 700px;
            margin: auto;
        }

        .question {
            display: none;
        }

        .question.active {
            display: block;
        }

        .progress-text {
            text-align: center;
            font-weight: bold;
            margin-bottom: 10px;
        }

        .progress-container {
            width: 100%;
            background: #ddd;
            border-radius: 10px;
            height: 12px;
            margin-bottom: 25px;
        }

        .progress-bar {
            height: 12px;
            width: 10%;
            background: #4CAF50;
            border-radius: 10px;
            transition: 0.3s;
        }

        .option {
            display: block;
            background: #f5f5f5;
            padding: 14px;
            margin: 12px 0;
            border-radius: 8px;
            cursor: pointer;
        }

        .option:hover {
            background: #e8f5e9;
        }

        .buttons {
            display: flex;
            justify-content: space-between;
            margin-top: 25px;
        }

        .buttons button,
        .submit-button {
            padding: 12px 25px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
        }

        .previous-button {
            background: #777;
            color: white;
        }

        .next-button {
            background: #4CAF50;
            color: white;
        }

        .submit-button {
            background: #2196F3;
            color: white;
        }

        .previous-button:disabled {
            background: #ccc;
            cursor: not-allowed;
        }
    </style>
</head>

<body>

<div class="container">

    <h1>Tangail District Quiz</h1>

    <div class="quiz-card">

        <div class="progress-text">
            Question <span id="questionNumber">1</span> of 10
        </div>

        <div class="progress-container">
            <div class="progress-bar" id="progressBar"></div>
        </div>


        <form action="result.jsp" method="post" id="quizForm">


            <!-- Question 1 -->
            <div class="question active">
                <h3>1. Tangail is located in which division?</h3>

                <label class="option">
                    <input type="radio" name="q1" value="Dhaka">
                    Dhaka
                </label>

                <label class="option">
                    <input type="radio" name="q1" value="Chattogram">
                    Chattogram
                </label>

                <label class="option">
                    <input type="radio" name="q1" value="Sylhet">
                    Sylhet
                </label>
            </div>


            <!-- Question 2 -->
            <div class="question">
                <h3>2. Which saree is famous in Tangail?</h3>

                <label class="option">
                    <input type="radio" name="q2" value="Tangail Saree">
                    Tangail Saree
                </label>

                <label class="option">
                    <input type="radio" name="q2" value="Jamdani">
                    Jamdani
                </label>

                <label class="option">
                    <input type="radio" name="q2" value="Rajshahi Silk">
                    Rajshahi Silk
                </label>
            </div>


            <!-- Question 3 -->
            <div class="question">
                <h3>3. Which river flows through Tangail?</h3>

                <label class="option">
                    <input type="radio" name="q3" value="Jamuna">
                    Jamuna
                </label>

                <label class="option">
                    <input type="radio" name="q3" value="Padma">
                    Padma
                </label>

                <label class="option">
                    <input type="radio" name="q3" value="Meghna">
                    Meghna
                </label>
            </div>


            <!-- Question 4 -->
            <div class="question">
                <h3>4. What is a famous historical place in Tangail?</h3>

                <label class="option">
                    <input type="radio" name="q4" value="Mohera Zamindar Bari">
                    Mohera Zamindar Bari
                </label>

                <label class="option">
                    <input type="radio" name="q4" value="Ahsan Manzil">
                    Ahsan Manzil
                </label>

                <label class="option">
                    <input type="radio" name="q4" value="Lalbagh Fort">
                    Lalbagh Fort
                </label>
            </div>


            <!-- Question 5 -->
            <div class="question">
                <h3>5. What is the main city of Tangail District?</h3>

                <label class="option">
                    <input type="radio" name="q5" value="Tangail">
                    Tangail
                </label>

                <label class="option">
                    <input type="radio" name="q5" value="Gazipur">
                    Gazipur
                </label>

                <label class="option">
                    <input type="radio" name="q5" value="Narayanganj">
                    Narayanganj
                </label>
            </div>


            <!-- Question 6 -->
            <div class="question">
                <h3>6. Which sweet is famous in Porabari?</h3>

                <label class="option">
                    <input type="radio" name="q6" value="Porabari Chomchom">
                    Porabari Chomchom
                </label>

                <label class="option">
                    <input type="radio" name="q6" value="Rasgulla">
                    Rasgulla
                </label>

                <label class="option">
                    <input type="radio" name="q6" value="Sandesh">
                    Sandesh
                </label>
            </div>


            <!-- Question 7 -->
            <div class="question">
                <h3>7. Tangail is famous for which type of saree industry?</h3>

                <label class="option">
                    <input type="radio" name="q7" value="Tangail">
                    Tangail
                </label>

                <label class="option">
                    <input type="radio" name="q7" value="Sylhet">
                    Sylhet
                </label>

                <label class="option">
                    <input type="radio" name="q7" value="Khulna">
                    Khulna
                </label>
            </div>


            <!-- Question 8 -->
            <div class="question">
                <h3>8. Which industry is famous in Tangail?</h3>

                <label class="option">
                    <input type="radio" name="q8" value="Handloom">
                    Handloom
                </label>

                <label class="option">
                    <input type="radio" name="q8" value="Shipbuilding">
                    Shipbuilding
                </label>

                <label class="option">
                    <input type="radio" name="q8" value="Tea">
                    Tea
                </label>
            </div>


            <!-- Question 9 -->
            <div class="question">
                <h3>9. Which sweet is associated with Porabari?</h3>

                <label class="option">
                    <input type="radio" name="q9" value="Chomchom">
                    Chomchom
                </label>

                <label class="option">
                    <input type="radio" name="q9" value="Rasgulla">
                    Rasgulla
                </label>

                <label class="option">
                    <input type="radio" name="q9" value="Mishti Doi">
                    Mishti Doi
                </label>
            </div>


            <!-- Question 10 -->
            <div class="question">
                <h3>10. Tangail is a district of which country?</h3>

                <label class="option">
                    <input type="radio" name="q10" value="Bangladesh">
                    Bangladesh
                </label>

                <label class="option">
                    <input type="radio" name="q10" value="India">
                    India
                </label>

                <label class="option">
                    <input type="radio" name="q10" value="Nepal">
                    Nepal
                </label>
            </div>


            <!-- Buttons -->
            <div class="buttons">

                <button type="button"
                        class="previous-button"
                        id="previousBtn"
                        onclick="previousQuestion()"
                        disabled>
                    Previous
                </button>

                <button type="button"
                        class="next-button"
                        id="nextBtn"
                        onclick="nextQuestion()">
                    Next
                </button>

                <button type="submit"
                        class="submit-button"
                        id="submitBtn"
                        style="display:none;">
                    Submit Quiz
                </button>

            </div>

        </form>

    </div>

</div>


<script>

let currentQuestion = 0;

const questions = document.querySelectorAll(".question");

const questionNumber =
    document.getElementById("questionNumber");

const progressBar =
    document.getElementById("progressBar");

const previousBtn =
    document.getElementById("previousBtn");

const nextBtn =
    document.getElementById("nextBtn");

const submitBtn =
    document.getElementById("submitBtn");


function showQuestion() {

    questions.forEach(function(question, index) {

        question.classList.remove("active");

        if (index === currentQuestion) {
            question.classList.add("active");
        }

    });


    questionNumber.textContent = currentQuestion + 1;


    let progress =
        ((currentQuestion + 1) / questions.length) * 100;

    progressBar.style.width = progress + "%";


    previousBtn.disabled = currentQuestion === 0;


    if (currentQuestion === questions.length - 1) {

        nextBtn.style.display = "none";
        submitBtn.style.display = "block";

    } else {

        nextBtn.style.display = "block";
        submitBtn.style.display = "none";

    }
}


function nextQuestion() {

    let currentAnswer =
        document.querySelector(
            'input[name="q' + (currentQuestion + 1) + '"]:checked'
        );


    if (!currentAnswer) {

        alert("Please answer this question before continuing.");

        return;
    }


    if (currentQuestion < questions.length - 1) {

        currentQuestion++;

        showQuestion();

    }
}


function previousQuestion() {

    if (currentQuestion > 0) {

        currentQuestion--;

        showQuestion();

    }
}


document.getElementById("quizForm").addEventListener(
    "submit",
    function(event) {

        for (let i = 1; i <= 10; i++) {

            let answer =
                document.querySelector(
                    'input[name="q' + i + '"]:checked'
                );

            if (!answer) {

                event.preventDefault();

                alert(
                    "Please answer all questions before submitting."
                );

                return;

            }
        }

    }
);


showQuestion();

</script>

</body>
</html>