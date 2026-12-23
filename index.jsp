<%@ 	page	import="java.net.*"		%>
<%@ 	page	import="java.net.http.*"	%>
<%@ 	page	import="org.json.*"		%>


<html>
	<head>
		<title>
			Motivational Msg App
		</title>
		<style>
			*{
				font-size:40px;
				text-align:center;
				font-family:cambria;
			}
			body{
				background-color:azure;
			}
			h2{
				border:solid;
				padding:1%;
				width:80%;
				margin:auto;
				border-radius:30px;
				background-color:white;
			}
		</style>
	</head>
	<body>
		<h1>Motivational Msg App</h1>
		<form method="POST">
			<input type="submit"
				value="Show Message"
				name="btn"
			/>
		</form>
		
		<%
			if(request.getParameter("btn")!=null)
			{
				try
				{

		
		String apiUrl="https://motivational-spark-api.vercel.app/api/quotes/random";
		
		
		HttpClient client=HttpClient.newHttpClient();

		HttpRequest req=HttpRequest.newBuilder()						.uri(URI.create(apiUrl))
		.GET()
		.build();

		
		HttpResponse<String>res=client.send(
			req,
			HttpResponse.BodyHandlers.ofString()
			);	

		
		String jsonData=res.body();
			
					JSONObject jo=new JSONObject(jsonData);
					String quote =jo.getString("quote");
					String author =jo.getString("author");

		 %>
					<h2><%=quote%></h2>
                			    <br/>
                		    <h2><%=author%></h2>

    		<%		
                }
            catch(Exception e)
            {
                out.println("Issue: " + e);
            }
        }
    %>

</body>
</html>

