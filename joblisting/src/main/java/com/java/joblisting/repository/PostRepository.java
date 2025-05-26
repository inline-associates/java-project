package com.java.joblisting.repository;

import org.springframework.data.mongodb.repository.MongoRepository;
import com.java.joblisting.model.Post;

public interface PostRepository extends MongoRepository<Post,String>
{

}
