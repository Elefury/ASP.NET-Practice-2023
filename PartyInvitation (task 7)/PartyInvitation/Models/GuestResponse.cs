using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.ComponentModel.DataAnnotations;

namespace PartyInvitation.Models
{
    public class GuestResponse
    {
        public int ID { get; set; }
        [Required(ErrorMessage ="Пожалуйста, введите свое имя")]
        public string Name { get; set; }

        [Required(ErrorMessage = "Пожалуйста, введите свой E-mail")]
        [RegularExpression(".+\\@.+\\..+", ErrorMessage="Вы ввели E-mail по некорректному формату")]
        public string Email { get; set; }

        [Required(ErrorMessage = "Пожалуйста, введите номер телефона")]
        [RegularExpression("^[0-9]{11}$", ErrorMessage = "Введён номер телефона по некорректному формату")]
        public string Phone { get; set; }

        [Required(ErrorMessage = "Пожалуйста, укажите, будете ли вы участвовать в вечеринке")]
        public bool? WillAttend { get; set; }
    }
}