import "./main.css"
import * as CONFIG from "./CONFIG"

// ---- STATE ----
const state = {
    category: 0,
    page: 1,
    count: 10,
}

// ---- DOM ----
const categoriesEl = document.getElementById("categories")
const countEl = document.getElementById("count")
const loadMoreBtn = document.getElementById("loadMore")
const booksGrid = document.querySelector(".books-grid")

// ---- INIT ----
await loadCategories()
await updateBooks()

// ---- EVENTS ----
categoriesEl.onchange = async () => {
    state.page = 1
    state.category = +categoriesEl.value
    booksGrid.innerHTML = ""
    await updateBooks()
}

countEl.onchange = async () => {
    state.page = 1
    state.count = +countEl.value
    booksGrid.innerHTML = ""
    await updateBooks()
}

loadMoreBtn.onclick = async () => {
    state.page++
    await updateBooks()
}

// ---- FUNCTIONS ----
async function loadCategories() {
    const res = await fetch(`${CONFIG.API_URL}/categories`)
    const data = await res.json()

    data.forEach(cat => {
        const opt = document.createElement("option")
        opt.value = cat.id
        opt.textContent = cat.name
        categoriesEl.appendChild(opt)
    })
}

async function updateBooks() {
    loadMoreBtn.disabled = true
    showSkeletons(state.count)

    const books = await getBooks(state)

    removeSkeletons()

    if (books.length === 0 && state.page === 1) {
        booksGrid.innerHTML = `
      <div class="empty-state">
        <span class="icon">📚</span>
        <p>No books found</p>
      </div>`
        return
    }

    books.forEach((book, i) => {
        const card = createCard(book, i)
        booksGrid.appendChild(card)
    })

    // Hide load more if fewer results than count
    loadMoreBtn.disabled = books.length < state.count
}

async function getBooks({ category, page, count }) {
    const query = new URLSearchParams({ category, page, count })
    const res = await fetch(`${CONFIG.API_URL}/books?${query}`)
    return res.json()
}

function createCard(book, index) {
  const card = document.createElement("div")
  card.className = "book-card"
  card.style.animationDelay = `${index * 60}ms`

  const isNew = book.id % 5 === 0

  // avval cover wrap yasaymiz
  const coverWrap = document.createElement("div")
  coverWrap.className = "book-cover-wrap"

  const img = document.createElement("img")
  img.src = book.cover_url
  img.alt = book.name
  img.style.width = "100%"
  img.style.height = "100%"
  img.style.objectFit = "cover"
  img.style.display = "block"

  coverWrap.appendChild(img)

  if (isNew) {
    const badge = document.createElement("span")
    badge.className = "book-badge"
    badge.textContent = "New"
    coverWrap.appendChild(badge)
  }

  card.appendChild(coverWrap)
  card.innerHTML += `
    <div class="book-info">
      <div class="book-title">${book.name}</div>
      <div class="book-author">${book.author}</div>
      <div class="book-footer">
        <span class="book-price">$${Number(book.price).toFixed(2)}</span>
        <span class="book-category">${book.category_name}</span>
      </div>
    </div>
  `

  return card
}

function showSkeletons(n) {
    for (let i = 0; i < n; i++) {
        const sk = document.createElement("div")
        sk.className = "book-card skeleton-card"
        sk.innerHTML = `
      <div class="book-cover-wrap">
        <div class="skeleton skeleton-cover"></div>
      </div>
      <div class="skeleton skeleton-line" style="width:80%"></div>
      <div class="skeleton skeleton-line short"></div>
    `
        booksGrid.appendChild(sk)
    }
}

function removeSkeletons() {
    booksGrid.querySelectorAll(".skeleton-card").forEach(el => el.remove())
}