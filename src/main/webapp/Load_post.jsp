<%@ page import="com.tech.blog.helper.Connectionprovide" %>
<%@ page import="com.tech.blog.dao.PostDao" %>
<%@ page import="com.tech.blog.entities.Post" %>
<%@ page import="java.util.List" %>

<div class="row">
<%
    PostDao dao = new PostDao(Connectionprovide.getConnection());
    String cidParam = request.getParameter("cid");
    int cid = (cidParam != null) ? Integer.parseInt(cidParam) : 0;

    List<Post> posts = null;

    if (cid == 0) {
        posts = dao.getAllPosts();
    } else {
        posts = dao.getPostByCatId(cid);
    }

    if (posts != null && !posts.isEmpty()) {
        for (Post p : posts) {
%>
    <div class="col-md-6 mb-3">
        <div class="card shadow-sm">
            <div class="card-body">
                <h3 class="card-title"><%= p.getpTitle() %></h3>
                <p class="card-text"><%= p.getpContent() %></p>
                <% if (p.getpPic() != null && !p.getpPic().trim().isEmpty()) { %>
                    <img src="blog_pics/<%= p.getpPic() %>" class="img-fluid rounded mb-2" alt="Post Image">
                <% } %>

                <small class="text-muted">Posted on: <%= p.getpDate() %></small>
            </div>

            <div class="card-footer">
  <div class="d-flex justify-content-between">
    
    <a href="#!" class="btn btn-outline-primary btn-sm flex-fill mx-1">
      <i class="fa fa-thumbs-o-up me-1"></i> 45 Like
    </a>
    <a href="show_blog_page.jsp?post_id=<%=p.getPid()%>" class="btn btn-outline-primary btn-sm flex-fill mx-1">
      Read More
    </a>
    <a href="#!" class="btn btn-outline-primary btn-sm flex-fill mx-1">
      <i class="fa fa-commenting-o me-1"></i> 5 Comment
    </a>
  </div>
</div>
            
</div>
            
</div>
            
        </div>
    </div>
<%
        }
    } else {
%>
    <!-- Message if no posts found -->
    <div class="col-md-12 text-center mt-4">
        <h4 class="text-muted">No posts available.</h4>
    </div>
<%
    } // end if
%>
</div>
