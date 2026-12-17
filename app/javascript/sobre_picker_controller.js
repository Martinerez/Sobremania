function marcarColorSeleccionado(elemento) {
  const hex = (elemento.getAttribute("data-color") || "#1d8cf8").toLowerCase();
  elemento.style.setProperty("--color-opcion", hex);
  elemento.style.backgroundColor = hex;
  elemento.style.borderColor = "var(--env-azul-icon, #ffffff)";
  elemento.style.removeProperty("box-shadow");
  elemento.style.removeProperty("transform");
  elemento.classList.add("is-selected");
}

function resetearEstilosColores(
  listaColores = document.querySelectorAll(".color-opcion"),
) {
  listaColores.forEach((opt) => {
    const hex = (opt.getAttribute("data-color") || "#1d8cf8").toLowerCase();
    opt.style.setProperty("--color-opcion", hex);
    opt.style.backgroundColor = hex;
    opt.style.borderColor = "transparent";
    opt.style.removeProperty("box-shadow");
    opt.style.removeProperty("transform");
    opt.classList.remove("is-selected");
  });
}
