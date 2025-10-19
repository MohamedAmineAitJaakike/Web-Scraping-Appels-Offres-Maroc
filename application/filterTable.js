function filterTable() {
    let input = document.getElementById('search');
    let filter = input.value.toLowerCase();
    let table = document.getElementById('tbl');
    let tr = table.getElementsByTagName('tr');

    for (let i = 1; i < tr.length; i++) {
        let tds = tr[i].getElementsByTagName('td');
        let showRow = false;

        for (let j = 0; j < tds.length; j++) {
            let td = tds[j];
            let txtValue = td.textContent || td.innerText;
            let lowerTxtValue = txtValue.toLowerCase();

            if (lowerTxtValue.indexOf(filter) > -1) {
                showRow = true;

                // Highlight the matched text
                let regex = new RegExp(`(${filter})`, 'gi');
                td.innerHTML = txtValue.replace(regex, "<span class='highlight'>$1</span>");
            } else {
                // Reset any previous highlighting
                td.innerHTML = txtValue;
            }
        }

        if (showRow) {
            tr[i].style.display = "";
        } else {
            tr[i].style.display = "none";
        }
    }
}
