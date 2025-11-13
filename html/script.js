let currentPoints = 0;
let requiredPoints = 1000;

// Gush dadan be payam haye NUI
window.addEventListener('message', function(event) {
    const data = event.data;
    
    if (data.action === 'open') {
        openUI(data.points, data.required, data.progress);
    } else if (data.action === 'update') {
        updateProgress(data.points, data.required, data.progress);
    }
});

// Baz kardan UI
function openUI(points, required, progress) {
    currentPoints = points || 0;
    requiredPoints = required || 1000;
    
    const container = document.getElementById('battlepass-container');
    container.classList.remove('hidden');
    
    updateProgress(points, required, progress);
}

// Bastan UI
function closeUI() {
    const container = document.getElementById('battlepass-container');
    container.classList.add('hidden');
    
    fetch(`https://${GetParentResourceName()}/close`, {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify({})
    });
}

// Be rooz resani pishraft
function updateProgress(points, required, progress) {
    currentPoints = points || 0;
    requiredPoints = required || 1000;
    const progressPercent = progress || (currentPoints / requiredPoints) * 100;
    
    // Be rooz resani matn emtiaz
    document.getElementById('points-text').textContent = `${currentPoints} / ${requiredPoints}`;
    document.getElementById('progress-percent').textContent = `${Math.round(progressPercent)}%`;
    
    // Be rooz resani navar pishraft
    const progressBar = document.getElementById('progress-bar');
    progressBar.style.width = `${progressPercent}%`;
    
    if (progressPercent >= 100) {
        progressBar.classList.add('animating');
    } else {
        progressBar.classList.remove('animating');
    }
    
    // Be rooz resani dokme daryaft jaeize
    const claimBtn = document.getElementById('claim-btn');
    const rewardStatus = document.getElementById('reward-status');
    
    if (progressPercent >= 100) {
        claimBtn.disabled = false;
        rewardStatus.innerHTML = '<p style="color: #00ff88;">✅ Battle Pass shoma takmil shod! Mitavanid jaeize ra daryaft konid.</p>';
    } else {
        claimBtn.disabled = true;
        const remaining = requiredPoints - currentPoints;
        rewardStatus.innerHTML = `<p>Baraye daryaft jaeize, ${remaining} emtiaz digar niaz darid.</p>`;
    }
}

// Daryaft jaeize
function claimReward() {
    fetch(`https://${GetParentResourceName()}/claimReward`, {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify({})
    });
    
    const claimBtn = document.getElementById('claim-btn');
    claimBtn.disabled = true;
    claimBtn.textContent = 'Dar hale daryaft...';
}

// Bastan ba ESC
document.addEventListener('keydown', function(event) {
    if (event.key === 'Escape') {
        closeUI();
    }
});

// Daryaft name manba
function GetParentResourceName() {
    return 'onyxpass';
}

