
function loadScript(src) {
    return new Promise((resolve, reject) => {
        const script = document.createElement('script');
        script.src = src;
        script.onload = resolve;
        script.onerror = reject;
        document.head.appendChild(script);
    });
}

(async () => {
    await loadScript('https://cdnjs.cloudflare.com/ajax/libs/html2canvas/1.4.1/html2canvas.min.js');
    await loadScript('https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js');

})();

// function printDiv(divName) {

//     var printContents = document.getElementById(divName).innerHTML;
//     var originalContents = document.body.innerHTML;

//     document.body.innerHTML = printContents;
//     window.print();
//     // $('.example-screen').removeClass("none");

//     document.body.innerHTML = originalContents;

// }


function printDiv(divName) {
    var printContents = document.getElementById(divName).innerHTML;
    var originalContents = document.body.innerHTML;

    var tempContainer = document.createElement('div');
    tempContainer.innerHTML = printContents;

    var elementsToHide = tempContainer.getElementsByClassName('action');
    for (var i = 0; i < elementsToHide.length; i++) {
        elementsToHide[i].style.display = 'none';
    }

    document.body.innerHTML = tempContainer.innerHTML;

    window.print();

    document.body.innerHTML = originalContents;
}


async function downloadDivAsPDF(download) {
    const { jsPDF } = window.jspdf;

    const div = document.getElementById(download);
    const actions = div.querySelectorAll('.action');
    actions.forEach(el => el.style.display = 'none');
    const canvas = await html2canvas(div);
    actions.forEach(el => el.style.display = '');

    const imgData = canvas.toDataURL("image/png");
    const pdf = new jsPDF();

    const imgProps = pdf.getImageProperties(imgData);
    const pdfWidth = pdf.internal.pageSize.getWidth();
    const pdfHeight = (imgProps.height * pdfWidth) / imgProps.width;

    pdf.addImage(imgData, "PNG", 0, 0, pdfWidth, pdfHeight);
    pdf.save("download.pdf");
}



function excel(tableId) {
    const table = document.getElementById(tableId);

    const rows = Array.from(table.querySelectorAll('tbody tr'));
    const headers = Array.from(table.querySelectorAll('thead th')).map(th => th.innerText);

    const csvContent = headers.join(',') + '\n' +
        rows.map(row =>
            Array.from(row.querySelectorAll('td')).map(td => td.innerText).join(',')
        ).join('\n');

    const encodedUri = encodeURI('data:text/csv;charset=utf-8,' + csvContent);

    const link = document.createElement('a');
    link.setAttribute('href', encodedUri);
    link.setAttribute('download', 'table_data.csv');
    document.body.appendChild(link);

    link.click();

    document.body.removeChild(link);
}