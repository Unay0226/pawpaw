document.addEventListener("turbo:load", () => {
  const cat = document.getElementById("petCat");
  const heartArea = document.getElementById("heartArea");
  if (!cat || !heartArea) return;

  let strokeCount = 0;

  const spawnHeart = () => {
    const heart = document.createElement("span");
    heart.textContent = "♥️";
    heart.className = "floating-heart";
    // ハートが少しずつランダムな位置に出るようにする
    heart.style.left = `${Math.random() * 30}px`;
    heart.style.top = `${Math.random() * 20}px`;
    heartArea.appendChild(heart);

    // アニメーション終了後に要素を削除
    setTimeout(() => {
      heart.remove();
    }, 1200);
  };

  // マウスでなでたとき（PC）
  cat.addEventListener("mousemove", () => {
    strokeCount++;
    // 15回動くごとに1つハートを出す（頻度調整用）
    if (strokeCount % 15 === 0) {
      spawnHeart();
    }
  });

  // 指でなでたとき（スマホ）
  cat.addEventListener("touchmove", () => {
    strokeCount++;
    if (strokeCount % 10 === 0) {
      spawnHeart();
    }
  });
});