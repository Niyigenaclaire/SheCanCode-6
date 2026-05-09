git init
git config core.autocrlf false

function Write-File {
    param([string]$File, [string]$Content)
    Set-Content -Path $File -Value $Content -Encoding UTF8
}

Write-File "index.html" @'
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Task Tracker</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 text-gray-800 font-sans">
</body>
</html>
'@
Write-File "script.js" "// JavaScript Logic"

git add .
git commit -m "Initialize repository and setup basic HTML structure."

Write-File "index.html" @'
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Task Tracker</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 text-gray-800 font-sans">
    <nav class="bg-indigo-600 text-white shadow-md">
        <div class="max-w-6xl mx-auto px-4 py-4 flex justify-between items-center">
            <h1 class="text-xl font-bold">Trackr</h1>
        </div>
    </nav>
    <header class="py-12 text-center px-4">
        <h2 class="text-3xl font-bold mb-2">Student Task Tracker</h2>
        <p class="text-gray-600">Manage your assignments efficiently.</p>
    </header>
</body>
</html>
'@

git add .
git commit -m "Build responsive Navbar and Hero section."

Write-File "index.html" @'
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Task Tracker</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="script.js" defer></script>
</head>
<body class="bg-gray-50 text-gray-800 font-sans">
    <nav class="bg-indigo-600 text-white shadow-md">
        <div class="max-w-6xl mx-auto px-4 py-4 flex justify-between items-center">
            <h1 class="text-xl font-bold">Trackr</h1>
        </div>
    </nav>
    <header class="py-12 text-center px-4">
        <h2 class="text-3xl font-bold mb-2">Student Task Tracker</h2>
        <p class="text-gray-600">Manage your assignments efficiently.</p>
    </header>

    <main class="max-w-6xl mx-auto px-4 pb-20 grid grid-cols-1 md:grid-cols-2 gap-8">
        <section class="bg-white p-6 rounded-lg shadow">
            <h3 class="text-lg font-semibold mb-4">New Task</h3>
            <form id="task-form" class="space-y-4">
                <div id="form-alert" class="hidden text-red-500 text-sm mb-2">Please fill out all fields.</div>
                <div>
                    <label class="block text-sm mb-1">Task Name</label>
                    <input type="text" id="task-name" class="w-full border rounded p-2" placeholder="Task name">
                </div>
                <div>
                    <label class="block text-sm mb-1">Due Date</label>
                    <input type="date" id="task-date" class="w-full border rounded p-2">
                </div>
                <button type="submit" class="w-full bg-indigo-600 text-white rounded p-2">Add Task</button>
            </form>
        </section>

        <section class="bg-white p-6 rounded-lg shadow">
            <h3 class="text-lg font-semibold mb-4">Your Tasks</h3>
            <div id="task-list" class="space-y-3">
                <!-- Tasks will appear here -->
            </div>
        </section>
    </main>
</body>
</html>
'@

git add .
git commit -m "Design the Task Form (with text and date inputs) and Display Area using Tailwind."

Write-File "script.js" @'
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
'@

git add .
git commit -m "Implement JS to capture form input and handle text/date validation."

Write-File "script.js" @'
document.addEventListener('DOMContentLoaded', () => {
    const taskForm = document.getElementById('task-form');
    const taskNameInput = document.getElementById('task-name');
    const taskDateInput = document.getElementById('task-date');
    const formAlert = document.getElementById('form-alert');
    const taskList = document.getElementById('task-list');

    let tasks = [];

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
        renderTasks();
        
        taskNameInput.value = '';
        taskDateInput.value = '';
    });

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
            `;
            taskList.appendChild(taskEl);
        });
    }
});
'@

git add .
git commit -m "Add JS logic to dynamically display new tasks with their dates on the UI."

Write-File "script.js" @'
document.addEventListener('DOMContentLoaded', () => {
    const taskForm = document.getElementById('task-form');
    const taskNameInput = document.getElementById('task-name');
    const taskDateInput = document.getElementById('task-date');
    const formAlert = document.getElementById('form-alert');
    const taskList = document.getElementById('task-list');

    let tasks = [];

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
        renderTasks();
        
        taskNameInput.value = '';
        taskDateInput.value = '';
    });

    function deleteTask(id) {
        tasks = tasks.filter(task => task.id !== id);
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
                <button class="delete-btn text-red-500 text-sm" data-id="${task.id}">Delete</button>
            `;
            
            taskEl.querySelector('.delete-btn').addEventListener('click', () => {
                deleteTask(task.id);
            });

            taskList.appendChild(taskEl);
        });
    }
});
'@

git add .
git commit -m "Implement delete functionality for individual tasks."

Write-File "script.js" @'
document.addEventListener('DOMContentLoaded', () => {
    const taskForm = document.getElementById('task-form');
    const taskNameInput = document.getElementById('task-name');
    const taskDateInput = document.getElementById('task-date');
    const formAlert = document.getElementById('form-alert');
    const taskList = document.getElementById('task-list');

    let tasks = [];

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

    function deleteTask(id) {
        tasks = tasks.filter(task => task.id !== id);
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
                <button class="delete-btn text-red-500 text-sm" data-id="${task.id}">Delete</button>
            `;
            
            taskEl.querySelector('.delete-btn').addEventListener('click', () => {
                deleteTask(task.id);
            });

            taskList.appendChild(taskEl);
        });
    }
});
'@

git add .
git commit -m "Integrate Local Storage to save new tasks."

Write-File "script.js" @'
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
                <button class="delete-btn text-red-500 text-sm" data-id="${task.id}">Delete</button>
            `;
            
            taskEl.querySelector('.delete-btn').addEventListener('click', () => {
                deleteTask(task.id);
            });

            taskList.appendChild(taskEl);
        });
    }

    init();
});
'@

git add .
git commit -m "Update logic to load saved tasks upon page refresh."

Write-File "script.js" @'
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
'@

git add .
git commit -m "Refactor code and update Local Storage on task deletion."

Write-File "index.html" @'
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Task Tracker</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    fontFamily: {
                        sans: ['Outfit', 'sans-serif'],
                    },
                    colors: {
                        primary: '#4f46e5',
                        secondary: '#ec4899',
                    }
                }
            }
        }
    </script>
    <style>
        .fade-in { animation: fadeIn 0.3s ease-in-out; }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .glass-panel {
            background: rgba(255, 255, 255, 0.7);
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.5);
        }
    </style>
    <script src="script.js" defer></script>
</head>
<body class="bg-gradient-to-br from-indigo-50 via-purple-50 to-pink-50 min-h-screen antialiased text-gray-800 relative overflow-x-hidden">
    <div class="absolute top-0 left-0 w-full h-full overflow-hidden -z-10 pointer-events-none">
        <div class="absolute top-[-10%] left-[-10%] w-[40%] h-[40%] rounded-full bg-indigo-300/20 blur-3xl"></div>
        <div class="absolute bottom-[-10%] right-[-10%] w-[40%] h-[40%] rounded-full bg-pink-300/20 blur-3xl"></div>
    </div>

    <nav class="w-full glass-panel sticky top-0 z-50 border-b border-white/40 shadow-sm">
        <div class="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="flex justify-between items-center h-16">
                <div class="flex items-center gap-2">
                    <div class="w-8 h-8 rounded-lg bg-gradient-to-tr from-primary to-secondary flex items-center justify-center text-white font-bold text-xl shadow-md">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" viewBox="0 0 20 20" fill="currentColor">
                            <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd" />
                        </svg>
                    </div>
                    <span class="font-bold text-xl tracking-tight bg-clip-text text-transparent bg-gradient-to-r from-primary to-secondary">Trackr</span>
                </div>
                <div class="hidden sm:block text-sm font-medium text-gray-500">Student Dashboard</div>
            </div>
        </div>
    </nav>

    <header class="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8 pt-16 pb-12 text-center">
        <h1 class="text-4xl md:text-5xl lg:text-6xl font-extrabold tracking-tight text-gray-900 mb-4">
            Master Your <span class="bg-clip-text text-transparent bg-gradient-to-r from-primary to-secondary">Schedule</span>
        </h1>
        <p class="mt-4 max-w-2xl text-lg md:text-xl text-gray-600 mx-auto">
            Stay on top of your assignments and exams. A beautifully simple task tracker designed for students.
        </p>
    </header>

    <main class="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8 pb-20">
        <div class="grid grid-cols-1 lg:grid-cols-12 gap-8 items-start">
            <section class="lg:col-span-4 lg:sticky lg:top-24">
                <div class="glass-panel rounded-2xl shadow-xl p-6 md:p-8 border border-white/60">
                    <h2 class="text-2xl font-bold mb-6 flex items-center gap-2">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6 text-primary" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                          <path stroke-linecap="round" stroke-linejoin="round" d="M12 4v16m8-8H4" />
                        </svg>
                        New Task
                    </h2>
                    
                    <form id="task-form" class="space-y-5">
                        <div id="form-alert" class="hidden bg-red-50 border-l-4 border-red-500 p-4 rounded-md fade-in">
                            <div class="flex">
                                <div class="ml-3"><p class="text-sm text-red-700">Please fill out all fields.</p></div>
                            </div>
                        </div>

                        <div>
                            <label for="task-name" class="block text-sm font-medium text-gray-700 mb-1">What needs to be done?</label>
                            <input type="text" id="task-name" placeholder="e.g., Complete Math Assignment" 
                                class="w-full px-4 py-3 rounded-xl border border-gray-200 focus:ring-2 focus:ring-primary focus:border-primary transition-all duration-200 bg-white/50 backdrop-blur-sm outline-none shadow-sm placeholder-gray-400">
                        </div>
                        
                        <div>
                            <label for="task-date" class="block text-sm font-medium text-gray-700 mb-1">Due Date</label>
                            <input type="date" id="task-date" 
                                class="w-full px-4 py-3 rounded-xl border border-gray-200 focus:ring-2 focus:ring-primary focus:border-primary transition-all duration-200 bg-white/50 backdrop-blur-sm outline-none shadow-sm text-gray-700">
                        </div>
                        
                        <button type="submit" 
                            class="w-full py-3 px-4 bg-gradient-to-r from-primary to-secondary hover:from-indigo-700 hover:to-pink-600 text-white font-semibold rounded-xl shadow-lg shadow-indigo-200 transform transition-all duration-200 hover:-translate-y-1 active:translate-y-0 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-primary flex justify-center items-center gap-2">
                            <span>Add Task</span>
                            <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" viewBox="0 0 20 20" fill="currentColor">
                                <path fill-rule="evenodd" d="M10 3a1 1 0 011 1v5h5a1 1 0 110 2h-5v5a1 1 0 11-2 0v-5H4a1 1 0 110-2h5V4a1 1 0 011-1z" clip-rule="evenodd" />
                            </svg>
                        </button>
                    </form>
                </div>
            </section>

            <section class="lg:col-span-8">
                <div class="glass-panel rounded-2xl shadow-xl p-6 md:p-8 border border-white/60 min-h-[400px]">
                    <div class="flex justify-between items-end mb-6 border-b border-gray-100 pb-4">
                        <h2 class="text-2xl font-bold flex items-center gap-2">
                            <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6 text-secondary" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                                <path stroke-linecap="round" stroke-linejoin="round" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2" />
                            </svg>
                            Your Tasks
                        </h2>
                        <span id="task-count" class="text-sm font-medium bg-gray-100 text-gray-600 py-1 px-3 rounded-full">0 Tasks</span>
                    </div>

                    <div id="empty-state" class="text-center py-16 px-4 fade-in">
                        <div class="inline-flex items-center justify-center w-16 h-16 rounded-full bg-indigo-50 mb-4 text-indigo-300">
                            <svg xmlns="http://www.w3.org/2000/svg" class="h-8 w-8" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                                <path stroke-linecap="round" stroke-linejoin="round" d="M5 8h14M5 8a2 2 0 110-4h14a2 2 0 110 4M5 8v10a2 2 0 002 2h10a2 2 0 002-2V8m-9 4h4" />
                            </svg>
                        </div>
                        <h3 class="text-lg font-medium text-gray-900 mb-1">No tasks yet</h3>
                        <p class="text-gray-500">Add a task using the form to get started.</p>
                    </div>

                    <div id="task-list" class="space-y-4 hidden"></div>
                </div>
            </section>
        </div>
    </main>
</body>
</html>
'@

Write-File "script.js" @'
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
'@

git add .
git commit -m "Final polish for responsive design and UI hover states."
