using System.Data.Entity;
using System.Linq;
using System.Web.Mvc;
using BatVi.Models;

namespace BatVi.Controllers
{
    public class HomeController : ShopController
    {
        public ActionResult Index() => View();
        public ActionResult About() => View();
        public ActionResult Faq() => View();
        public ActionResult Saved() => View(Db.Drinks.AsNoTracking().Where(d => d.Active).OrderBy(d => d.Id).ToList());

        public ActionResult Menu(int? taste, string q)
        {
            var query = Db.Drinks.AsNoTracking().Include(d => d.Taste).Where(d => d.Active);
            if (taste.HasValue) query = query.Where(d => d.TasteId == taste);
            var key = Display.SearchText(q);
            var model = new MenuPage
            {
                Tastes = Db.Tastes.OrderBy(t => t.Id).ToList(),
                TasteId = taste, Query = q,
                Drinks = query.OrderBy(d => d.Id).ToList()
                    .Where(d => Display.SearchText(d.Name).Contains(key)).ToList()
            };
            return View(model);
        }

        public ActionResult Details(int id = 0)
        {
            var drink = Db.Drinks.Include(d => d.Taste)
                .SingleOrDefault(d => d.Id == id && d.Active);
            if (drink == null) return Unavailable();
            return View(drink);
        }
    }
}
