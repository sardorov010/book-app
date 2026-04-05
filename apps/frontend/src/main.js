import './main.css'
import * as CONFIG from './CONFIG.js'

const state = {
	category: 0,
	page: 1,
	count: 10,
}
const categories = document.getElementById('categories')
const count = document.getElementById('count')
const LoadMoreBtn = document.getElementById('loadMore')
const booksGrid = document.querySelector('.books-grid')

await loadCategories()
await updateBooks()

categories.onchange = async () => {
	state.page = 1
	state.category = +categories.value
	booksGrid.innerHTML = ""
	await updateBooks()
}

count.onchange = async () => {
	state.page = 1
	state.count = +count.value
	booksGrid.innerHTML = ""
	await updateBooks()
}

LoadMoreBtn.onclick = async () => {
	state.page++
	await updateBooks()
}

async function loadCategories() {
	const res = await fetch(`${CONFIG.API_URL}/categories`)
	const data = await res.json()

	data.forEach(book => {
		const option = document.createElement("option")
		option.value = book.id
		option.textContent = book.name
		categories.appendChild(option)
	})
}

async function updateBooks() {
	LoadMoreBtn.disabled = true

	fakeCards(state.count)

	const books = await getBooks(state)

	removeFakeCards()

	if (books.length === 0 && state.page === 1) {
		booksGrid.innerHTML = `
      <div class="empty-state">
        <span class="icon">📚</span>
        <p>No books found</p>
      </div>`
		return
	}

	books.forEach((book, index) => {
		const card = createBookCard(book, index)
		booksGrid.appendChild(card)
	})

	LoadMoreBtn.disabled = books.length < state.count
}

async function getBooks({ category, page, count }) {
	const query = new URLSearchParams({ category, page, count })
	const response = await fetch(`${CONFIG.API_URL}/books?${query}`)
	return response.json()
}
function createBookCard(book, index) {
  const card = document.createElement("div")
  card.className = "book-card"
  card.style.animationDelay = `${index * 60}ms`

  const isNew = book.id % 5 === 0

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

  // innerHTML += o'rniga alohida div yasaymiz
  const info = document.createElement("div")
  info.className = "book-info"
  info.innerHTML = `
    <div class="book-title">${book.name}</div>
    <div class="book-author">${book.author}</div>
    <div class="book-footer">
      <span class="book-price">$${Number(book.price).toFixed(2)}</span>
      <span class="book-category">${book.category_name}</span>
    </div>
  `

  card.appendChild(coverWrap)
  card.appendChild(info)

  return card
}

function fakeCards(c) {
	for (let i = 0; i < c; i++) {
		const fakeCard = document.createElement("div")
		fakeCard.className = "book-card fake-card"
		fakeCard.innerHTML = `
      <div class="book-cover-wrap">
        <div class="fake fake-cover"></div>
      </div>
      <div class="fake fake-line" style="width:80%"></div>
      <div class="fake fake-line short"></div>
    `
		booksGrid.appendChild(fakeCard)
	}
}

function removeFakeCards() {
	booksGrid.querySelectorAll(".fake-card").forEach(el => el.remove())
}
