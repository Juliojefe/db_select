import express from 'express';
import mysql from 'mysql2/promise';

const app = express();

app.set('view engine', 'ejs');
app.use(express.static('public'));

//for Express to get values using POST method
app.use(express.urlencoded({extended:true}));

//setting up database connection pool
const pool = mysql.createPool({
    host: "w1h4cr5sb73o944p.cbetxkdyhwsb.us-east-1.rds.amazonaws.com",
    user: "bp1t2waqynoo300o",
    password: "xhvh50l86emzmr72",
    database: "zutb6skwh6b157ly",
    connectionLimit: 10,
    waitForConnections: true
});
const conn = await pool.getConnection();

//routes
app.get('/all-quotes-alphabetical', async (req, res) => {
    let sql = "SELECT quoteId, quote, likes FROM quotes ORDER BY quote ASC";
    const [rows] = await conn.query(sql);
    res.render("quotes.ejs", {rows});
});

app.get('/all-life-quotes', async (req, res) => {
    let sql = "SELECT quoteId, quote, likes FROM quotes WHERE quote LIKE '%life%'";
    const [rows] = await conn.query(sql);
    res.render("quotes.ejs", {rows});
});

app.get('/Quotes-with-50-to-100-likes', async (req, res) => {
    let sql = "SELECT quoteId, quote, likes FROM quotes WHERE likes >= 50 AND likes <= 100 ORDER BY likes ASC";
    const [rows] = await conn.query(sql);
    res.render("quotes.ejs", {rows});
});

app.get('/top-three-quotes', async (req, res) => {
    let sql = "SELECT quoteId, quote, likes FROM quotes ORDER BY likes ASC LIMIT 3";
    const [rows] = await conn.query(sql);
    res.render("quotes.ejs", {rows});
});

app.get('/least-liked-quote', async (req, res) => {
    let sql = "SELECT quoteId, quote, likes FROM quotes ORDER BY likes ASC LIMIT 1";
    const [rows] = await conn.query(sql);
    res.render("quotes.ejs", {rows});
});

app.get('/most-liked-quote', async (req, res) => {
    let sql = "SELECT quoteId, quote, likes FROM quotes ORDER BY likes DESC LIMIT 1";
    const [rows] = await conn.query(sql);
    res.render("quotes.ejs", {rows});
});

app.get('/author-images', async (req, res) => {
    let sql = "SELECT portrait FROM authors;";
    const [rows] = await conn.query(sql);
    res.render("authors.ejs", {rows});
});

app.get('/', async (req, res) => {
    res.render("home.ejs");
});

app.get("/dbTest", async(req, res) => {
    let sql = "SELECT CURDATE()";
    const [rows] = await conn.query(sql);
    res.send(rows);
});//dbTest

app.listen(3000, ()=>{
    console.log("Express server running")
})
