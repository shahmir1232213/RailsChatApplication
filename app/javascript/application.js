// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"
document.addEventListener('DOMContentLoaded', function() { 
  const testButton = document.getElementById('js-test-button'); 
  const resultDiv = document.getElementById('js-test-result'); 
   
  if (testButton) { 
    testButton.addEventListener('click', function() { 
      resultDiv.innerHTML = ':white_check_mark: JavaScript is working!'; 
      resultDiv.style.color = 'green'; 
      console.log('JavaScript test passed!'); 
    }); 
  } 
}); 
import "channels"
