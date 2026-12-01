const sidebar = document.getElementById('sidebar');

const menuToggle = document.getElementById('menuToggle');

if (menuToggle && sidebar) menuToggle.addEventListener('click', () => sidebar.classList.toggle('open'));

const notificationMenu = document.getElementById('notificationMenu');
const notificationTrigger = document.getElementById('notificationTrigger');
const notificationPanel = document.getElementById('notificationPanel');

if (notificationMenu && notificationTrigger && notificationPanel) {
  const closeNotifications = () => {
    notificationPanel.hidden = true;
    notificationTrigger.setAttribute('aria-expanded', 'false');
  };

  notificationTrigger.addEventListener('click', () => {
    const willOpen = notificationPanel.hidden;
    notificationPanel.hidden = !willOpen;
    notificationTrigger.setAttribute('aria-expanded', String(willOpen));
  });

  document.addEventListener('click', (event) => {
    if (!notificationMenu.contains(event.target)) closeNotifications();
  });

  document.addEventListener('keydown', (event) => {
    if (event.key === 'Escape' && !notificationPanel.hidden) {
      closeNotifications();
      notificationTrigger.focus();
    }
  });
}

const userMenu = document.getElementById('userMenu');
const userMenuTrigger = document.getElementById('userMenuTrigger');

if (userMenu && userMenuTrigger) {
  document.addEventListener('click', (event) => {
    if (userMenu.open && !userMenu.contains(event.target)) userMenu.open = false;
  });

  document.addEventListener('keydown', (event) => {
    if (event.key === 'Escape' && userMenu.open) {
      userMenu.open = false;
      userMenuTrigger.focus();
    }
  });
}

