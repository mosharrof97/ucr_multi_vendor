<div class="">
    @if (session('success'))
        <div class="alert alert-success">
            <span class="text-success">{{ session('success') }}</span>
        </div>
    @endif
    @if (session('error'))
        <div class="alert alert-danger">
            <span class="text-danger">{{ session('error') }}</span>
        </div>
    @endif

    @if (session('pending'))
        <div class="alert alert-warning ">
            <span class="text-warning ">{{ session('error') }}</span>
        </div>
    @endif

    <script>
        setTimeout(function() {
            $(".alert").fadeOut("slow");
        }, 20000); 
    </script>
</div>

