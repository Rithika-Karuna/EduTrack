const STORAGE_KEY = 'edutrack_students';
const form = document.getElementById('studentForm');
const nameInput = document.getElementById('studentName');
const emailInput = document.getElementById('studentEmail');
const deptSelect = document.getElementById('studentDept');
const phoneInput = document.getElementById('studentPhone');
const editIndexEl = document.getElementById('editIndex');
const submitBtn = document.getElementById('submitBtn');
const cancelEditBtn = document.getElementById('cancelEditBtn');
const tableBody = document.getElementById('tableBody');
const totalCount = document.getElementById('totalCount');
const toast = document.getElementById('toast');
const emptyState = document.getElementById('emptyState');
const searchInput = document.getElementById('searchInput');
const exportBtn = document.getElementById('exportBtn');
const modalOverlay = document.getElementById('modalOverlay');
const confirmDeleteBtn = document.getElementById('confirmDeleteBtn');
const cancelDeleteBtn = document.getElementById('cancelDeleteBtn');

let students = [];
let editIndex = -1;
let toastTimeout = null;

function loadStudents() {
  try {
    const raw = localStorage.getItem(STORAGE_KEY);
    students = raw ? JSON.parse(raw) : [];
  } catch (e) {
    students = [];
  }
}

function saveStudents() {
  localStorage.setItem(STORAGE_KEY, JSON.stringify(students));
}

function showToast(msg, type = 'success', duration = 2500) {
  clearTimeout(toastTimeout);
  toast.textContent = msg;
  toast.className = `toast ${type} show`;
  toastTimeout = setTimeout(() => toast.classList.remove('show'), duration);
}

function updateCount() {
  totalCount.textContent = `${students.length} Student${students.length !== 1 ? 's' : ''}`;
}

function renderTable(list = students) {
  tableBody.innerHTML = '';
  if (!list || list.length === 0) {
    emptyState.classList.add('visible');
    return;
  }
  emptyState.classList.remove('visible');
  list.forEach((student, displayIndex) => {
    const tr = document.createElement('tr');
    tr.innerHTML = `
      <td>${displayIndex + 1}</td>
      <td>${escapeHtml(student.name)}</td>
      <td class="email-cell">${escapeHtml(student.email)}</td>
      <td>${escapeHtml(student.department)}</td>
      <td>${escapeHtml(student.phone)}</td>
      <td>
        <div class="action-cell">
          <button class="btn-edit" data-index="${displayIndex}">✎ Edit</button>
          <button class="btn-delete" data-index="${displayIndex}">✕ Delete</button>
        </div>
      </td>
    `;
    tableBody.appendChild(tr);
  });
}

function escapeHtml(s) {
  return String(s)
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;')
    .replace(/'/g, '&#39;');
}

function validateField(input, errorId, rule, message) {
  const err = document.getElementById(errorId);
  const val = (input.value || '').trim();
  if (!rule(val)) {
    err.textContent = message;
    input.classList.add('is-invalid');
    return false;
  }
  err.textContent = '';
  input.classList.remove('is-invalid');
  return true;
}

function validateForm() {
  const nameOk = validateField(nameInput, 'nameError', v => v.length >= 2 && v.length <= 80, 'Name must be 2–80 characters');
  const emailOk = validateField(emailInput, 'emailError', v => /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/.test(v), 'Enter a valid email');
  const deptOk = validateField(deptSelect, 'deptError', v => v !== '', 'Select a department');
  const phoneOk = validateField(phoneInput, 'phoneError', v => /^[0-9]{7,15}$/.test(v), 'Phone must be 7–15 digits');
  if (emailOk) {
    const duplicate = students.some((s, i) => i !== editIndex && s.email.toLowerCase() === emailInput.value.trim().toLowerCase());
    if (duplicate) {
      document.getElementById('emailError').textContent = 'This email is already registered.';
      emailInput.classList.add('is-invalid');
      return false;
    }
  }
  return nameOk && emailOk && deptOk && phoneOk;
}

function getFormData() {
  return {
    name: nameInput.value.trim(),
    email: emailInput.value.trim().toLowerCase(),
    department: deptSelect.value,
    phone: phoneInput.value.trim(),
    createdAt: new Date().toISOString()
  };
}

function resetForm() {
  form.reset();
  editIndex = -1;
  editIndexEl.value = -1;
  submitBtn.innerHTML = '<span class="btn-icon">＋</span> Add Student';
  cancelEditBtn.style.display = 'none';
  ['nameError','emailError','deptError','phoneError'].forEach(id => document.getElementById(id).textContent = '');
}

function enterEditMode(index) {
  const s = students[index];
  if (!s) return;
  editIndex = index;
  editIndexEl.value = index;
  nameInput.value = s.name;
  emailInput.value = s.email;
  deptSelect.value = s.department;
  phoneInput.value = s.phone;
  submitBtn.innerHTML = '✔ Save Changes';
  cancelEditBtn.style.display = 'inline-flex';
  form.scrollIntoView({ behavior: 'smooth', block: 'start' });
}

function openDeleteModal(index) {
  modalOverlay.classList.add('open');
  confirmDeleteBtn.dataset.index = index;
}

function closeDeleteModal() {
  modalOverlay.classList.remove('open');
  confirmDeleteBtn.removeAttribute('data-index');
}

function deleteStudent(index) {
  const i = parseInt(index, 10);
  if (Number.isInteger(i) && i >= 0 && i < students.length) {
    students.splice(i, 1);
    saveStudents();
    renderTable(students);
    updateCount();
    showToast('Student deleted', 'warning');
  }
  closeDeleteModal();
}

function exportCSV() {
  if (!students || students.length === 0) return;
  const headers = ['Name','Email','Department','Phone','EnrolledAt'];
  const rows = students.map(s => [s.name, s.email, s.department, s.phone, s.createdAt]);
  const csv = [headers.join(','), ...rows.map(r => r.map(v => '"' + String(v).replace(/"/g,'""') + '"').join(','))].join('\n');
  const blob = new Blob([csv], { type: 'text/csv;charset=utf-8;' });
  const url = URL.createObjectURL(blob);
  const a = document.createElement('a');
  a.href = url;
  a.download = 'edutrack_students.csv';
  document.body.appendChild(a);
  a.click();
  a.remove();
  URL.revokeObjectURL(url);
}

form.addEventListener('submit', e => {
  e.preventDefault();
  if (!validateForm()) return;
  const data = getFormData();
  if (editIndex >= 0) {
    students[editIndex] = Object.assign({}, students[editIndex], data);
    showToast('Student updated');
  } else {
    students.push(data);
    showToast('Student added');
  }
  saveStudents();
  renderTable(students);
  updateCount();
  resetForm();
});

cancelEditBtn.addEventListener('click', () => resetForm());
confirmDeleteBtn.addEventListener('click', e => deleteStudent(e.target.dataset.index));
cancelDeleteBtn.addEventListener('click', () => closeDeleteModal());
tableBody.addEventListener('click', function (e) {
  const btn = e.target.closest('button[data-index]');
  if (!btn) return;
  const idx = parseInt(btn.dataset.index, 10);
  if (btn.classList.contains('btn-edit')) enterEditMode(idx);
  if (btn.classList.contains('btn-delete')) openDeleteModal(idx);
});
searchInput.addEventListener('input', () => {
  const q = searchInput.value.trim().toLowerCase();
  if (!q) {
    renderTable(students);
    updateCount();
    return;
  }
  const filtered = students.filter(s => s.name.toLowerCase().includes(q) || s.email.toLowerCase().includes(q) || s.department.toLowerCase().includes(q));
  renderTable(filtered);
});
exportBtn.addEventListener('click', exportCSV);

(function init(){
  loadStudents();
  if (!students || students.length === 0) {
    students = [
      { name: 'Arjun Krishnamurthy', email: 'arjun.k@college.edu', department: 'Computer Science & Engineering', phone: '9876543210', createdAt: new Date().toISOString() },
      { name: 'Priya Venkataraman', email: 'priya.v@college.edu', department: 'Electronics & Communication', phone: '8765432109', createdAt: new Date().toISOString() },
      { name: 'Karthik Ramanathan', email: 'karthik.r@college.edu', department: 'Information Technology', phone: '7654321098', createdAt: new Date().toISOString() }
    ];
    saveStudents();
  }
  renderTable(students);
  updateCount();
})();
