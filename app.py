# Import libraries
import streamlit as st
import pickle
import pandas as pd

# Page config
st.set_page_config(page_title="Netflix Recommender", layout="wide")

# Load files
@st.cache_data
def load_data():
    movies = pickle.load(open('movies.pkl', 'rb'))
    similarity = pickle.load(open('similarity.pkl', 'rb'))
    return movies, similarity

movies, similarity = load_data()
# Recommendation function
def recommend(title):
    index = movies[movies['title'] == title].index[0]
    distances = similarity[index]

    movie_list = sorted(
        list(enumerate(distances)),
        reverse=True,
        key=lambda x: x[1]
    )[1:7]

    recommendations = []

    for i in movie_list:
        recommendations.append(movies.iloc[i[0]].title)

    return recommendations

# Custom Netflix CSS
st.markdown("""
<style>
.main {
    background-color: #141414;
    color: white;
}

h1 {
    color: red;
    text-align: center;
    font-size: 48px;
}

.stSelectbox label {
    color: white !important;
    font-size: 18px;
}

.stButton > button {
    display: block;
    margin: auto;
    width: 220px;
    background-color: red;
    color: white;
    border-radius: 10px;
    height: 3em;
    font-size: 18px;
}

.stButton>button:hover {
    background-color: darkred;
}

.card {
    background-color: #222222;
    padding: 20px;
    border-radius: 15px;
    text-align: center;
    margin-bottom: 15px;
    font-size: 18px;
    font-weight: bold;
    color: white;
    box-shadow: 0 4px 10px rgba(255,0,0,0.3);
}
</style>
""", unsafe_allow_html=True)

# Title
st.markdown("<h1>🎬 Netflix Recommendation System</h1>", unsafe_allow_html=True)

# Create 3 columns for center alignment
left, center, right = st.columns([1,2,1])

with center:
    # Smaller centered dropdown
    selected_movie = st.selectbox(
        "Choose a Movie / TV Show",
        movies['title'].values
    )

    # Center button
    b1, b2, b3 = st.columns([1,1,1])

with b2:
    recommend_clicked = st.button("Recommend")

# If button clicked
if recommend_clicked:
    with st.spinner("Finding best recommendations..."):
        recommendations = recommend(selected_movie)
   
    st.subheader("🔥 Top Picks For You")

    col1, col2 = st.columns(2)

    for i, movie in enumerate(recommendations):
        if i % 2 == 0:
            with col1:
                st.markdown(f"<div class='card'>{movie}</div>", unsafe_allow_html=True)
        else:
            with col2:
                st.markdown(f"<div class='card'>{movie}</div>", unsafe_allow_html=True)

st.markdown(
    "<center style='color:gray;'>Made with ❤️ using Python & Streamlit</center>",
    unsafe_allow_html=True
)