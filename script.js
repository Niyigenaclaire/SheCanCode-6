document.addEventListener('DOMContentLoaded', () => {
    const taskForm = document.getElementById('task-form');
    const taskNameInput = document.getElementById('task-name');
    const taskDateInput = document.getElementById('task-date');
    const formAlert = document.getElementById('form-alert');

    taskForm.addEventListener('submit', (e) => {
        e.preventDefault();
        
        const name = taskNameInput.value.trim();
        const date = taskDateInput.value;

        if (!name || !date) {
            formAlert.classList.remove('hidden');
            return;
        }

        formAlert.classList.add('hidden');
        console.log('Valid Input:', name, date);
        
        // Reset Inputs
        taskNameInput.value = '';
        taskDateInput.value = '';
    });
});
