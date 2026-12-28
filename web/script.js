document.addEventListener('DOMContentLoaded', () => {
    const hoursFace = document.querySelector('.clock-face.hours');
    const minutesFace = document.querySelector('.clock-face.minutes');
    const secondsFace = document.querySelector('.clock-face.seconds');
    const digitalTime = document.querySelector('.digital-time');

    // 時間の文字盤を作成
    for (let i = 1; i <= 12; i++) {
        const number = document.createElement('div');
        number.className = 'number hours';
        number.textContent = i;
        number.style.transform = `rotate(${i * 30}deg)`;
        hoursFace.appendChild(number);
    }

    // 分の文字盤を作成
    for (let i = 0; i < 60; i += 5) {
        const number = document.createElement('div');
        number.className = 'number minutes';
        number.textContent = i;
        number.style.transform = `rotate(${i * 6}deg)`;
        minutesFace.appendChild(number);
    }

    // 秒の文字盤を作成
    for (let i = 0; i < 60; i += 5) {
        const number = document.createElement('div');
        number.className = 'number seconds';
        number.textContent = i;
        number.style.transform = `rotate(${i * 6}deg)`;
        secondsFace.appendChild(number);
    }

    // 文字盤の回転を更新
    function updateClockFaces() {
        const now = new Date();
        const hours = now.getHours();
        const minutes = now.getMinutes();
        const seconds = now.getSeconds();
        const milliseconds = now.getMilliseconds();

        // 時間の回転角度を計算（12時間で360度）
        // 分と秒も考慮して滑らかに回転
        const hoursRotation = ((hours % 12) * 30) + (minutes * 0.5) + (seconds * (0.5/60));

        // 分の回転角度を計算（60分で360度）
        // 秒も考慮して滑らかに回転
        const minutesRotation = (minutes * 6) + (seconds * 0.1);

        // 秒の回転角度を計算（60秒で360度）
        // ミリ秒も考慮して滑らかに回転
        const secondsRotation = (seconds * 6) + (milliseconds * 0.006);

        // 各文字盤の回転を設定
        hoursFace.style.transform = `rotate(${-hoursRotation}deg)`;
        minutesFace.style.transform = `rotate(${-minutesRotation}deg)`;
        secondsFace.style.transform = `rotate(${-secondsRotation}deg)`;

        // デジタル時間も更新
        digitalTime.textContent = `${String(hours).padStart(2, '0')}:${String(minutes).padStart(2, '0')}:${String(seconds).padStart(2, '0')}`;
    }

    // 初期更新
    updateClockFaces();

    // アニメーションフレームを使用して滑らかに更新
    function animate() {
        updateClockFaces();
        requestAnimationFrame(animate);
    }

    animate();
});
