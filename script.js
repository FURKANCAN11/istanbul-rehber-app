const slides = Array.from(document.querySelectorAll(".slide"));
const dotsContainer = document.getElementById("dots");
const prevButton = document.getElementById("prevSlide");
const nextButton = document.getElementById("nextSlide");

let currentIndex = 0;
let autoplayId;

function renderDots() {
  slides.forEach((_, index) => {
    const dot = document.createElement("button");
    dot.className = index === 0 ? "dot active" : "dot";
    dot.type = "button";
    dot.setAttribute("aria-label", `Go to slide ${index + 1}`);
    dot.addEventListener("click", () => goToSlide(index));
    dotsContainer.appendChild(dot);
  });
}

function updateSlider() {
  const dots = Array.from(dotsContainer.children);

  slides.forEach((slide, index) => {
    slide.classList.toggle("active", index === currentIndex);
  });

  dots.forEach((dot, index) => {
    dot.classList.toggle("active", index === currentIndex);
  });
}

function goToSlide(index) {
  currentIndex = (index + slides.length) % slides.length;
  updateSlider();
  resetAutoplay();
}

function nextSlide() {
  goToSlide(currentIndex + 1);
}

function prevSlide() {
  goToSlide(currentIndex - 1);
}

function startAutoplay() {
  autoplayId = window.setInterval(() => {
    currentIndex = (currentIndex + 1) % slides.length;
    updateSlider();
  }, 5000);
}

function resetAutoplay() {
  window.clearInterval(autoplayId);
  startAutoplay();
}

renderDots();
updateSlider();
startAutoplay();

prevButton.addEventListener("click", prevSlide);
nextButton.addEventListener("click", nextSlide);
