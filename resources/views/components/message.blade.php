@props(['type' => 'info', 'message' => ''])

@if($message)
<div  class="position-fixed alert alert-{{ $type }} alert-dismissible fade show" role="alert" style="top: 1rem; left: 1rem; z-index: 1050; min-width: 250px;" id="customAlert">
  {{ $message }}
</div>
<script>
    setTimeout(() => {
        let alertEl = document.getElementById('customAlert');
        if(alertEl){
            let bsAlert = new bootstrap.Alert(alertEl);
            bsAlert.close();
        }
    }, 3000);
</script>
@endif
