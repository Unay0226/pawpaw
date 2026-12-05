document.addEventListener("turbo:load", () => {
  console.log("診断機能を起動しました！");

  const questions = document.querySelectorAll(".question");
  const nextButton = document.getElementById("next-button");
  const prevButton = document.getElementById("prev-button");
  const submitButton = document.getElementById("submit-button");

  let currentQuestion = 0;

  function showQuestion() {
    questions.forEach((question, index) => {
      question.style.display =
        index === currentQuestion ? "block" : "none";
    });

    prevButton.style.display =
      currentQuestion === 0 ? "none" : "inline-block";

    nextButton.style.display =
      currentQuestion === questions.length - 1
        ? "none"
        : "inline-block";

    submitButton.style.display =
      currentQuestion === questions.length - 1
        ? "inline-block"
        : "none";
  }

  nextButton.addEventListener("click", () => {
    const currentInputs = questions[currentQuestion]
      .querySelectorAll('input[type="radio"]');

    const answered = Array.from(currentInputs)
      .some(input => input.checked);

    if (!answered) {
      alert("回答を選択してください！");
      return;
    }

    currentQuestion++;
    showQuestion();
  });

  prevButton.addEventListener("click", () => {
    currentQuestion--;
    showQuestion();
  });

  showQuestion();
});
