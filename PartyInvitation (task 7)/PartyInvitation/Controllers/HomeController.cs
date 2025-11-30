using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using PartyInvitation.Models;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using System.Windows.Forms;

namespace PartyInvitation.Controllers
{
    public class HomeController : Controller
    {
        // GET: Home
        public ViewResult Index() // string
        {
            int hour = DateTime.Now.Hour;            
            ViewBag.Greeting = hour < 12 ? "Доброе утро" : "Доброго дня"; 
            return View(); //"Hello, World!"
        }

        [HttpGet]
        public ViewResult RsvpForm()
        {
            return View();
        }

        [HttpPost]
        public ViewResult RsvpForm(GuestResponse guest)
        {
            
            if (ModelState.IsValid) {
                addData(guest);
                return View("Thanks", guest);
            }
            else return View();
        }
 

        private void addData(GuestResponse guest)
        {
            try //проверка на успешность соединения к БД
            {
                using (var con = new SqlConnection(@"Data Source = .\SQLEXPRESS; 
            Initial Catalog = TestDBExample; Integrated Security = true"))
                {
                    con.Open();
                    
                    var cmd = new SqlCommand($@"INSERT INTO Invitations (Name, Email, Phone, WillAttend)
                    VALUES ('{guest.Name}', '{guest.Email}', '{guest.Phone}', '{guest.WillAttend}');", con);
                    cmd.ExecuteNonQuery();
                }
            }
            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
            }
        }


        [HttpGet]
        public ViewResult Login()
        {
            return View();
        }

        [HttpPost]
        public ViewResult Login(Authentication auth)
        {
            
            Dictionary<string, string> list = new Dictionary<string, string>();
            list.Add("Ivan", "123");
            list.Add("Oleg", "345");
            list.Add("Maxim", "654");
            
            if (auth.Login != null && auth.Password != null)
            {
                
                if (list.ContainsKey(auth.Login.ToString()))
                {

                    if (list[auth.Login.ToString()] == auth.Password.ToString())
                    {



                        using (var con = new SqlConnection(@"Data Source = .\SQLEXPRESS; 
             Initial Catalog = TestDBExample; Integrated Security = true"))
                        {
                            con.Open();

                            using (var cmd = new SqlCommand("SELECT * FROM Invitations;", con))
                            {
                                using (var rdr = cmd.ExecuteReader())
                                {
                                    List<GuestResponse> inv = new List<GuestResponse>();

                                    while (rdr.Read())
                                    {
                                        inv.Add(new GuestResponse
                                        {
                                            ID = rdr.GetInt32(0),
                                            Name = rdr.GetString(1),
                                            Email = rdr.GetString(2),
                                            Phone = rdr.GetString(3),
                                            WillAttend = rdr.GetString(4) == "True" ? true : false,

                                        });

                                    }

                                    if (inv != null && inv.Count > 0)
                                    {
                                        /*GridView GridView1 = new GridView();
                                        GridView1.AutoGenerateColumns = true;
                                        GridView1.DataSource = inv;
                                        BindingSource Source = new BindingSource();
                                        Source.DataSource = inv;*/

                                        /*dbGridMvcExampleEntities db = new dbGridMvcExampleEntities();
                                        var result = (from c in db.Invitations
                                                      select new Invitation
                                                      {
                                                          ID = c.ID,
                                                          Name = c.Name,
                                                          Email = c.Email,
                                                          Phone = c.Phone,
                                                          WillAttend = c.WillAttend,
                                                      }).ToList();*/

                                        return View("InvitationsData", inv);
                                    }
                                }
                            }
                        }
                    } else
                    {
                        ViewBag.Error = "Неверный пароль.";
                        return View();
                    }
                    
                    }
                    else
                        {
                    ViewBag.Error = "Пользователь не найден.";
                    return View();
                        }

            }
            ViewBag.Error = "Поля не могут быть пустыми.";
            return View();
        }

    }
}