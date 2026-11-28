const sidebar = document.getElementById('sidebar');

const menuToggle = document.getElementById('menuToggle');

if (menuToggle && sidebar) menuToggle.addEventListener('click', () => sidebar.classList.toggle('open'));

