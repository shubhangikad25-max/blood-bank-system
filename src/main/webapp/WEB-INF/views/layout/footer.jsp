    </div><!-- end row -->
</div><!-- end container-fluid -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // WebSocket real-time alerts
    var wsUrl = (window.location.protocol === 'https:' ? 'wss://' : 'ws://')
              + window.location.host
              + '${pageContext.request.contextPath}/alerts';

    var displayedAlerts = new Set();
    var ws;

    function connectWS() {
        try {
            ws = new WebSocket(wsUrl);
            ws.onmessage = function(event) {
                var msg = event.data;
                if (displayedAlerts.has(msg)) return;
                displayedAlerts.add(msg);
                showAlert(msg);
                setTimeout(function() { displayedAlerts.delete(msg); }, 15000);
            };
            ws.onclose = function() { setTimeout(connectWS, 5000); };
            ws.onerror = function() { ws.close(); };
        } catch(e) {}
    }

    function showAlert(msg) {
        var id = 'ws-alert-' + Math.random().toString(36).substr(2, 9);
        var html = '<div id="' + id + '" class="alert alert-warning alert-dismissible fade show shadow-sm" role="alert">'
                 + '<i class="bi bi-exclamation-triangle-fill me-2"></i><strong>Alert!</strong> ' + msg
                 + '<button type="button" class="btn-close" data-bs-dismiss="alert"></button>'
                 + '</div>';
        var container = document.getElementById('alert-container');
        if (container) {
            container.insertAdjacentHTML('beforeend', html);
            setTimeout(function() {
                var el = document.getElementById(id);
                if (el) { try { new bootstrap.Alert(el).close(); } catch(e) { el.remove(); } }
            }, 15000); // Alert stays visible for 15 seconds
        }
    }

    if (window.location.pathname.indexOf('/login') === -1 && window.location.pathname.indexOf('/signup') === -1) {
        connectWS();
    }

    // Auto-dismiss flash alerts after 4 seconds
    document.addEventListener('DOMContentLoaded', function() {
        setTimeout(function() {
            document.querySelectorAll('.flash-alert').forEach(function(el) {
                try { new bootstrap.Alert(el).close(); } catch(e) { el.remove(); }
            });
        }, 4000);
    });
</script>
</body>
</html>
