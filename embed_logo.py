import base64

with open('logo.png', 'rb') as f:
    logo_data = base64.b64encode(f.read()).decode('utf-8')

with open('index.html', 'r', encoding='utf-8') as f:
    html = f.read()

# Replace src="logo.png" with data URI
new_html = html.replace('src="logo.png"', f'src="data:image/png;base64,{logo_data}"')

with open('index.html', 'w', encoding='utf-8') as f:
    f.write(new_html)

print("Logo base64 successfully embedded into index.html!")
