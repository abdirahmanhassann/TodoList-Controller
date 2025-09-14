using Microsoft.AspNetCore.Mvc;
using static ToDoListWebApi.processor.TodoListProccessor;
using static ToDoListWebApi.Models;
using ToDoListWebApi.processor;
using System.ClientModel.Primitives;
using System.Xml;
using System.Text.Json.Nodes;
using Azure.Core.Serialization;
using System.Text.Json;
namespace ToDoListWebApi.Controllers
{
    [ApiController]
    [Route("[controller]")]
    public class TodoListController : ControllerBase
    {
        TodoListProccessor _proc;
        public TodoListController()
        {
           _proc = new TodoListProccessor();
        }

        [HttpPost]
        [Route("Login")]
        public object Login([FromBody] User req)
        {
            User user = new User();
            user.userName = req.userName;
            user.name = req.name;
            user.password = req.password;
            user.ID = req.ID;
            user.rePassword = req.rePassword;
            User loggedInUser= _proc.Login(user);
            return JsonSerializer.Serialize(loggedInUser);
        }

        [HttpPost]
        [Route("CreateNewUser")]
        public object CreateNewUser([FromBody] User req)
        {
            User newUser = _proc.CreateNewUser(req);
            return JsonSerializer.Serialize(newUser);
        }


        [HttpPost]
        [Route("GetAllTasks")]
        public object GetAllTasks([FromBody] User req)
        {
            List<Tasks> tasks = _proc.GetAllTasks(req);
            return JsonSerializer.Serialize(tasks);
        }

        [HttpPost]
        [Route("AddNewTask")]
        public object AddNewTask([FromBody] Tasks req)
        {
            bool tasks = _proc.AddNewTask(req);
            return JsonSerializer.Serialize(tasks);
        }

        [HttpPost]
        [Route("UpdateTask")]
        public object UpdateTask([FromBody] Tasks req)
        {
            Tasks tasks = _proc.UpdateTask(req);
            return JsonSerializer.Serialize(tasks);
        }
    }
}