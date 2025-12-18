// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"
import flatpickr from "flatpickr"

document.addEventListener("turbo:load", () => {
  const startDate = document.getElementById("start-date")
  const endDate = document.getElementById("end-date")

  if (startDate && endDate) {
    flatpickr(startDate, {
      dateFormat: "Y-m-d",
      minDate: "today",
      allowInput: false,
      onChange: function(selectedDates) {
        if (selectedDates.length > 0) {
          endDate._flatpickr.set("minDate", selectedDates[0])
        }
      }
    })

    flatpickr(endDate, {
      dateFormat: "Y-m-d",
      minDate: "today",
      allowInput: false
    })
  }
})
