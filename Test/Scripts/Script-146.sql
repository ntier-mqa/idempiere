select * from ad_image

create table t_ad_image as
SELECT * FROM AD_Image WHERE AD_Image_ID=1000022


update AD_Image 
set ad_image_uu  = 'bfdc53c3-bb63-4047-874f-ff8802d629c2'
WHERE AD_Image_ID=1000022


SELECT * FROM AD_Image WHERE AD_Image_ID=1000022