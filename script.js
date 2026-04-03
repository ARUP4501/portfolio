const roleWords = [
  "Data Scientist",
  "Analyst",
];

const ready = () => {
  const header = document.querySelector(".site-header");
  const menuToggle = document.querySelector("[data-menu-toggle]");
  const menuClose = document.querySelector("[data-menu-close]");
  const mobileMenu = document.querySelector("[data-mobile-menu]");
  const mobileLinks = [...document.querySelectorAll("[data-mobile-link]")];
  const navLinks = [...document.querySelectorAll("[data-nav]")];
  const revealItems = [...document.querySelectorAll("[data-reveal]")];
  const sections = navLinks
    .map((link) => document.querySelector(link.getAttribute("href")))
    .filter(Boolean);
  const roleRotator = document.getElementById("roleRotator");
  const form = document.getElementById("contactForm");
  const formSuccess = document.getElementById("formSuccess");
  const scrollTopButton = document.getElementById("scrollTopButton");
  const yearNow = document.getElementById("yearNow");

  let roleIndex = 0;

  const setScrolledState = () => {
    header?.classList.toggle("is-scrolled", window.scrollY > 24);
  };

  const openMenu = () => {
    mobileMenu?.classList.add("is-open");
    menuToggle?.classList.add("is-open");
    menuToggle?.setAttribute("aria-expanded", "true");
    document.body.style.overflow = "hidden";
  };

  const closeMenu = () => {
    mobileMenu?.classList.remove("is-open");
    menuToggle?.classList.remove("is-open");
    menuToggle?.setAttribute("aria-expanded", "false");
    document.body.style.overflow = "";
  };

  const setActiveNav = () => {
    const current = sections.find((section) => {
      const rect = section.getBoundingClientRect();
      return rect.top <= 120 && rect.bottom >= 120;
    });

    navLinks.forEach((link) => {
      const isActive = current && link.getAttribute("href") === `#${current.id}`;
      link.classList.toggle("is-active", Boolean(isActive));
    });
  };

  const revealObserver = new IntersectionObserver(
    (entries) => {
      entries.forEach((entry) => {
        if (entry.isIntersecting) {
          entry.target.classList.add("reveal", "is-visible");
          revealObserver.unobserve(entry.target);
        }
      });
    },
    {
      threshold: 0.2,
      rootMargin: "0px 0px -10% 0px",
    }
  );

  revealItems.forEach((item) => {
    item.classList.add("reveal");
    revealObserver.observe(item);
  });

  const cycleRole = () => {
    if (!roleRotator) {
      return;
    }

    roleRotator.style.opacity = "0";
    roleRotator.style.transform = "translateY(8px)";

    window.setTimeout(() => {
      roleIndex = (roleIndex + 1) % roleWords.length;
      roleRotator.textContent = roleWords[roleIndex];
      roleRotator.style.opacity = "1";
      roleRotator.style.transform = "translateY(0)";
    }, 180);
  };

  if (roleRotator) {
    roleRotator.textContent = roleWords[0];
    roleRotator.style.transition = "opacity 0.2s ease, transform 0.2s ease";
    window.setInterval(cycleRole, 2200);
  }

  menuToggle?.addEventListener("click", () => {
    if (mobileMenu?.classList.contains("is-open")) {
      closeMenu();
      return;
    }
    openMenu();
  });

  menuClose?.addEventListener("click", closeMenu);

  mobileMenu?.addEventListener("click", (event) => {
    if (event.target === mobileMenu) {
      closeMenu();
    }
  });

  mobileLinks.forEach((link) => link.addEventListener("click", closeMenu));

  if (form) {
    const setError = (name, message) => {
      const node = form.querySelector(`[data-error="${name}"]`);
      if (!node) {
        return;
      }
      node.textContent = message;
      node.style.opacity = message ? "1" : "0";
    };

    form.addEventListener("submit", (event) => {
      event.preventDefault();

      const formData = new FormData(form);
      const name = String(formData.get("name") || "").trim();
      const email = String(formData.get("email") || "").trim();
      const message = String(formData.get("message") || "").trim();
      const emailPattern = /^\S+@\S+\.\S+$/;

      setError("name", name ? "" : "Please enter your name.");
      setError("email", !email ? "Please enter your email." : emailPattern.test(email) ? "" : "Please enter a valid email.");
      setError("message", message ? "" : "Please enter a message.");

      if (!name || !emailPattern.test(email) || !message) {
        formSuccess?.classList.add("hidden");
        return;
      }

      const submitButton = form.querySelector("button[type='submit']");
      const label = submitButton?.getAttribute("data-submit-label") || "Send message";

      if (submitButton) {
        submitButton.disabled = true;
        submitButton.textContent = "Sending...";
      }

      window.setTimeout(() => {
        form.reset();
        formSuccess?.classList.remove("hidden");

        if (submitButton) {
          submitButton.disabled = false;
          submitButton.textContent = label;
        }
      }, 700);
    });
  }

  scrollTopButton?.addEventListener("click", () => {
    window.scrollTo({ top: 0, behavior: "smooth" });
  });

  if (yearNow) {
    yearNow.textContent = String(new Date().getFullYear());
  }

  setScrolledState();
  setActiveNav();

  window.addEventListener(
    "scroll",
    () => {
      setScrolledState();
      setActiveNav();
    },
    { passive: true }
  );
};

if (document.readyState === "loading") {
  document.addEventListener("DOMContentLoaded", ready);
} else {
  ready();
}
