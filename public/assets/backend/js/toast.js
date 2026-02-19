function showToast(message, type) {

    console.log(message);
    
    let toast;

    if (type === 'success') {
        toast = $(`
            <div class="toast align-items-center text-bg-success border-0" role="alert" aria-live="assertive" aria-atomic="true">
                <div class="d-flex">
                    <div class="toast-body">
                    
                    </div>
                    <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
                </div>
            </div>
        `);
    } else if (type === 'error') {
        toast = $(`
             <div class="toast align-items-center text-bg-danger border-0" role="alert" aria-live="assertive" aria-atomic="true">
                <div class="d-flex">
                    <div class="toast-body">
                    
                    </div>
                    <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
                </div>
            </div>
        `);
    } else {
        toast = $(`
            <div class="toast align-items-center text-bg-info border-0" role="alert" aria-live="assertive" aria-atomic="true">
                <div class="d-flex">
                    <div class="toast-body">
                    
                    </div>
                    <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
                </div>
            </div>
        `);
    }

    const toastMessage = typeof message === 'object' ? message.success || message.error || JSON.stringify(message) : message;

    toast.find('.toast-body').html(`${toastMessage}`);

    // let value;
    // if (typeof message === 'object') {
    //     message = JSON.stringify(message.);
    // }

    // toast.find('.toast-body').text(message);
    $('body').append(toast);

    toast.addClass('show');

    setTimeout(function () {
        toast.removeClass('show'); 
        setTimeout(() => toast.remove(), 500); 
    }, 3000);
}
