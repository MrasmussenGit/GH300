"use strict";

let curriculum;
let state;
const $ = selector => document.querySelector(selector);

function node(tag, text, className) {
  const element = document.createElement(tag);
  if (text !== undefined) element.textContent = text;
  if (className) element.className = className;
  return element;
}

async function api(url, method = "GET", body) {
  const response = await fetch(url, {
    method,
    headers: body === undefined ? {} : { "Content-Type": "application/json" },
    body: body === undefined ? undefined : JSON.stringify(body)
  });
  if (!response.ok) {
    const problem = await response.json();
    throw new Error(problem.detail || Object.values(problem.errors || {}).flat().join(" ")
      || problem.title || `Request failed (${response.status}).`);
  }
  return response.status === 204 ? undefined : response.json();
}

function showError(error) {
  $("#error").textContent = error.message;
  $("#error").hidden = false;
}

function list(parent, heading, items, ordered = false) {
  parent.append(node("h4", heading));
  const ul = node(ordered ? "ol" : "ul");
  if (ordered) ul.className = "guided-steps";
  items.forEach(item => {
    const li = node("li");
    const lines = ordered ? item.split("\n") : [item];
    if (lines.length > 1) {
      li.append(node("strong", lines[0]));
      lines.slice(1).forEach(line => {
        if (line.length > 4 && line.startsWith("**") && line.endsWith("**")) {
          li.append(node("h5", line.slice(2, -2)));
        } else if (line.length > 2 && line.startsWith("`") && line.endsWith("`")) {
          const pre = node("pre");
          pre.append(node("code", line.slice(1, -1)));
          li.append(pre);
        } else {
          li.append(node("p", line));
        }
      });
    } else {
      li.textContent = item;
    }
    ul.append(li);
  });
  parent.append(ul);
}

function renderDashboard() {
  const completed = Object.values(state.progress).filter(p => p.status === "completed");
  const practiced = completed.filter(p => p.mode === "hands-on").length;
  $("#summary").textContent = `${completed.length}/${curriculum.labs.length} labs complete | ${practiced} hands-on | ${completed.length - practiced} conceptual`;
  $("#overall").max = curriculum.labs.length;
  $("#overall").value = completed.length;
  $("#domains").replaceChildren();
  for (const domain of curriculum.domains) {
    const labs = curriculum.labs.filter(lab => lab.domains.includes(domain.id));
    const done = labs.filter(lab => state.progress[lab.id]?.status === "completed");
    const handsOn = done.filter(lab => state.progress[lab.id].mode === "hands-on").length;
    const card = node("div", undefined, "domain");
    card.append(node("strong", `${domain.title} (${domain.weight})`),
      node("p", `${done.length}/${labs.length} mapped labs complete; ${handsOn} hands-on`));
    $("#domains").append(card);
  }
}

function renderTickets() {
  $("#tickets").replaceChildren();
  if (!state.tickets.length) $("#tickets").append(node("li", "No tickets yet. Add one to start."));
  for (const ticket of state.tickets) {
    const li = node("li", undefined, "ticket");
    const text = node("span", ticket.title);
    if (ticket.closed) text.className = "closed";
    const button = node("button", ticket.closed ? "Reopen" : "Close");
    button.type = "button";
    button.setAttribute("aria-label", `${ticket.closed ? "Reopen" : "Close"} ticket: ${ticket.title}`);
    button.addEventListener("click", async () => {
      button.disabled = true;
      try {
        await api(`/api/tickets/${ticket.id}`, "PATCH", { closed: !ticket.closed });
        state = await api("/api/state");
        renderTickets();
      } catch (error) { showError(error); }
      finally { button.disabled = false; }
    });
    li.append(text, button);
    $("#tickets").append(li);
  }
}

function renderLabs() {
  $("#labs").replaceChildren();
  for (const lab of curriculum.labs) {
    const saved = state.progress[lab.id];
    const details = node("details");
    details.id = lab.id;
    const summary = node("summary", `${lab.id.toUpperCase()} / ${lab.title} / ${lab.duration}`);
    const badge = node("span", saved?.status || "not-started", "badge");
    summary.append(badge);
    details.append(summary);
    const body = node("div", undefined, "lab-body");
    body.append(node("p", `${lab.kind} | ${lab.access}`, "access"));
    list(body, "This lab covers these exam objectives", lab.objectives);
    list(body, "Concepts to explain (not proven by running the app)", lab.concepts);
    list(body, "Guided lab", lab.steps, true);
    if (lab.troubleshooting) {
      const help = node("details");
      help.append(node("summary", lab.troubleshooting.title));
      const content = node("div", undefined, "lab-body");
      list(content, "Stop only your existing StudyDesk copy", lab.troubleshooting.steps, true);
      help.append(content);
      body.append(help);
    }
    body.append(node("h4", "Starter prompt"), node("pre", lab.prompt),
      node("h4", "Independent challenge"), node("p", lab.challenge));
    list(body, "Acceptance criteria / evidence", lab.acceptance);
    body.append(node("h4", "If access is unavailable"), node("p", lab.alternative));
    body.append(node("h4", "Official reading"));
    for (const resource of lab.resources) {
      const link = node("a", resource.title);
      link.href = resource.url;
      link.target = "_blank";
      link.rel = "noopener noreferrer";
      body.append(link, node("br"));
    }
    const form = node("form");
    form.append(node("h4", "Knowledge checks"));
    lab.questions.forEach((question, index) => {
      const fieldset = node("fieldset");
      fieldset.append(node("legend", question.prompt));
      question.choices.forEach((choice, choiceIndex) => {
        const label = node("label", undefined, "choice");
        const input = node("input");
        input.type = "radio";
        input.name = `${lab.id}-q${index}`;
        input.value = choiceIndex;
        input.checked = saved?.answers[index] === choiceIndex;
        label.append(input, document.createTextNode(choice));
        fieldset.append(label);
      });
      form.append(fieldset);
    });
    const feedback = node("div", undefined, "feedback");
    function updateFeedback(progress) {
      feedback.replaceChildren();
      if (!progress) return;
      feedback.append(node("p", `Knowledge checks: ${progress.correct}/${lab.questions.length}`));
      lab.questions.forEach((question, index) => {
        feedback.append(node("p", `${progress.answers[index] === question.answer ? "Correct" : "Review"}: ${question.explanation}`));
      });
    }
    updateFeedback(saved);
    form.append(feedback);
    const modeLabel = node("label", "Evidence type");
    const mode = node("select");
    mode.name = "mode";
    for (const value of lab.modes) {
      const option = node("option", value === "hands-on" ? "Hands-on practice" : "Conceptual study / substitute");
      option.value = value;
      mode.append(option);
    }
    mode.value = saved?.mode || lab.modes[0];
    modeLabel.append(mode);
    const statusLabel = node("label", "Status");
    const status = node("select");
    for (const value of ["not-started", "in-progress", "completed"]) {
      const option = node("option", value);
      option.value = value;
      status.append(option);
    }
    status.value = saved?.status || "not-started";
    statusLabel.append(status);
    const evidenceLabel = node("label", "Evidence / observations (synthetic data only)");
    const evidence = node("textarea");
    evidence.maxLength = 8000;
    evidence.rows = 4;
    evidence.value = saved?.evidence || "";
    evidence.placeholder = "Tests run and results, prompt comparison, commit reference, or conceptual explanation. Note unfinished challenge work.";
    evidenceLabel.append(evidence);
    const save = node("button", "Save and check answers");
    save.type = "submit";
    form.append(modeLabel, statusLabel, evidenceLabel, save);
    form.addEventListener("submit", async event => {
      event.preventDefault();
      save.disabled = true;
      $("#error").hidden = true;
      try {
        const answers = lab.questions.map((_, index) =>
          Number(form.querySelector(`input[name="${lab.id}-q${index}"]:checked`)?.value ?? -1));
        const progress = await api(`/api/progress/${lab.id}`, "PUT", {
          status: status.value, mode: mode.value, evidence: evidence.value, answers
        });
        state.progress[lab.id] = progress;
        updateFeedback(progress);
        badge.textContent = progress.status;
        renderDashboard();
        $("#save-message").textContent = `Saved ${lab.id.toUpperCase()} at ${new Date(progress.updatedAt).toLocaleTimeString()}.`;
      } catch (error) { showError(error); }
      finally { save.disabled = false; }
    });
    body.append(form);
    details.append(body);
    $("#labs").append(details);
  }
}

$("#ticket-form").addEventListener("submit", async event => {
  event.preventDefault();
  const button = event.submitter;
  button.disabled = true;
  $("#error").hidden = true;
  try {
    await api("/api/tickets", "POST", { title: $("#ticket-title").value });
    $("#ticket-title").value = "";
    state = await api("/api/state");
    renderTickets();
  } catch (error) { showError(error); }
  finally { button.disabled = false; }
});

$("#export").addEventListener("click", async () => {
  try {
    const snapshot = await api("/api/state");
    const url = URL.createObjectURL(new Blob([JSON.stringify(snapshot, null, 2)], { type: "application/json" }));
    const link = node("a");
    link.href = url;
    link.download = "studydesk-backup.json";
    link.click();
    setTimeout(() => URL.revokeObjectURL(url), 1000);
  } catch (error) { showError(error); }
});

async function start() {
  [curriculum, state] = await Promise.all([api("/api/curriculum"), api("/api/state")]);
  $("#version").textContent = `Objectives effective ${curriculum.objectivesEffective}; sources checked ${curriculum.verifiedOn}.`;
  curriculum.notices.forEach(notice => $("#notices").append(node("li", notice)));
  renderDashboard();
  renderTickets();
  renderLabs();
  const firstLab = $("#l01");
  if (location.hash === "#l01") firstLab.open = true;
  $("#start-lab").addEventListener("click", event => {
    event.preventDefault();
    firstLab.open = true;
    if (location.hash !== "#l01") history.pushState(null, "", "#l01");
    firstLab.scrollIntoView({ block: "start" });
    firstLab.querySelector("summary").focus({ preventScroll: true });
  });
}
start().catch(showError);
