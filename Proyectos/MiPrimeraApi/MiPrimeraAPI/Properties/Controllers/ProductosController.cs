using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;

namespace MiPrimeraAPI.Properties.Controllers
{ 
    //Define la ruta base del controlador y que es un controlador de API
    [Route("api/[controller]")]

    //atributo que habilita caracteristicas automaticas de api 
    [ApiController]
    public class ProductosController : ControllerBase
    {
       

        [HttpGet]//atributo que indica que el metodo responde a solicitudes get

        //ActionResult tipo de retorno que permite devolver tanto el objeto como codigo de estado HTTP
        public ActionResult<IEnumerable<Producto>> GetProductos()
        {

            var productos = new List<Producto>
            {
                new Producto { Id = 1, Nombre = "Laptop", Precio = 15000.00M },
                new Producto { Id = 2, Nombre = "Mouse", Precio = 250.99M },
                new Producto { Id = 3, Nombre = "Teclado", Precio = 1200M },
                new Producto { Id = 4, Nombre = "CPU", Precio = 15000.00M },
                new Producto { Id = 5, Nombre = "Camara", Precio = 300M },
                new Producto { Id = 6, Nombre = "RAM", Precio = 10000.00M },
                new Producto { Id = 7, Nombre = "Almacenamiento", Precio = 8000M },
                new Producto { Id = 8, Nombre = "Microfono", Precio = 250.50M }

            };
            return Ok(productos);//devuelve una respuesta HTTP 200 (200) sucess) con los datos
        }
        //GET: api/Productos/1
        [HttpGet("{id}")]

        public ActionResult<Producto> GetProducto(int id)
        {
            var producto = new Producto
            {
                Id = id,
                Nombre = "Producto " + id,
                Precio = 100.00M * id

            };  //fin var producto
            return Ok(producto);
            }//fin actionresult producto

        public class Producto
        {
            public int Id { get; set; }
            public string Nombre { get; set; } = string.Empty;
            public Decimal Precio { get; set;}


        }//Fin clase productos

    }//fin de clase productos controller
}//Fin de namespace
