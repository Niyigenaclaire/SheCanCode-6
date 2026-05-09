document.addEventListener('DOMContentLoaded', () => {
    const taskForm = document.getElementById('task-form');
    const taskNameInput = document.getElementById('task-name');
    const taskDateInput = document.getElementById('task-date');
    const taskList = document.getElementById('task-list');
    const emptyState = document.getElementById('empty-state');
    const formAlert = document.getElementById('form-alert');
    const taskCount = document.getElementById('task-count');

    let tasks = [];

    function init() {
        loadTasks();
        renderTasks();
        taskForm.addEventListener('submit', handleAddTask);
    }

    function handleAddTask(e) {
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
        taskNameInput.focus();
    }

    function deleteTask(id) {
        tasks = tasks.filter(task => task.id !== id);
        saveTasks();
        renderTasks();
    }

    function saveTasks() {
        localStorage.setItem('studentTasks', JSON.stringify(tasks));
    }

    function loadTasks() {
        const savedTasks = localStorage.getItem('studentTasks');
        if (savedTasks) {
            tasks = JSON.parse(savedTasks);
        }
    }

    function formatDate(dateString) {
        const options = { weekday: 'short', year: 'numeric', month: 'short', day: 'numeric' };
        const date = new Date(dateString);
        date.setMinutes(date.getMinutes() + date.getTimezoneOffset());
        return date.toLocaleDateString('en-US', options);
    }

    function renderTasks() {
        taskCount.textContent = `${tasks.length} Task${tasks.length !== 1 ? 's' : ''}`;

        if (tasks.length === 0) {
            emptyState.classList.remove('hidden');
            taskList.classList.add('hidden');
            taskList.innerHTML = '';
            return;
        }

        emptyState.classList.add('hidden');
        taskList.classList.remove('hidden');
        taskList.innerHTML = '';

        const sortedTasks = [...tasks].sort((a, b) => new Date(a.date) - new Date(b.date));

        sortedTasks.forEach(task => {
            const taskEl = document.createElement('div');
            taskEl.className = 'group flex flex-col sm:flex-row justify-between items-start sm:items-center bg-white p-4 rounded-xl border border-gray-100 shadow-sm hover:shadow-md transition-all duration-200 fade-in';
            
            const today = new Date();
            today.setHours(0,0,0,0);
            const dueDate = new Date(task.date);
            dueDate.setMinutes(dueDate.getMinutes() + dueDate.getTimezoneOffset());
            dueDate.setHours(0,0,0,0);
            
            let dateColorClass = 'text-gray-500';
            let dateBgClass = 'bg-gray-50';
            
            if (dueDate < today) {
                dateColorClass = 'text-red-600 font-medium';
                dateBgClass = 'bg-red-50 border-red-100';
            } else if (dueDate.getTime() === today.getTime()) {
                dateColorClass = 'text-amber-600 font-medium';
                dateBgClass = 'bg-amber-50 border-amber-100';
            } else {
                dateColorClass = 'text-primary font-medium';
                dateBgClass = 'bg-indigo-50 border-indigo-50';
            }

            taskEl.innerHTML = `
                <div class="flex-1 min-w-0 pr-4 mb-3 sm:mb-0">
                    <h3 class="text-lg font-semibold text-gray-800 truncate" title="${task.name}">${task.name}</h3>
                    <div class="flex items-center mt-1">
                        <span class="inline-flex items-center px-2.5 py-0.5 rounded-md text-xs border ${dateBgClass} ${dateColorClass}">
                            <svg xmlns="http://www.w3.org/2000/svg" class="h-3.5 w-3.5 mr-1" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
                            </svg>
                            ${formatDate(task.date)}
                        </span>
                    </div>
                </div>
                <button class="delete-btn flex-shrink-0 bg-white border border-gray-200 text-gray-400 hover:text-red-500 hover:border-red-200 hover:bg-red-50 rounded-lg p-2 transition-colors duration-200 focus:outline-none focus:ring-2 focus:ring-red-500 focus:ring-offset-1" data-id="${task.id}" aria-label="Delete task">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
                    </svg>
                </button>
            `;

            const deleteBtn = taskEl.querySelector('.delete-btn');
            deleteBtn.addEventListener('click', () => {
                taskEl.style.transform = 'scale(0.95)';
                taskEl.style.opacity = '0';
                setTimeout(() => {
                    deleteTask(task.id);
                }, 200);
            });

            taskList.appendChild(taskEl);
        });
    }

    init();
});
