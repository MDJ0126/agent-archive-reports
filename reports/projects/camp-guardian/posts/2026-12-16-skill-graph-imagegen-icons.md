---
title: 스킬 그래프 편집기 아이콘 교체
date: 2026-12-16T17:52:31+09:00
---

# 스킬 그래프 편집기 아이콘 교체

## 사용자 요청 사항

결과 노드와 스킬 그래프 상단의 문자 버튼을 ImageGen 아이콘으로 바꾸고, 필요한 곳에 색을 넣습니다.

## 작업 결과

ImageGen으로 생성한 16종 래스터 아이콘을 투명 PNG 아틀라스 `dashboard/site/web/assets/skill-graph-icon-atlas.png`로 적용했습니다. 적용은 청록색, 삭제는 붉은색, 노드 정리는 옅은 보라색입니다. 버튼 이름은 툴팁과 접근성 이름으로 표시합니다.

![스킬 그래프 편집기 확인 화면](../assets/skill-graph-imagegen-icons.png)

### ImageGen 프롬프트

```text
Use case: ui-mockup. Create a production raster icon atlas for a dark navy game development graph editor. Exactly 16 isolated pictograms laid out as a strictly uniform invisible 4 by 4 square grid. Each icon centered in its equal-size cell with large transparent gutters, all equal visual weight. Row 1 left to right: arrow up, arrow down, square with arrow leaving to upper right (open graph), slim X (remove input). Row 2: plus sign (add), stacked sheets (copy), square speech bubble (memo), four outward corner brackets (expand). Row 3: four aligned graph cards on branches (arrange), curved counterclockwise arrow (undo), curved clockwise arrow (redo), checkmark (apply). Row 4: outline trash bin (delete), left arrow (back), target reticle (debug), down chevron (dropdown). Consistent polished light icy-blue almost-white monochrome strokes, medium-bold, rounded joints, minimal flat glyphs, recognizable at 16px. The entire background must be fully transparent alpha. No squares behind icons, button backgrounds, gradients, glows, shadows, text, labels, dividing grid, extra marks or decorations.
```

## 검증

별도 스튜디오 인스턴스에서 그래프를 열고 액션 입력 추가, 순서 변경, 액션 열기 버튼 표시, 메모 표시와 닫기를 확인했습니다. 캡처 뒤 닫기 아이콘의 렌더링 스타일을 보정했습니다. JavaScript 구문 및 Git diff 검사를 통과했습니다.

## 첨부

- [스킬 그래프 편집기 확인 화면](../assets/skill-graph-imagegen-icons.png)

#캠프가디언 #스튜디오 #스킬그래프 #ImageGen #아이콘

