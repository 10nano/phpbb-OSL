(function () {
    'use strict';

    document.querySelectorAll('.osl-forum-topic-target').forEach(function (target) {
        const title = target.parentElement.querySelector('a.lastsubject') || target.nextElementSibling;
        if (title && title.getAttribute('href') === target.dataset.oslLastPostUrl) {
            title.setAttribute('href', target.dataset.oslTopicUrl);
        }
    });
})();
