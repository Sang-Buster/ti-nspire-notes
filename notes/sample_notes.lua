-- Sample notes viewer for TI-Nspire CX (demo content you can replace)
-- Controls: Up/Down = pages; n/p = next/prev; g/e = first/last

platform.apiLevel = '2.0'

local TITLE = "Sample Notes"
local pages = {}

local function add_page(lines)
  pages[#pages + 1] = lines
end

-- ---- Problem 1 ----
add_page({
  "PROBLEM 1 — Multiclass logistic",
  "10 possible classes",
  "",
  "(a) Strategy: one-vs-rest / OvA",
  "For each class k:",
  "1) Relabel: class k -> 1, others -> 0",
  "2) Fit a binary logistic model",
  "3) For new x, evaluate all 10",
  "4) Predict argmax_k h_k(x)",
  "",
  "yhat = argmax_k h_k(x)",
})

add_page({
  "P1 (b) Number of classifiers",
  "",
  "Fit ONE classifier per class:",
  "",
  "    10 logistic-regression",
  "       classifiers",
  "",
  "Each has its own beta^(k).",
})

add_page({
  "P1 (c) Class probabilities",
  "",
  "For each class k:",
  "  h_k(x) = sigmoid(x^T beta^(k))",
  "         = 1/(1+e^{-x^T beta^(k)})",
  "",
  "h_k(x) ~ P(Y=k | x)",
  "",
  "Independent fits => probs may",
  "NOT sum to 1. Normalize if needed:",
  "",
  "  p_k = h_k(x) / sum_j h_j(x)",
  "",
  "Prediction still: argmax h_k(x)",
})

add_page({
  "P1 (d) NaN cost — causes",
  "",
  "Usually sigmoid hits exactly 0/1",
  "so log(0) appears.",
  "",
  "Common causes:",
  "- Features not standardized",
  "- Learning rate alpha too large",
  "- Initial weights too large",
  "- Missing / infinite values",
  "- A constant feature",
  "- Near-perfect separability",
})

add_page({
  "P1 (d) NaN cost — fixes",
  "",
  "1) Standardize features (train)",
  "2) Decrease learning rate",
  "3) Start beta=0 or small values",
  "4) Numerically stable cost",
  "5) Clip probs to [eps, 1-eps]",
  "6) Check miss/inf/constant feats",
  "7) Ridge or lasso regularization",
  "8) Early stopping",
  "9) Refit only the failed classifier",
})

add_page({
  "P1 (d) Good weights look like",
  "",
  "- Cost decreases smoothly",
  "- Final cost < log(2) ~ 0.693",
  "  (better than coin-flip)",
  "- Gradient norm -> 0",
  "- Finite coefficients",
  "- Good validation performance",
  "- Train ~ validation results",
  "- Probs not all 0, 1, or 0.5",
})

-- ---- Problem 2 ----
add_page({
  "PROBLEM 2 — MARS rover anomaly",
  "",
  "n=2000, 4 features:",
  "1) Grain complexion",
  "2) Grain size",
  "3) X-coordinate",
  "4) Y-coordinate",
  "",
  "Y: 1=anomaly, 0=none",
  "Train: first 1000 | Test: last 1000",
  "",
  "Degree-1 model:",
  "X_i=[1,x1,x2,x3,x4]^T",
  "beta=[b0,b1,b2,b3,b4]^T",
})

add_page({
  "P2 (a) Linear instead of logistic?",
  "",
  "YES, but NOT recommended.",
  "",
  "Treat 0/1 as numbers; OLS:",
  "  beta = (X^T X)^{-1} X^T y",
  "Predict anomaly if x^T beta >= 0.5",
  "",
  "Why logistic is better:",
  "- LinReg can give <0 or >1",
  "- Not valid probabilities",
  "- Extremes shift the boundary",
  "- Non-constant variance",
  "- Errors not normal",
  "- SE != Bernoulli likelihood",
  "- No odds-ratio interpretation",
})

add_page({
  "P2 (b) Min cost = max likelihood",
  "",
  "P(label | x) for obs i:",
  "  h_i^{y_i} (1-h_i)^{1-y_i}",
  "",
  "Likelihood (indep. obs):",
  "  L(beta)=prod_i that quantity",
  "",
  "log L = sum [ y log h",
  "            +(1-y) log(1-h) ]",
  "",
  "log increasing => max L <=> max logL",
  "",
  "Cost J = - (1/n) * log L",
  "",
  "=> minimizing J <=> maximizing L",
})

add_page({
  "P2 (c) Improve if bad performance",
  "",
  "Diagnose: underfit / overfit / opt",
  "",
  "Underfitting:",
  "- Poly / interaction features",
  "- x3^2, x4^2, x3*x4",
  "- Grain x location interactions",
  "- More informative features",
  "(anomalies may be localized)",
  "",
  "Overfitting:",
  "- Fewer features / lower degree",
  "- Ridge/lasso, early stop",
  "- More training data",
})

add_page({
  "P2 (c) cont. — optimization & eval",
  "",
  "Optimization issues:",
  "- Standardize features",
  "- Tune alpha / iterations",
  "- Start beta=0; check cost curve",
  "",
  "Better metrics (rare anomalies):",
  "Sensitivity, Precision, Spec,",
  "ROC, AUC — not just accuracy.",
  "",
  "Threshold need NOT be 0.5;",
  "choose by cost of miss vs alarm.",
  "Class weights / resampling help.",
})

add_page({
  "P2 (d1) High acc + high FP/FN?",
  "",
  "    FALSE",
  "",
  "Accuracy=(TP+TN)/N = 1-(FP+FN)/N",
  "",
  "High accuracy => FP and FN tend",
  "to be LOW.",
  "",
  "Good model: high accuracy,",
  "LOW FPR, LOW FNR.",
})

add_page({
  "P2 (d2) Sens. > Spec. for rover?",
  "",
  "    TRUE (if misses cost more)",
  "",
  "Sensitivity = TP/(TP+FN)",
  "= fraction of anomalies found",
  "",
  "False negative = missed anomaly,",
  "often more costly than a false",
  "alarm. Prioritize sensitivity,",
  "but still watch specificity if",
  "false alarms are expensive.",
})

add_page({
  "P2 (d3) FPR formula",
  "",
  "    TRUE",
  "",
  "FPR = FP / (TN + FP)",
  "",
  "= fraction of normals called",
  "anomalous.",
  "",
  "Also: FPR = 1 - Specificity",
})

add_page({
  "P2 (d4) Less complexity => less",
  "         training error?",
  "",
  "    FALSE",
  "",
  "Lower complexity usually keeps",
  "or RAISES training error (fewer",
  "functions available).",
  "",
  "Higher complexity usually lowers",
  "train error, may raise test error",
  "(overfitting).",
})

add_page({
  "P2 (d5) Metric definitions",
  "",
  "N = TP+FP+FN+TN",
  "",
  "Accuracy=(TP+TN)/N     LARGE",
  "ClassErr=(FP+FN)/N     SMALL",
  "Sens/Recall=TP/(TP+FN) LARGE",
  "Specificity=TN/(TN+FP) LARGE",
  "FPR=FP/(FP+TN)         SMALL",
  "Precision=TP/(TP+FP)   LARGE",
  "",
  "Rover: prioritize sensitivity.",
})

local page = 1
local W, H = 318, 212

local function draw()
  platform.window:invalidate()
end

function on.paint(gc)
  gc:setColorRGB(255, 255, 255)
  gc:fillRect(0, 0, W + 2, H + 30)
  gc:setColorRGB(20, 20, 20)
  gc:setFont("sansserif", "b", 9)
  gc:drawString(TITLE, 4, 2, "top")
  gc:setFont("sansserif", "r", 8)
  local label = string.format("p %d/%d   [up/down]", page, #pages)
  gc:drawString(label, W - gc:getStringWidth(label) - 4, 2, "top")
  gc:drawLine(2, 16, W, 16)

  local lines = pages[page]
  local y = 20
  gc:setFont("sansserif", "r", 9)
  for i = 1, #lines do
    gc:drawString(lines[i], 4, y, "top")
    y = y + 12
  end
end

local function next_page()
  if page < #pages then
    page = page + 1
    draw()
  end
end

local function prev_page()
  if page > 1 then
    page = page - 1
    draw()
  end
end

function on.arrowKey(key)
  if key == "up" or key == "left" then
    prev_page()
  elseif key == "down" or key == "right" then
    next_page()
  end
end

function on.enterKey()
  next_page()
end

function on.escapeKey()
  -- stay; Esc alone does not quit Lua apps cleanly on all OS versions
end

function on.charIn(ch)
  if ch == "n" or ch == " " then
    next_page()
  elseif ch == "p" or ch == "b" then
    prev_page()
  elseif ch == "g" then
    page = 1
    draw()
  elseif ch == "e" then
    page = #pages
    draw()
  end
end

function on.resize()
  draw()
end
