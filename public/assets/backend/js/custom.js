$(document).ready(function() {
    function postContent(selector, length){
        $(selector).each(function() {
            let fullText = $(this).html().trim();
            let maxLength = length;
    
            if (fullText.length > maxLength) {
                let truncatedText = fullText.substring(0, maxLength) + '......';
                $(this).html(truncatedText);
            }
        });
    }
    
});