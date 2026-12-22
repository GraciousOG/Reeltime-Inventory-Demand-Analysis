--Names of customers that share the same address
/*SELECT 
	c.first_name, last_name, a.address, district
FROM
	customer AS c
INNER JOIN
	address AS a
ON 
	c.address_id = a.address_id
GROUP BY
	c.first_name, last_name, a.address, district
HAVING 
	COUNT(a.address_id) > 1
ORDER BY
	a.address; */
	
--Customer that made the highest total payment
/*SELECT 
	c.first_name, 
	last_name, 
	SUM(p.amount) AS total_payments
FROM
	customer AS c
JOIN
	payment AS p
ON 
	c.customer_id = p.customer_id
GROUP BY
	c.first_name, last_name
ORDER BY
	total_payments DESC;*/
--Eleanor Hunt made the highest total payment

--Movies rented the most
/*SELECT
	f.title AS movies, release_year, 
	COUNT(r.inventory_id) AS movie_rented_the_most
FROM
	film AS f
JOIN
	inventory AS i
ON
	f.film_id = i.film_id
JOIN
	rental AS r
ON 
	r.inventory_id = i.inventory_id
GROUP BY
	movies, release_year
ORDER BY
	movie_rented_the_most DESC; (Arrange output in descending order of movies
									rented the most)*/
									
--The movie "BUCKET BROTHERHOOD" was rented the most, a total of 34 times

--Which movies have NOT been rented so far?
/*SELECT
	title AS movies_not_rented_so_far
FROM
	film
WHERE 
	film_id NOT IN
		(
		SELECT 
			DISTINCT film_id
		FROM
			rental AS r
		INNER JOIN
			inventory as i
		ON 
			r.inventory_id = i.inventory_id
		);*/
	
--MOVIES AND THE NUMBER OF TIMES RENTED
/*SELECT
	f.title AS movies, release_year, 
	COUNT(r.inventory_id) AS number_of_times_rented
FROM
	film AS f
JOIN
	inventory AS i
ON
	f.film_id = i.film_id
JOIN
	rental AS r
ON 
	r.inventory_id = i.inventory_id
GROUP BY
	movies, release_year
ORDER BY
	number_of_times_rented ASC;*/
	
--ACTORS & NUMBER OF MOVIES ACTED IN
/*SELECT 
	a.first_name, last_name, 
	COUNT(f.actor_id) AS number_of_movies_acted_in
FROM
	actor AS a
INNER JOIN
	film_actor AS f
ON 
	a.actor_id = f.actor_id
GROUP BY
	a.first_name, last_name
ORDER BY
	first_name ASC;*/
	
--ACTORS THAT ACTED IN MORE THAN 20 MOVIES
/*SELECT
	a.first_name, last_name,
	COUNT(f.actor_id) AS no_of_movies_acted_in
FROM 
	actor AS a
INNER JOIN
	film_Actor AS f
ON
	a.actor_id = f.actor_id
GROUP BY
	a.first_name, last_name
HAVING
	COUNT(f.actor_id) > 20
ORDER BY 
	no_of_movies_acted_in DESC;*/
	
--MOVIES RATED "PG" and NUMBER OF TIMES RENTED
/*SELECT 
	f.title, 
	COUNT(i.film_id) AS no_of_times_rented
FROM 
	film AS f
INNER JOIN
	inventory AS i
ON	
	f.film_id = i.film_id
WHERE
	f.rating = 'PG'
GROUP BY
	f.title
ORDER BY
	f.title ASC;*/ --Arrange movies according to title in alphabetical order
	
--Movies offered for rent in store 1 and not offered in store 2
/*SELECT	
	title AS 
	movies_for_rent_in_store_id1_only
FROM 
	film
WHERE
	film_id IN
		(
			SELECT 
				film_id
			FROM
				inventory
			WHERE 
				store_id = 1
		);*/
-- 759 movies were offered for rent in store_id1 only

--movies offered for rent in any of the two stores 1 and 2
/*SELECT
	title
FROM
	film
WHERE 
	film_id IN
	(
		SELECT
			film_id
		FROM
			inventory
		WHERE
			store_id = 1 OR store_id = 2
	);*/
	

--Movies offered for rent in both stores at the same time
/*SELECT
	title AS 
	movies_offered_for_rent_in_both_stores
FROM 
	film
WHERE 
	film_id IN
		(
			SELECT
				film_id 
			FROM
				inventory
			WHERE
				store_id = 1
			
			INTERSECT
			
			SELECT
				film_id
			FROM
				inventory
			WHERE
				store_id = 2
		);*/
		
--MOST RENTED MOVIE IN THE STORE WITH STOREID_1
/*SELECT
	f.title AS 
	most_rented_movie_in_the_store_with_store_id1,
	COUNT(i.film_id) AS no_of_times_rented
FROM film AS f
JOIN
	inventory AS i
USING
	(film_id) 
WHERE 
	film_id IN 
	(
		SELECT
			film_id
		FROM
			inventory
		WHERE
			store_id = 1
	)
GROUP BY 
	f.title
ORDER BY
	no_of_times_rented DESC; --Arrange in descending order to get the movie 
								with the highest number of times rented*/ 

--MOVIES NOT OFFERED FOR RENT IN THE STORES YET
/*SELECT
	title AS 
	movies_not_offered_for_rent_in_stores_yet
FROM
	film 
WHERE
	film_id NOT IN
		(
			SELECT
				film_id
			FROM
				inventory
		)
GROUP BY 
	title
ORDER BY
	title ASC;*/
	
--NUMBER OF MOVIES NOT OFFERED FOR RENT IN STORES YET
/* SELECT
	COUNT(DISTINCT film_id) 
	AS movies_not_offered_for_rent_in_stores_yet 
FROM
	film
WHERE
	film_id NOT IN
	(
		SELECT 
			film_id
		FROM
			inventory
	) */
	
--NUMBER OF RENTED MOVIES UNDER EACH RATING
/*SELECT
	rating, 
	COUNT(DISTINCT film_id)AS number_of_rented_movies
FROM
	film
WHERE 
	film_id IN
	(
		SELECT
			film_id
		FROM
			inventory
	)
GROUP BY
	rating
ORDER BY
	number_of_rented_movies DESC;*/
	
--PROFIT OF EACH OF THE STORES 1 & 2
/*SELECT
	i.store_id AS store_id,
	SUM(pt.amount) AS profit_$
FROM
	inventory AS i
JOIN
	rental AS r
USING	
	(inventory_id)
JOIN
	payment AS pt
USING	
	(rental_id)
GROUP BY
	i.store_id;*/