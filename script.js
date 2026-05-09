document.addEventListener('DOMContentLoaded', () => {
    const taskForm = document.getElementById('task-form');
    const taskNameInput = document.getElementById('task-name');
    const taskDateInput = document.getElementById('task-date');
    const formAlert = document.getElementById('form-alert');
    const taskList = document.getElementById('task-list');

    let tasks = [];

    function init() {
        loadTasks();
        renderTasks();
    }

    taskForm.addEventListener('submit', (e) => {
        e.preventDefault();
        
        const name = taskNameInput.value.trim();
        const date = taskDateInput.value;

        if (!name || !date) {
            formAlert.classList.remove('hidden');
            return;
        }

        formAlert.classList.add('hidden');
        
        const newTask = {
            id: Date.now().toString(),
            name: name,
            date: date
        };

        tasks.push(newTask);
        saveTasks();
        renderTasks();
        
        taskNameInput.value = '';
        taskDateInput.value = '';
    });

    function saveTasks() {
        localStorage.setItem('studentTasks', JSON.stringify(tasks));
    }

    function loadTasks() {
        const savedTasks = localStorage.getItem('studentTasks');
        if (savedTasks) {
            tasks = JSON.parse(savedTasks);
        }
    }

    function deleteTask(id) {
        tasks = tasks.filter(task => task.id !== id);
        saveTasks(); // Added saving on delete
        renderTasks();
    }

    function renderTasks() {
        taskList.innerHTML = '';
        tasks.forEach(task => {
            const taskEl = document.createElement('div');
            taskEl.className = 'flex justify-between items-center p-3 bg-gray-50 border rounded';
            taskEl.innerHTML = `
                <div>
                    <h4 class="font-medium">${task.name}</h4>
                    <p class="text-sm text-gray-500">${task.date}</p>
                </div>
                <button class="delete-btn text-red-500 text-sm hover:underline" data-id="${task.id}">Delete</button>
            `;
            
            taskEl.querySelector('.delete-btn').addEventListener('click', () => {
                deleteTask(task.id);
            });

            taskList.appendChild(taskEl);
        });
    }

    init();
});
