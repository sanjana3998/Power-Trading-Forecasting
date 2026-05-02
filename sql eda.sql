use weather_db;

select * from pt2;
describe pt2;
# no of rows
select count(*) as no_of_rows
from pt2;

# no of columns
select count(*) as no_of_columns
from information_schema.columns
where table_schema = 'weather_db'
and table_name = 'pt2';


# statistics values

create table summary_stats (
    col_name varchar(150),
    mean_value double,
    minimum_value double,
    maximum_value double,
    variance_value double,
    std_deviation double,
    skewness_value double,
    kurtosis_value double,
    row_count bigint
);

drop table summary_stats;


# insert the values
# purchase bid
insert into summary_stats
select
'Purchase Bid (MW)' as col_name,
avg(`Purchase Bid (MW)`) as mean_value,
min(`Purchase Bid (MW)`) as minimum_value,
max(`Purchase Bid (MW)`) as maximum_value,
variance(`Purchase Bid (MW)`) as variance_value,
std(`Purchase Bid (MW)`) as std_deviation,
avg(power((`Purchase Bid (MW)` - (select avg(`Purchase Bid (MW)`) from pt2)) / (select std(`Purchase Bid (MW)`) from pt2),3)),  # skewness
avg(power((`Purchase Bid (MW)` - (select avg(`Purchase Bid (MW)`) from pt2)) / (select std(`Purchase Bid (MW)`) from pt2),4)) - 3,  #kurtosis
count(`Purchase Bid (MW)`) as row_count
from pt2
where `Purchase Bid (MW)` is not null;



   


#Sell Bid (MW)

insert into summary_stats
select
'Sell Bid (MW)' as col_name,
avg(`Sell Bid (MW)`),
min(`Sell Bid (MW)`),
max(`Sell Bid (MW)`),
variance(`Sell Bid (MW)`),
std(`Sell Bid (MW)`),
avg(power((`Sell Bid (MW)` - (select avg(`Sell Bid (MW)`) from pt2)) / (select std(`Sell Bid (MW)`) from pt2),3)),
avg(power((`Sell Bid (MW)` - (select avg(`Sell Bid (MW)`) from pt2)) / (select std(`Sell Bid (MW)`) from pt2),4)) - 3,
count(`Sell Bid (MW)`)
from pt2
where `Sell Bid (MW)` is not null;

# MCV (MW)
insert into summary_stats
select
'MCV (MW)' as col_name,
avg(`MCV (MW)`),
min(`MCV (MW)`),
max(`MCV (MW)`),
variance(`MCV (MW)`),
std(`MCV (MW)`),
avg(power((`MCV (MW)` - (select avg(`MCV (MW)`) from pt2)) / (select std(`MCV (MW)`) from pt2),3)),
avg(power((`MCV (MW)` - (select avg(`MCV (MW)`) from pt2)) / (select std(`MCV (MW)`) from pt2),4)) - 3,
count(`MCV (MW)`)
from pt2
where `MCV (MW)` is not null;

#Final scheduled volume
insert into summary_stats
select
'Final Scheduled Volume (MW)' as col_name,
avg(`Final Scheduled Volume (MW)`),
min(`Final Scheduled Volume (MW)`),
max(`Final Scheduled Volume (MW)`),
variance(`Final Scheduled Volume (MW)`),
std(`Final Scheduled Volume (MW)`),
avg(power((`Final Scheduled Volume (MW)` - (select avg(`Final Scheduled Volume (MW)`) from pt2)) / (select std(`Final Scheduled Volume (MW)`) from pt2),3)),
avg(power((`Final Scheduled Volume (MW)` - (select avg(`Final Scheduled Volume (MW)`) from pt2)) / (select std(`Final Scheduled Volume (MW)`) from pt2),4)) - 3,
count(`Final Scheduled Volume (MW)`)
from pt2
where `Final Scheduled Volume (MW)` is not null;

# MCP ( market cleared price)
insert into summary_stats
select
'MCP (Rs/MWh) *' as col_name,
avg(`MCP (Rs/MWh) *`),
min(`MCP (Rs/MWh) *`),
max(`MCP (Rs/MWh) *`),
variance(`MCP (Rs/MWh) *`),
std(`MCP (Rs/MWh) *`),
avg(power((`MCP (Rs/MWh) *` - (select avg(`MCP (Rs/MWh) *`) from pt2)) / (select std(`MCP (Rs/MWh) *`) from pt2),3)),
avg(power((`MCP (Rs/MWh) *` - (select avg(`MCP (Rs/MWh) *`) from pt2)) / (select std(`MCP (Rs/MWh) *`) from pt2),4)) - 3,
count(`MCP (Rs/MWh) *`)
from pt2
where `MCP (Rs/MWh) *` is not null;

# Mundra temp 
insert into summary_stats
select
'Mundra_temperature_2m (°C)' as col_name,
avg(`Mundra_temperature_2m (°C)`),
min(`Mundra_temperature_2m (°C)`),
max(`Mundra_temperature_2m (°C)`),
variance(`Mundra_temperature_2m (°C)`),
std(`Mundra_temperature_2m (°C)`),
avg(power((`Mundra_temperature_2m (°C)` - (select avg(`Mundra_temperature_2m (°C)`) from pt2)) / (select std(`Mundra_temperature_2m (°C)`) from pt2),3)),
avg(power((`Mundra_temperature_2m (°C)` - (select avg(`Mundra_temperature_2m (°C)`) from pt2)) / (select std(`Mundra_temperature_2m (°C)`) from pt2),4)) - 3,
count(`Mundra_temperature_2m (°C)`)
from pt2
where `Mundra_temperature_2m (°C)` is not null;

# mundra relative humidity
insert into summary_stats
select
'Mundra_relative_humidity_2m (%)' as col_name,
avg(`Mundra_relative_humidity_2m (%)`),
min(`Mundra_relative_humidity_2m (%)`),
max(`Mundra_relative_humidity_2m (%)`),
variance(`Mundra_relative_humidity_2m (%)`),
std(`Mundra_relative_humidity_2m (%)`),
avg(power((`Mundra_relative_humidity_2m (%)` - (select avg(`Mundra_relative_humidity_2m (%)`) from pt2)) / (select std(`Mundra_relative_humidity_2m (%)`) from pt2),3)),
avg(power((`Mundra_relative_humidity_2m (%)` - (select avg(`Mundra_relative_humidity_2m (%)`) from pt2)) / (select std(`Mundra_relative_humidity_2m (%)`) from pt2),4)) - 3,
count(`Mundra_relative_humidity_2m (%)`)
from pt2
where `Mundra_relative_humidity_2m (%)` is not null;

# mundra cloud cover
insert into summary_stats
select
'Mundra_cloud_cover (%)' as col_name,
avg(`Mundra_cloud_cover (%)`),
min(`Mundra_cloud_cover (%)`),
max(`Mundra_cloud_cover (%)`),
variance(`Mundra_cloud_cover (%)`),
std(`Mundra_cloud_cover (%)`),
avg(power((`Mundra_cloud_cover (%)` - (select avg(`Mundra_cloud_cover (%)`) from pt2)) / (select std(`Mundra_cloud_cover (%)`) from pt2),3)),
avg(power((`Mundra_cloud_cover (%)` - (select avg(`Mundra_cloud_cover (%)`) from pt2)) / (select std(`Mundra_cloud_cover (%)`) from pt2),4)) - 3,
count(`Mundra_cloud_cover (%)`)
from pt2
where `Mundra_cloud_cover (%)` is not null;

# mundra wind speed
insert into summary_stats
select
'Mundra_wind_speed_10m (km/h)' as col_name,
avg(`Mundra_wind_speed_10m (km/h)`),
min(`Mundra_wind_speed_10m (km/h)`),
max(`Mundra_wind_speed_10m (km/h)`),
variance(`Mundra_wind_speed_10m (km/h)`),
std(`Mundra_wind_speed_10m (km/h)`),
avg(power((`Mundra_wind_speed_10m (km/h)` - (select avg(`Mundra_wind_speed_10m (km/h)`) from pt2)) / (select std(`Mundra_wind_speed_10m (km/h)`) from pt2),3)),
avg(power((`Mundra_wind_speed_10m (km/h)` - (select avg(`Mundra_wind_speed_10m (km/h)`) from pt2)) / (select std(`Mundra_wind_speed_10m (km/h)`) from pt2),4)) - 3,
count(`Mundra_wind_speed_10m (km/h)`)
from pt2
where `Mundra_wind_speed_10m (km/h)` is not null;

# mundra shortwave radiation
insert into summary_stats
select
'Mundra_shortwave_radiation (W/m²)' as col_name,
avg(`Mundra_shortwave_radiation (W/m²)`),
min(`Mundra_shortwave_radiation (W/m²)`),
max(`Mundra_shortwave_radiation (W/m²)`),
variance(`Mundra_shortwave_radiation (W/m²)`),
std(`Mundra_shortwave_radiation (W/m²)`),
avg(power((`Mundra_shortwave_radiation (W/m²)` - (select avg(`Mundra_shortwave_radiation (W/m²)`) from pt2)) / (select std(`Mundra_shortwave_radiation (W/m²)`) from pt2),3)),
avg(power((`Mundra_shortwave_radiation (W/m²)` - (select avg(`Mundra_shortwave_radiation (W/m²)`) from pt2)) / (select std(`Mundra_shortwave_radiation (W/m²)`) from pt2),4)) - 3,
count(`Mundra_shortwave_radiation (W/m²)`)
from pt2
where `Mundra_shortwave_radiation (W/m²)` is not null;

# ramagundem temp
insert into summary_stats
select
'RamaGundem_temperature_2m (°C)' as col_name,
avg(`RamaGundem_temperature_2m (°C)`),
min(`RamaGundem_temperature_2m (°C)`),
max(`RamaGundem_temperature_2m (°C)`),
variance(`RamaGundem_temperature_2m (°C)`),
std(`RamaGundem_temperature_2m (°C)`),
avg(power((`RamaGundem_temperature_2m (°C)` - (select avg(`RamaGundem_temperature_2m (°C)`) from pt2)) / (select std(`RamaGundem_temperature_2m (°C)`) from pt2),3)),
avg(power((`RamaGundem_temperature_2m (°C)` - (select avg(`RamaGundem_temperature_2m (°C)`) from pt2)) / (select std(`RamaGundem_temperature_2m (°C)`) from pt2),4)) - 3,
count(`RamaGundem_temperature_2m (°C)`)
from pt2
where `RamaGundem_temperature_2m (°C)` is not null;

# ramagundem relative humidity
insert into summary_stats
select
'RamaGundem_relative_humidity_2m (%)' as col_name,
avg(`RamaGundem_relative_humidity_2m (%)`),
min(`RamaGundem_relative_humidity_2m (%)`),
max(`RamaGundem_relative_humidity_2m (%)`),
variance(`RamaGundem_relative_humidity_2m (%)`),
std(`RamaGundem_relative_humidity_2m (%)`),
avg(power((`RamaGundem_relative_humidity_2m (%)` - (select avg(`RamaGundem_relative_humidity_2m (%)`) from pt2)) / (select std(`RamaGundem_relative_humidity_2m (%)`) from pt2),3)),
avg(power((`RamaGundem_relative_humidity_2m (%)` - (select avg(`RamaGundem_relative_humidity_2m (%)`) from pt2)) / (select std(`RamaGundem_relative_humidity_2m (%)`) from pt2),4)) - 3,
count(`RamaGundem_relative_humidity_2m (%)`)
from pt2
where `RamaGundem_relative_humidity_2m (%)` is not null;

# ramagundem cloud cover
insert into summary_stats
select
'RamaGundem_cloud_cover (%)' as col_name,
avg(`RamaGundem_cloud_cover (%)`),
min(`RamaGundem_cloud_cover (%)`),
max(`RamaGundem_cloud_cover (%)`),
variance(`RamaGundem_cloud_cover (%)`),
std(`RamaGundem_cloud_cover (%)`),
avg(power((`RamaGundem_cloud_cover (%)` - (select avg(`RamaGundem_cloud_cover (%)`) from pt2)) / (select std(`RamaGundem_cloud_cover (%)`) from pt2),3)),
avg(power((`RamaGundem_cloud_cover (%)` - (select avg(`RamaGundem_cloud_cover (%)`) from pt2)) / (select std(`RamaGundem_cloud_cover (%)`) from pt2),4)) - 3,
count(`RamaGundem_cloud_cover (%)`)
from pt2
where `RamaGundem_cloud_cover (%)` is not null;

# ramagundem wind speed
insert into summary_stats
select
'RamaGundem_wind_speed_10m (km/h)' as col_name,
avg(`RamaGundem_wind_speed_10m (km/h)`),
min(`RamaGundem_wind_speed_10m (km/h)`),
max(`RamaGundem_wind_speed_10m (km/h)`),
variance(`RamaGundem_wind_speed_10m (km/h)`),
std(`RamaGundem_wind_speed_10m (km/h)`),
avg(power((`RamaGundem_wind_speed_10m (km/h)` - (select avg(`RamaGundem_wind_speed_10m (km/h)`) from pt2)) / (select std(`RamaGundem_wind_speed_10m (km/h)`) from pt2),3)),
avg(power((`RamaGundem_wind_speed_10m (km/h)` - (select avg(`RamaGundem_wind_speed_10m (km/h)`) from pt2)) / (select std(`RamaGundem_wind_speed_10m (km/h)`) from pt2),4)) - 3,
count(`RamaGundem_wind_speed_10m (km/h)`)
from pt2
where `RamaGundem_wind_speed_10m (km/h)` is not null;

# ramagundem short wave radiation
insert into summary_stats
select
'RamaGundem_shortwave_radiation (W/m²)' as col_name,
avg(`RamaGundem_shortwave_radiation (W/m²)`),
min(`RamaGundem_shortwave_radiation (W/m²)`),
max(`RamaGundem_shortwave_radiation (W/m²)`),
variance(`RamaGundem_shortwave_radiation (W/m²)`),
std(`RamaGundem_shortwave_radiation (W/m²)`),
avg(power((`RamaGundem_shortwave_radiation (W/m²)` - (select avg(`RamaGundem_shortwave_radiation (W/m²)`) from pt2)) / (select std(`RamaGundem_shortwave_radiation (W/m²)`) from pt2),3)),
avg(power((`RamaGundem_shortwave_radiation (W/m²)` - (select avg(`RamaGundem_shortwave_radiation (W/m²)`) from pt2)) / (select std(`RamaGundem_shortwave_radiation (W/m²)`) from pt2),4)) - 3,
count(`RamaGundem_shortwave_radiation (W/m²)`)
from pt2
where `RamaGundem_shortwave_radiation (W/m²)` is not null;

# vindhyachal temp
insert into summary_stats
select
'Vindhyachal_temperature_2m (°C)' as col_name,
avg(`Vindhyachal_temperature_2m (°C)`),
min(`Vindhyachal_temperature_2m (°C)`),
max(`Vindhyachal_temperature_2m (°C)`),
variance(`Vindhyachal_temperature_2m (°C)`),
std(`Vindhyachal_temperature_2m (°C)`),
avg(power((`Vindhyachal_temperature_2m (°C)` - (select avg(`Vindhyachal_temperature_2m (°C)`) from pt2)) / (select std(`Vindhyachal_temperature_2m (°C)`) from pt2),3)),
avg(power((`Vindhyachal_temperature_2m (°C)` - (select avg(`Vindhyachal_temperature_2m (°C)`) from pt2)) / (select std(`Vindhyachal_temperature_2m (°C)`) from pt2),4)) - 3,
count(`Vindhyachal_temperature_2m (°C)`)
from pt2
where `Vindhyachal_temperature_2m (°C)` is not null;

#vindhyachal relative humidity
insert into summary_stats
select
'Vindhyachal_relative_humidity_2m (%)' as col_name,
avg(`Vindhyachal_relative_humidity_2m (%)`),
min(`Vindhyachal_relative_humidity_2m (%)`),
max(`Vindhyachal_relative_humidity_2m (%)`),
variance(`Vindhyachal_relative_humidity_2m (%)`),
std(`Vindhyachal_relative_humidity_2m (%)`),
avg(power((`Vindhyachal_relative_humidity_2m (%)` - (select avg(`Vindhyachal_relative_humidity_2m (%)`) from pt2)) / (select std(`Vindhyachal_relative_humidity_2m (%)`) from pt2),3)),
avg(power((`Vindhyachal_relative_humidity_2m (%)` - (select avg(`Vindhyachal_relative_humidity_2m (%)`) from pt2)) / (select std(`Vindhyachal_relative_humidity_2m (%)`) from pt2),4)) - 3,
count(`Vindhyachal_relative_humidity_2m (%)`)
from pt2
where `Vindhyachal_relative_humidity_2m (%)` is not null;

# vindhyachal cloud cover
insert into summary_stats
select
'Vindhyachal_cloud_cover (%)' as col_name,
avg(`Vindhyachal_cloud_cover (%)`),
min(`Vindhyachal_cloud_cover (%)`),
max(`Vindhyachal_cloud_cover (%)`),
variance(`Vindhyachal_cloud_cover (%)`),
std(`Vindhyachal_cloud_cover (%)`),
avg(power((`Vindhyachal_cloud_cover (%)` - (select avg(`Vindhyachal_cloud_cover (%)`) from pt2)) / (select std(`Vindhyachal_cloud_cover (%)`) from pt2),3)),
avg(power((`Vindhyachal_cloud_cover (%)` - (select avg(`Vindhyachal_cloud_cover (%)`) from pt2)) / (select std(`Vindhyachal_cloud_cover (%)`) from pt2),4)) - 3,
count(`Vindhyachal_cloud_cover (%)`)
from pt2
where `Vindhyachal_cloud_cover (%)` is not null;

# vindhyachal wind speed
insert into summary_stats
select
'Vindhyachal_wind_speed_10m (km/h)' as col_name,
avg(`Vindhyachal_wind_speed_10m (km/h)`),
min(`Vindhyachal_wind_speed_10m (km/h)`),
max(`Vindhyachal_wind_speed_10m (km/h)`),
variance(`Vindhyachal_wind_speed_10m (km/h)`),
std(`Vindhyachal_wind_speed_10m (km/h)`),
avg(power((`Vindhyachal_wind_speed_10m (km/h)` - (select avg(`Vindhyachal_wind_speed_10m (km/h)`) from pt2)) / (select std(`Vindhyachal_wind_speed_10m (km/h)`) from pt2),3)),
avg(power((`Vindhyachal_wind_speed_10m (km/h)` - (select avg(`Vindhyachal_wind_speed_10m (km/h)`) from pt2)) / (select std(`Vindhyachal_wind_speed_10m (km/h)`) from pt2),4)) - 3,
count(`Vindhyachal_wind_speed_10m (km/h)`)
from pt2
where `Vindhyachal_wind_speed_10m (km/h)` is not null;

# vindhyachal shortwave radiation
insert into summary_stats
select
'Vindhyachal_shortwave_radiation (W/m²)' as col_name,
avg(`Vindhyachal_shortwave_radiation (W/m²)`),
min(`Vindhyachal_shortwave_radiation (W/m²)`),
max(`Vindhyachal_shortwave_radiation (W/m²)`),
variance(`Vindhyachal_shortwave_radiation (W/m²)`),
std(`Vindhyachal_shortwave_radiation (W/m²)`),
avg(power((`Vindhyachal_shortwave_radiation (W/m²)` - (select avg(`Vindhyachal_shortwave_radiation (W/m²)`) from pt2)) / (select std(`Vindhyachal_shortwave_radiation (W/m²)`) from pt2),3)),
avg(power((`Vindhyachal_shortwave_radiation (W/m²)` - (select avg(`Vindhyachal_shortwave_radiation (W/m²)`) from pt2)) / (select std(`Vindhyachal_shortwave_radiation (W/m²)`) from pt2),4)) - 3,
count(`Vindhyachal_shortwave_radiation (W/m²)`)
from pt2
where `Vindhyachal_shortwave_radiation (W/m²)` is not null;

# bhadla temp
insert into summary_stats
select
'Bhadla_temperature_2m (°C)' as col_name,
avg(`Bhadla_temperature_2m (°C)`),
min(`Bhadla_temperature_2m (°C)`),
max(`Bhadla_temperature_2m (°C)`),
variance(`Bhadla_temperature_2m (°C)`),
std(`Bhadla_temperature_2m (°C)`),
avg(power((`Bhadla_temperature_2m (°C)` - (select avg(`Bhadla_temperature_2m (°C)`) from pt2)) / (select std(`Bhadla_temperature_2m (°C)`) from pt2),3)),
avg(power((`Bhadla_temperature_2m (°C)` - (select avg(`Bhadla_temperature_2m (°C)`) from pt2)) / (select std(`Bhadla_temperature_2m (°C)`) from pt2),4)) - 3,
count(`Bhadla_temperature_2m (°C)`)
from pt2
where `Bhadla_temperature_2m (°C)` is not null;

# bhadla relative humidity
insert into summary_stats
select
'Bhadla_relative_humidity_2m (%)' as col_name,
avg(`Bhadla_relative_humidity_2m (%)`),
min(`Bhadla_relative_humidity_2m (%)`),
max(`Bhadla_relative_humidity_2m (%)`),
variance(`Bhadla_relative_humidity_2m (%)`),
std(`Bhadla_relative_humidity_2m (%)`),
avg(power((`Bhadla_relative_humidity_2m (%)` - (select avg(`Bhadla_relative_humidity_2m (%)`) from pt2)) / (select std(`Bhadla_relative_humidity_2m (%)`) from pt2),3)),
avg(power((`Bhadla_relative_humidity_2m (%)` - (select avg(`Bhadla_relative_humidity_2m (%)`) from pt2)) / (select std(`Bhadla_relative_humidity_2m (%)`) from pt2),4)) - 3,
count(`Bhadla_relative_humidity_2m (%)`)
from pt2
where `Bhadla_relative_humidity_2m (%)` is not null;

# bhadla cloud cover
insert into summary_stats
select
'Bhadla_cloud_cover (%)' as col_name,
avg(`Bhadla_cloud_cover (%)`),
min(`Bhadla_cloud_cover (%)`),
max(`Bhadla_cloud_cover (%)`),
variance(`Bhadla_cloud_cover (%)`),
std(`Bhadla_cloud_cover (%)`),
avg(power((`Bhadla_cloud_cover (%)` - (select avg(`Bhadla_cloud_cover (%)`) from pt2)) / (select std(`Bhadla_cloud_cover (%)`) from pt2),3)),
avg(power((`Bhadla_cloud_cover (%)` - (select avg(`Bhadla_cloud_cover (%)`) from pt2)) / (select std(`Bhadla_cloud_cover (%)`) from pt2),4)) - 3,
count(`Bhadla_cloud_cover (%)`)
from pt2
where `Bhadla_cloud_cover (%)` is not null;

# bhadla wind speed
insert into summary_stats
select
'Bhadla_wind_speed_10m (km/h)' as col_name,
avg(`Bhadla_wind_speed_10m (km/h)`),
min(`Bhadla_wind_speed_10m (km/h)`),
max(`Bhadla_wind_speed_10m (km/h)`),
variance(`Bhadla_wind_speed_10m (km/h)`),
std(`Bhadla_wind_speed_10m (km/h)`),
avg(power((`Bhadla_wind_speed_10m (km/h)` - (select avg(`Bhadla_wind_speed_10m (km/h)`) from pt2)) / (select std(`Bhadla_wind_speed_10m (km/h)`) from pt2),3)),
avg(power((`Bhadla_wind_speed_10m (km/h)` - (select avg(`Bhadla_wind_speed_10m (km/h)`) from pt2)) / (select std(`Bhadla_wind_speed_10m (km/h)`) from pt2),4)) - 3,
count(`Bhadla_wind_speed_10m (km/h)`)
from pt2
where `Bhadla_wind_speed_10m (km/h)` is not null;

# bhadla shortwave radiation
insert into summary_stats
select
'Bhadla_shortwave_radiation (W/m²)' as col_name,
avg(`Bhadla_shortwave_radiation (W/m²)`),
min(`Bhadla_shortwave_radiation (W/m²)`),
max(`Bhadla_shortwave_radiation (W/m²)`),
variance(`Bhadla_shortwave_radiation (W/m²)`),
std(`Bhadla_shortwave_radiation (W/m²)`),
avg(power((`Bhadla_shortwave_radiation (W/m²)` - (select avg(`Bhadla_shortwave_radiation (W/m²)`) from pt2)) / (select std(`Bhadla_shortwave_radiation (W/m²)`) from pt2),3)),
avg(power((`Bhadla_shortwave_radiation (W/m²)` - (select avg(`Bhadla_shortwave_radiation (W/m²)`) from pt2)) / (select std(`Bhadla_shortwave_radiation (W/m²)`) from pt2),4)) - 3,
count(`Bhadla_shortwave_radiation (W/m²)`)
from pt2
where `Bhadla_shortwave_radiation (W/m²)` is not null;

#Akaltara temp
insert into summary_stats
select
'Akaltara_temperature_2m (°C)' as col_name,
avg(`Akaltara_temperature_2m (°C)`),
min(`Akaltara_temperature_2m (°C)`),
max(`Akaltara_temperature_2m (°C)`),
variance(`Akaltara_temperature_2m (°C)`),
std(`Akaltara_temperature_2m (°C)`),
avg(power((`Akaltara_temperature_2m (°C)` - (select avg(`Akaltara_temperature_2m (°C)`) from pt2)) / (select std(`Akaltara_temperature_2m (°C)`) from pt2),3)),
avg(power((`Akaltara_temperature_2m (°C)` - (select avg(`Akaltara_temperature_2m (°C)`) from pt2)) / (select std(`Akaltara_temperature_2m (°C)`) from pt2),4)) - 3,
count(`Akaltara_temperature_2m (°C)`)
from pt2
where `Akaltara_temperature_2m (°C)` is not null;

#akaltara relative humidity
insert into summary_stats
select
'Akaltara_relative_humidity_2m (%)' as col_name,
avg(`Akaltara_relative_humidity_2m (%)`),
min(`Akaltara_relative_humidity_2m (%)`),
max(`Akaltara_relative_humidity_2m (%)`),
variance(`Akaltara_relative_humidity_2m (%)`),
std(`Akaltara_relative_humidity_2m (%)`),
avg(power((`Akaltara_relative_humidity_2m (%)` - (select avg(`Akaltara_relative_humidity_2m (%)`) from pt2)) / (select std(`Akaltara_relative_humidity_2m (%)`) from pt2),3)),
avg(power((`Akaltara_relative_humidity_2m (%)` - (select avg(`Akaltara_relative_humidity_2m (%)`) from pt2)) / (select std(`Akaltara_relative_humidity_2m (%)`) from pt2),4)) - 3,
count(`Akaltara_relative_humidity_2m (%)`)
from pt2
where `Akaltara_relative_humidity_2m (%)` is not null;

# akaltara cloud cover
insert into summary_stats
select
'Akaltara_cloud_cover (%)' as col_name,
avg(`Akaltara_cloud_cover (%)`),
min(`Akaltara_cloud_cover (%)`),
max(`Akaltara_cloud_cover (%)`),
variance(`Akaltara_cloud_cover (%)`),
std(`Akaltara_cloud_cover (%)`),
avg(power((`Akaltara_cloud_cover (%)` - (select avg(`Akaltara_cloud_cover (%)`) from pt2)) / (select std(`Akaltara_cloud_cover (%)`) from pt2),3)),
avg(power((`Akaltara_cloud_cover (%)` - (select avg(`Akaltara_cloud_cover (%)`) from pt2)) / (select std(`Akaltara_cloud_cover (%)`) from pt2),4)) - 3,
count(`Akaltara_cloud_cover (%)`)
from pt2
where `Akaltara_cloud_cover (%)` is not null;


# akaltara wind speed
insert into summary_stats
select
'Akaltara_wind_speed_10m (km/h)' as col_name,
avg(`Akaltara_wind_speed_10m (km/h)`),
min(`Akaltara_wind_speed_10m (km/h)`),
max(`Akaltara_wind_speed_10m (km/h)`),
variance(`Akaltara_wind_speed_10m (km/h)`),
std(`Akaltara_wind_speed_10m (km/h)`),
avg(power((`Akaltara_wind_speed_10m (km/h)` - (select avg(`Akaltara_wind_speed_10m (km/h)`) from pt2)) / (select std(`Akaltara_wind_speed_10m (km/h)`) from pt2),3)),
avg(power((`Akaltara_wind_speed_10m (km/h)` - (select avg(`Akaltara_wind_speed_10m (km/h)`) from pt2)) / (select std(`Akaltara_wind_speed_10m (km/h)`) from pt2),4)) - 3,
count(`Akaltara_wind_speed_10m (km/h)`)
from pt2
where `Akaltara_wind_speed_10m (km/h)` is not null;

# akaltara shortwave radiation
insert into summary_stats
select
'Akaltara_shortwave_radiation (W/m²)' as col_name,
avg(`Akaltara_shortwave_radiation (W/m²)`),
min(`Akaltara_shortwave_radiation (W/m²)`),
max(`Akaltara_shortwave_radiation (W/m²)`),
variance(`Akaltara_shortwave_radiation (W/m²)`),
std(`Akaltara_shortwave_radiation (W/m²)`),
avg(power((`Akaltara_shortwave_radiation (W/m²)` - (select avg(`Akaltara_shortwave_radiation (W/m²)`) from pt2)) / (select std(`Akaltara_shortwave_radiation (W/m²)`) from pt2),3)),
avg(power((`Akaltara_shortwave_radiation (W/m²)` - (select avg(`Akaltara_shortwave_radiation (W/m²)`) from pt2)) / (select std(`Akaltara_shortwave_radiation (W/m²)`) from pt2),4)) - 3,
count(`Akaltara_shortwave_radiation (W/m²)`)
from pt2
where `Akaltara_shortwave_radiation (W/m²)` is not null;

# Khavda temp
insert into summary_stats
select
'Khavda_temperature_2m (°C)' as col_name,
avg(`Khavda_temperature_2m (°C)`),
min(`Khavda_temperature_2m (°C)`),
max(`Khavda_temperature_2m (°C)`),
variance(`Khavda_temperature_2m (°C)`),
std(`Khavda_temperature_2m (°C)`),
avg(power((`Khavda_temperature_2m (°C)` - (select avg(`Khavda_temperature_2m (°C)`) from pt2)) / (select std(`Khavda_temperature_2m (°C)`) from pt2),3)),
avg(power((`Khavda_temperature_2m (°C)` - (select avg(`Khavda_temperature_2m (°C)`) from pt2)) / (select std(`Khavda_temperature_2m (°C)`) from pt2),4)) - 3,
count(`Khavda_temperature_2m (°C)`)
from pt2
where `Khavda_temperature_2m (°C)` is not null;

# khavda relative humidity
insert into summary_stats
select
'Khavda_relative_humidity_2m (%)' as col_name,
avg(`Khavda_relative_humidity_2m (%)`),
min(`Khavda_relative_humidity_2m (%)`),
max(`Khavda_relative_humidity_2m (%)`),
variance(`Khavda_relative_humidity_2m (%)`),
std(`Khavda_relative_humidity_2m (%)`),
avg(power((`Khavda_relative_humidity_2m (%)` - (select avg(`Khavda_relative_humidity_2m (%)`) from pt2)) / (select std(`Khavda_relative_humidity_2m (%)`) from pt2),3)),
avg(power((`Khavda_relative_humidity_2m (%)` - (select avg(`Khavda_relative_humidity_2m (%)`) from pt2)) / (select std(`Khavda_relative_humidity_2m (%)`) from pt2),4)) - 3,
count(`Khavda_relative_humidity_2m (%)`)
from pt2
where `Khavda_relative_humidity_2m (%)` is not null;

# khavda cloud cover
insert into summary_stats
select
'Khavda_cloud_cover (%)' as col_name,
avg(`Khavda_cloud_cover (%)`),
min(`Khavda_cloud_cover (%)`),
max(`Khavda_cloud_cover (%)`),
variance(`Khavda_cloud_cover (%)`),
std(`Khavda_cloud_cover (%)`),
avg(power((`Khavda_cloud_cover (%)` - (select avg(`Khavda_cloud_cover (%)`) from pt2)) / (select std(`Khavda_cloud_cover (%)`) from pt2),3)),
avg(power((`Khavda_cloud_cover (%)` - (select avg(`Khavda_cloud_cover (%)`) from pt2)) / (select std(`Khavda_cloud_cover (%)`) from pt2),4)) - 3,
count(`Khavda_cloud_cover (%)`)
from pt2
where `Khavda_cloud_cover (%)` is not null;

# khavda wind speed
insert into summary_stats
select
'Khavda_wind_speed_10m (km/h)' as col_name,
avg(`Khavda_wind_speed_10m (km/h)`),
min(`Khavda_wind_speed_10m (km/h)`),
max(`Khavda_wind_speed_10m (km/h)`),
variance(`Khavda_wind_speed_10m (km/h)`),
std(`Khavda_wind_speed_10m (km/h)`),
avg(power((`Khavda_wind_speed_10m (km/h)` - (select avg(`Khavda_wind_speed_10m (km/h)`) from pt2)) / (select std(`Khavda_wind_speed_10m (km/h)`) from pt2),3)),
avg(power((`Khavda_wind_speed_10m (km/h)` - (select avg(`Khavda_wind_speed_10m (km/h)`) from pt2)) / (select std(`Khavda_wind_speed_10m (km/h)`) from pt2),4)) - 3,
count(`Khavda_wind_speed_10m (km/h)`)
from pt2
where `Khavda_wind_speed_10m (km/h)` is not null;

# khavda shortwave radiation
insert into summary_stats
select
'Khavda_shortwave_radiation (W/m²)' as col_name,
avg(`Khavda_shortwave_radiation (W/m²)`),
min(`Khavda_shortwave_radiation (W/m²)`),
max(`Khavda_shortwave_radiation (W/m²)`),
variance(`Khavda_shortwave_radiation (W/m²)`),
std(`Khavda_shortwave_radiation (W/m²)`),
avg(power((`Khavda_shortwave_radiation (W/m²)` - (select avg(`Khavda_shortwave_radiation (W/m²)`) from pt2)) / (select std(`Khavda_shortwave_radiation (W/m²)`) from pt2),3)),
avg(power((`Khavda_shortwave_radiation (W/m²)` - (select avg(`Khavda_shortwave_radiation (W/m²)`) from pt2)) / (select std(`Khavda_shortwave_radiation (W/m²)`) from pt2),4)) - 3,
count(`Khavda_shortwave_radiation (W/m²)`)
from pt2
where `Khavda_shortwave_radiation (W/m²)` is not null;

# muppandal temp
insert into summary_stats
select
'Muppandal_temperature_2m (°C)' as col_name,
avg(`Muppandal_temperature_2m (°C)`),
min(`Muppandal_temperature_2m (°C)`),
max(`Muppandal_temperature_2m (°C)`),
variance(`Muppandal_temperature_2m (°C)`),
std(`Muppandal_temperature_2m (°C)`),
avg(power((`Muppandal_temperature_2m (°C)` - (select avg(`Muppandal_temperature_2m (°C)`) from pt2)) / (select std(`Muppandal_temperature_2m (°C)`) from pt2),3)),
avg(power((`Muppandal_temperature_2m (°C)` - (select avg(`Muppandal_temperature_2m (°C)`) from pt2)) / (select std(`Muppandal_temperature_2m (°C)`) from pt2),4)) - 3,
count(`Muppandal_temperature_2m (°C)`)
from pt2
where `Muppandal_temperature_2m (°C)` is not null;

# muppandal relative humidity
insert into summary_stats
select
'Muppandal_relative_humidity_2m (%)' as col_name,
avg(`Muppandal_relative_humidity_2m (%)`),
min(`Muppandal_relative_humidity_2m (%)`),
max(`Muppandal_relative_humidity_2m (%)`),
variance(`Muppandal_relative_humidity_2m (%)`),
std(`Muppandal_relative_humidity_2m (%)`),
avg(power((`Muppandal_relative_humidity_2m (%)` - (select avg(`Muppandal_relative_humidity_2m (%)`) from pt2)) / (select std(`Muppandal_relative_humidity_2m (%)`) from pt2),3)),
avg(power((`Muppandal_relative_humidity_2m (%)` - (select avg(`Muppandal_relative_humidity_2m (%)`) from pt2)) / (select std(`Muppandal_relative_humidity_2m (%)`) from pt2),4)) - 3,
count(`Muppandal_relative_humidity_2m (%)`)
from pt2
where `Muppandal_relative_humidity_2m (%)` is not null;

# muppandal cloud cover
insert into summary_stats
select
'Muppandal_cloud_cover (%)' as col_name,
avg(`Muppandal_cloud_cover (%)`),
min(`Muppandal_cloud_cover (%)`),
max(`Muppandal_cloud_cover (%)`),
variance(`Muppandal_cloud_cover (%)`),
std(`Muppandal_cloud_cover (%)`),
avg(power((`Muppandal_cloud_cover (%)` - (select avg(`Muppandal_cloud_cover (%)`) from pt2)) / (select std(`Muppandal_cloud_cover (%)`) from pt2),3)),
avg(power((`Muppandal_cloud_cover (%)` - (select avg(`Muppandal_cloud_cover (%)`) from pt2)) / (select std(`Muppandal_cloud_cover (%)`) from pt2),4)) - 3,
count(`Muppandal_cloud_cover (%)`)
from pt2
where `Muppandal_cloud_cover (%)` is not null;

# muppandal wind speed
insert into summary_stats
select
'Muppandal_wind_speed_10m (km/h)' as col_name,
avg(`Muppandal_wind_speed_10m (km/h)`),
min(`Muppandal_wind_speed_10m (km/h)`),
max(`Muppandal_wind_speed_10m (km/h)`),
variance(`Muppandal_wind_speed_10m (km/h)`),
std(`Muppandal_wind_speed_10m (km/h)`),
avg(power((`Muppandal_wind_speed_10m (km/h)` - (select avg(`Muppandal_wind_speed_10m (km/h)`) from pt2)) / (select std(`Muppandal_wind_speed_10m (km/h)`) from pt2),3)),
avg(power((`Muppandal_wind_speed_10m (km/h)` - (select avg(`Muppandal_wind_speed_10m (km/h)`) from pt2)) / (select std(`Muppandal_wind_speed_10m (km/h)`) from pt2),4)) - 3,
count(`Muppandal_wind_speed_10m (km/h)`)
from pt2
where `Muppandal_wind_speed_10m (km/h)` is not null;

# muppandal shortwave radiation
insert into summary_stats
select
'Muppandal_shortwave_radiation (W/m²)' as col_name,
avg(`Muppandal_shortwave_radiation (W/m²)`),
min(`Muppandal_shortwave_radiation (W/m²)`),
max(`Muppandal_shortwave_radiation (W/m²)`),
variance(`Muppandal_shortwave_radiation (W/m²)`),
std(`Muppandal_shortwave_radiation (W/m²)`),
avg(power((`Muppandal_shortwave_radiation (W/m²)` - (select avg(`Muppandal_shortwave_radiation (W/m²)`) from pt2)) / (select std(`Muppandal_shortwave_radiation (W/m²)`) from pt2),3)),
avg(power((`Muppandal_shortwave_radiation (W/m²)` - (select avg(`Muppandal_shortwave_radiation (W/m²)`) from pt2)) / (select std(`Muppandal_shortwave_radiation (W/m²)`) from pt2),4)) - 3,
count(`Muppandal_shortwave_radiation (W/m²)`)
from pt2
where `Muppandal_shortwave_radiation (W/m²)` is not null;

# srisailam temp
insert into summary_stats
select
'Srisailam_temperature_2m (°C)' as col_name,
avg(`Srisailam_temperature_2m (°C)`),
min(`Srisailam_temperature_2m (°C)`),
max(`Srisailam_temperature_2m (°C)`),
variance(`Srisailam_temperature_2m (°C)`),
std(`Srisailam_temperature_2m (°C)`),
avg(power((`Srisailam_temperature_2m (°C)` - (select avg(`Srisailam_temperature_2m (°C)`) from pt2)) / (select std(`Srisailam_temperature_2m (°C)`) from pt2),3)),
avg(power((`Srisailam_temperature_2m (°C)` - (select avg(`Srisailam_temperature_2m (°C)`) from pt2)) / (select std(`Srisailam_temperature_2m (°C)`) from pt2),4)) - 3,
count(`Srisailam_temperature_2m (°C)`)
from pt2
where `Srisailam_temperature_2m (°C)` is not null;

# srisailam relative humidity
insert into summary_stats
select
'Srisailam_relative_humidity_2m (%)' as col_name,
avg(`Srisailam_relative_humidity_2m (%)`),
min(`Srisailam_relative_humidity_2m (%)`),
max(`Srisailam_relative_humidity_2m (%)`),
variance(`Srisailam_relative_humidity_2m (%)`),
std(`Srisailam_relative_humidity_2m (%)`),
avg(power((`Srisailam_relative_humidity_2m (%)` - (select avg(`Srisailam_relative_humidity_2m (%)`) from pt2)) / (select std(`Srisailam_relative_humidity_2m (%)`) from pt2),3)),
avg(power((`Srisailam_relative_humidity_2m (%)` - (select avg(`Srisailam_relative_humidity_2m (%)`) from pt2)) / (select std(`Srisailam_relative_humidity_2m (%)`) from pt2),4)) - 3,
count(`Srisailam_relative_humidity_2m (%)`)
from pt2
where `Srisailam_relative_humidity_2m (%)` is not null;

# srisailam cloud cover
insert into summary_stats
select
'Srisailam_cloud_cover (%)' as col_name,
avg(`Srisailam_cloud_cover (%)`),
min(`Srisailam_cloud_cover (%)`),
max(`Srisailam_cloud_cover (%)`),
variance(`Srisailam_cloud_cover (%)`),
std(`Srisailam_cloud_cover (%)`),
avg(power((`Srisailam_cloud_cover (%)` - (select avg(`Srisailam_cloud_cover (%)`) from pt2)) / (select std(`Srisailam_cloud_cover (%)`) from pt2),3)),
avg(power((`Srisailam_cloud_cover (%)` - (select avg(`Srisailam_cloud_cover (%)`) from pt2)) / (select std(`Srisailam_cloud_cover (%)`) from pt2),4)) - 3,
count(`Srisailam_cloud_cover (%)`)
from pt2
where `Srisailam_cloud_cover (%)` is not null;

# srisailam wind speed
insert into summary_stats
select
'Srisailam_wind_speed_10m (km/h)' as col_name,
avg(`Srisailam_wind_speed_10m (km/h)`),
min(`Srisailam_wind_speed_10m (km/h)`),
max(`Srisailam_wind_speed_10m (km/h)`),
variance(`Srisailam_wind_speed_10m (km/h)`),
std(`Srisailam_wind_speed_10m (km/h)`),
avg(power((`Srisailam_wind_speed_10m (km/h)` - (select avg(`Srisailam_wind_speed_10m (km/h)`) from pt2)) / (select std(`Srisailam_wind_speed_10m (km/h)`) from pt2),3)),
avg(power((`Srisailam_wind_speed_10m (km/h)` - (select avg(`Srisailam_wind_speed_10m (km/h)`) from pt2)) / (select std(`Srisailam_wind_speed_10m (km/h)`) from pt2),4)) - 3,
count(`Srisailam_wind_speed_10m (km/h)`)
from pt2
where `Srisailam_wind_speed_10m (km/h)` is not null;

# srisailam shortwave radiation
insert into summary_stats
select
'Srisailam_shortwave_radiation (W/m²)' as col_name,
avg(`Srisailam_shortwave_radiation (W/m²)`),
min(`Srisailam_shortwave_radiation (W/m²)`),
max(`Srisailam_shortwave_radiation (W/m²)`),
variance(`Srisailam_shortwave_radiation (W/m²)`),
std(`Srisailam_shortwave_radiation (W/m²)`),
avg(power((`Srisailam_shortwave_radiation (W/m²)` - (select avg(`Srisailam_shortwave_radiation (W/m²)`) from pt2)) / (select std(`Srisailam_shortwave_radiation (W/m²)`) from pt2),3)),
avg(power((`Srisailam_shortwave_radiation (W/m²)` - (select avg(`Srisailam_shortwave_radiation (W/m²)`) from pt2)) / (select std(`Srisailam_shortwave_radiation (W/m²)`) from pt2),4)) - 3,
count(`Srisailam_shortwave_radiation (W/m²)`)
from pt2
where `Srisailam_shortwave_radiation (W/m²)` is not null;

# Tehri temp
insert into summary_stats
select
'Tehri_temperature_2m (°C)' as col_name,
avg(`Tehri_temperature_2m (°C)`),
min(`Tehri_temperature_2m (°C)`),
max(`Tehri_temperature_2m (°C)`),
variance(`Tehri_temperature_2m (°C)`),
std(`Tehri_temperature_2m (°C)`),
avg(power((`Tehri_temperature_2m (°C)` - (select avg(`Tehri_temperature_2m (°C)`) from pt2)) / (select std(`Tehri_temperature_2m (°C)`) from pt2),3)),
avg(power((`Tehri_temperature_2m (°C)` - (select avg(`Tehri_temperature_2m (°C)`) from pt2)) / (select std(`Tehri_temperature_2m (°C)`) from pt2),4)) - 3,
count(`Tehri_temperature_2m (°C)`)
from pt2
where `Tehri_temperature_2m (°C)` is not null;

# Tehri relative humidity
insert into summary_stats
select
'Tehri_relative_humidity_2m (%)' as col_name,
avg(`Tehri_relative_humidity_2m (%)`),
min(`Tehri_relative_humidity_2m (%)`),
max(`Tehri_relative_humidity_2m (%)`),
variance(`Tehri_relative_humidity_2m (%)`),
std(`Tehri_relative_humidity_2m (%)`),
avg(power((`Tehri_relative_humidity_2m (%)` - (select avg(`Tehri_relative_humidity_2m (%)`) from pt2)) / (select std(`Tehri_relative_humidity_2m (%)`) from pt2),3)),
avg(power((`Tehri_relative_humidity_2m (%)` - (select avg(`Tehri_relative_humidity_2m (%)`) from pt2)) / (select std(`Tehri_relative_humidity_2m (%)`) from pt2),4)) - 3,
count(`Tehri_relative_humidity_2m (%)`)
from pt2
where `Tehri_relative_humidity_2m (%)` is not null;

# Tehri cloud cover
insert into summary_stats
select
'Tehri_cloud_cover (%)' as col_name,
avg(`Tehri_cloud_cover (%)`),
min(`Tehri_cloud_cover (%)`),
max(`Tehri_cloud_cover (%)`),
variance(`Tehri_cloud_cover (%)`),
std(`Tehri_cloud_cover (%)`),
avg(power((`Tehri_cloud_cover (%)` - (select avg(`Tehri_cloud_cover (%)`) from pt2)) / (select std(`Tehri_cloud_cover (%)`) from pt2),3)),
avg(power((`Tehri_cloud_cover (%)` - (select avg(`Tehri_cloud_cover (%)`) from pt2)) / (select std(`Tehri_cloud_cover (%)`) from pt2),4)) - 3,
count(`Tehri_cloud_cover (%)`)
from pt2
where `Tehri_cloud_cover (%)` is not null;

# Tehri wind speed
insert into summary_stats
select
'Tehri_wind_speed_10m (km/h)' as col_name,
avg(`Tehri_wind_speed_10m (km/h)`),
min(`Tehri_wind_speed_10m (km/h)`),
max(`Tehri_wind_speed_10m (km/h)`),
variance(`Tehri_wind_speed_10m (km/h)`),
std(`Tehri_wind_speed_10m (km/h)`),
avg(power((`Tehri_wind_speed_10m (km/h)` - (select avg(`Tehri_wind_speed_10m (km/h)`) from pt2)) / (select std(`Tehri_wind_speed_10m (km/h)`) from pt2),3)),
avg(power((`Tehri_wind_speed_10m (km/h)` - (select avg(`Tehri_wind_speed_10m (km/h)`) from pt2)) / (select std(`Tehri_wind_speed_10m (km/h)`) from pt2),4)) - 3,
count(`Tehri_wind_speed_10m (km/h)`)
from pt2
where `Tehri_wind_speed_10m (km/h)` is not null;

# Tehri shortwave radiation
insert into summary_stats
select
'Tehri_shortwave_radiation (W/m²)' as col_name,
avg(`Tehri_shortwave_radiation (W/m²)`),
min(`Tehri_shortwave_radiation (W/m²)`),
max(`Tehri_shortwave_radiation (W/m²)`),
variance(`Tehri_shortwave_radiation (W/m²)`),
std(`Tehri_shortwave_radiation (W/m²)`),
avg(power((`Tehri_shortwave_radiation (W/m²)` - (select avg(`Tehri_shortwave_radiation (W/m²)`) from pt2)) / (select std(`Tehri_shortwave_radiation (W/m²)`) from pt2),3)),
avg(power((`Tehri_shortwave_radiation (W/m²)` - (select avg(`Tehri_shortwave_radiation (W/m²)`) from pt2)) / (select std(`Tehri_shortwave_radiation (W/m²)`) from pt2),4)) - 3,
count(`Tehri_shortwave_radiation (W/m²)`)
from pt2
where `Tehri_shortwave_radiation (W/m²)` is not null;

# Bangalore temp
insert into summary_stats
select
'Blr_temperature_2m (°C)' as col_name,
avg(`Blr_temperature_2m (°C)`),
min(`Blr_temperature_2m (°C)`),
max(`Blr_temperature_2m (°C)`),
variance(`Blr_temperature_2m (°C)`),
std(`Blr_temperature_2m (°C)`),
avg(power((`Blr_temperature_2m (°C)` - (select avg(`Blr_temperature_2m (°C)`) from pt2)) / (select std(`Blr_temperature_2m (°C)`) from pt2),3)),
avg(power((`Blr_temperature_2m (°C)` - (select avg(`Blr_temperature_2m (°C)`) from pt2)) / (select std(`Blr_temperature_2m (°C)`) from pt2),4)) - 3,
count(`Blr_temperature_2m (°C)`)
from pt2
where `Blr_temperature_2m (°C)` is not null;

# Bangalore relative humidity
insert into summary_stats
select
'Blr_relative_humidity_2m (%)' as col_name,
avg(`Blr_relative_humidity_2m (%)`),
min(`Blr_relative_humidity_2m (%)`),
max(`Blr_relative_humidity_2m (%)`),
variance(`Blr_relative_humidity_2m (%)`),
std(`Blr_relative_humidity_2m (%)`),
avg(power((`Blr_relative_humidity_2m (%)` - (select avg(`Blr_relative_humidity_2m (%)`) from pt2)) / (select std(`Blr_relative_humidity_2m (%)`) from pt2),3)),
avg(power((`Blr_relative_humidity_2m (%)` - (select avg(`Blr_relative_humidity_2m (%)`) from pt2)) / (select std(`Blr_relative_humidity_2m (%)`) from pt2),4)) - 3,
count(`Blr_relative_humidity_2m (%)`)
from pt2
where `Blr_relative_humidity_2m (%)` is not null;

# Bangalore cloud cover
insert into summary_stats
select
'Blr_cloud_cover (%)' as col_name,
avg(`Blr_cloud_cover (%)`),
min(`Blr_cloud_cover (%)`),
max(`Blr_cloud_cover (%)`),
variance(`Blr_cloud_cover (%)`),
std(`Blr_cloud_cover (%)`),
avg(power((`Blr_cloud_cover (%)` - (select avg(`Blr_cloud_cover (%)`) from pt2)) / (select std(`Blr_cloud_cover (%)`) from pt2),3)),
avg(power((`Blr_cloud_cover (%)` - (select avg(`Blr_cloud_cover (%)`) from pt2)) / (select std(`Blr_cloud_cover (%)`) from pt2),4)) - 3,
count(`Blr_cloud_cover (%)`)
from pt2
where `Blr_cloud_cover (%)` is not null;

# Bangalore wind speed
insert into summary_stats
select
'Blr_wind_speed_10m (km/h)' as col_name,
avg(`Blr_wind_speed_10m (km/h)`),
min(`Blr_wind_speed_10m (km/h)`),
max(`Blr_wind_speed_10m (km/h)`),
variance(`Blr_wind_speed_10m (km/h)`),
std(`Blr_wind_speed_10m (km/h)`),
avg(power((`Blr_wind_speed_10m (km/h)` - (select avg(`Blr_wind_speed_10m (km/h)`) from pt2)) / (select std(`Blr_wind_speed_10m (km/h)`) from pt2),3)),
avg(power((`Blr_wind_speed_10m (km/h)` - (select avg(`Blr_wind_speed_10m (km/h)`) from pt2)) / (select std(`Blr_wind_speed_10m (km/h)`) from pt2),4)) - 3,
count(`Blr_wind_speed_10m (km/h)`)
from pt2
where `Blr_wind_speed_10m (km/h)` is not null;

# Bangalore shortwave radiation
insert into summary_stats
select
'Blr_shortwave_radiation (W/m²)' as col_name,
avg(`Blr_shortwave_radiation (W/m²)`),
min(`Blr_shortwave_radiation (W/m²)`),
max(`Blr_shortwave_radiation (W/m²)`),
variance(`Blr_shortwave_radiation (W/m²)`),
std(`Blr_shortwave_radiation (W/m²)`),
avg(power((`Blr_shortwave_radiation (W/m²)` - (select avg(`Blr_shortwave_radiation (W/m²)`) from pt2)) / (select std(`Blr_shortwave_radiation (W/m²)`) from pt2),3)),
avg(power((`Blr_shortwave_radiation (W/m²)` - (select avg(`Blr_shortwave_radiation (W/m²)`) from pt2)) / (select std(`Blr_shortwave_radiation (W/m²)`) from pt2),4)) - 3,
count(`Blr_shortwave_radiation (W/m²)`)
from pt2
where `Blr_shortwave_radiation (W/m²)` is not null;

# Chennai temp
insert into summary_stats
select
'Chn_temperature_2m (°C)' as col_name,
avg(`Chn_temperature_2m (°C)`),
min(`Chn_temperature_2m (°C)`),
max(`Chn_temperature_2m (°C)`),
variance(`Chn_temperature_2m (°C)`),
std(`Chn_temperature_2m (°C)`),
avg(power((`Chn_temperature_2m (°C)` - (select avg(`Chn_temperature_2m (°C)`) from pt2)) / (select std(`Chn_temperature_2m (°C)`) from pt2),3)),
avg(power((`Chn_temperature_2m (°C)` - (select avg(`Chn_temperature_2m (°C)`) from pt2)) / (select std(`Chn_temperature_2m (°C)`) from pt2),4)) - 3,
count(`Chn_temperature_2m (°C)`)
from pt2
where `Chn_temperature_2m (°C)` is not null;


# Chennai relative humidity
insert into summary_stats
select
'Chn_relative_humidity_2m (%)' as col_name,
avg(`Chn_relative_humidity_2m (%)`),
min(`Chn_relative_humidity_2m (%)`),
max(`Chn_relative_humidity_2m (%)`),
variance(`Chn_relative_humidity_2m (%)`),
std(`Chn_relative_humidity_2m (%)`),
avg(power((`Chn_relative_humidity_2m (%)` - (select avg(`Chn_relative_humidity_2m (%)`) from pt2)) / (select std(`Chn_relative_humidity_2m (%)`) from pt2),3)),
avg(power((`Chn_relative_humidity_2m (%)` - (select avg(`Chn_relative_humidity_2m (%)`) from pt2)) / (select std(`Chn_relative_humidity_2m (%)`) from pt2),4)) - 3,
count(`Chn_relative_humidity_2m (%)`)
from pt2
where `Chn_relative_humidity_2m (%)` is not null;

# Chennai cloud cover
insert into summary_stats
select
'Chn_cloud_cover (%)' as col_name,
avg(`Chn_cloud_cover (%)`),
min(`Chn_cloud_cover (%)`),
max(`Chn_cloud_cover (%)`),
variance(`Chn_cloud_cover (%)`),
std(`Chn_cloud_cover (%)`),
avg(power((`Chn_cloud_cover (%)` - (select avg(`Chn_cloud_cover (%)`) from pt2)) / (select std(`Chn_cloud_cover (%)`) from pt2),3)),
avg(power((`Chn_cloud_cover (%)` - (select avg(`Chn_cloud_cover (%)`) from pt2)) / (select std(`Chn_cloud_cover (%)`) from pt2),4)) - 3,
count(`Chn_cloud_cover (%)`)
from pt2
where `Chn_cloud_cover (%)` is not null;

# Chennai wind speed
insert into summary_stats
select
'Chn_wind_speed_10m (km/h)' as col_name,
avg(`Chn_wind_speed_10m (km/h)`),
min(`Chn_wind_speed_10m (km/h)`),
max(`Chn_wind_speed_10m (km/h)`),
variance(`Chn_wind_speed_10m (km/h)`),
std(`Chn_wind_speed_10m (km/h)`),
avg(power((`Chn_wind_speed_10m (km/h)` - (select avg(`Chn_wind_speed_10m (km/h)`) from pt2)) / (select std(`Chn_wind_speed_10m (km/h)`) from pt2),3)),
avg(power((`Chn_wind_speed_10m (km/h)` - (select avg(`Chn_wind_speed_10m (km/h)`) from pt2)) / (select std(`Chn_wind_speed_10m (km/h)`) from pt2),4)) - 3,
count(`Chn_wind_speed_10m (km/h)`)
from pt2
where `Chn_wind_speed_10m (km/h)` is not null;

# Chennai shortwave radiation
insert into summary_stats
select
'Chn_shortwave_radiation (W/m²)' as col_name,
avg(`Chn_shortwave_radiation (W/m²)`),
min(`Chn_shortwave_radiation (W/m²)`),
max(`Chn_shortwave_radiation (W/m²)`),
variance(`Chn_shortwave_radiation (W/m²)`),
std(`Chn_shortwave_radiation (W/m²)`),
avg(power((`Chn_shortwave_radiation (W/m²)` - (select avg(`Chn_shortwave_radiation (W/m²)`) from pt2)) / (select std(`Chn_shortwave_radiation (W/m²)`) from pt2),3)),
avg(power((`Chn_shortwave_radiation (W/m²)` - (select avg(`Chn_shortwave_radiation (W/m²)`) from pt2)) / (select std(`Chn_shortwave_radiation (W/m²)`) from pt2),4)) - 3,
count(`Chn_shortwave_radiation (W/m²)`)
from pt2
where `Chn_shortwave_radiation (W/m²)` is not null;

# Delhi temp
insert into summary_stats
select
'Delhi_temperature_2m (°C)' as col_name,
avg(`Delhi_temperature_2m (°C)`),
min(`Delhi_temperature_2m (°C)`),
max(`Delhi_temperature_2m (°C)`),
variance(`Delhi_temperature_2m (°C)`),
std(`Delhi_temperature_2m (°C)`),
avg(power((`Delhi_temperature_2m (°C)` - (select avg(`Delhi_temperature_2m (°C)`) from pt2)) / (select std(`Delhi_temperature_2m (°C)`) from pt2),3)),
avg(power((`Delhi_temperature_2m (°C)` - (select avg(`Delhi_temperature_2m (°C)`) from pt2)) / (select std(`Delhi_temperature_2m (°C)`) from pt2),4)) - 3,
count(`Delhi_temperature_2m (°C)`)
from pt2
where `Delhi_temperature_2m (°C)` is not null;

# Delhi relative humidity
insert into summary_stats
select
'Delhi_relative_humidity_2m (%)' as col_name,
avg(`Delhi_relative_humidity_2m (%)`),
min(`Delhi_relative_humidity_2m (%)`),
max(`Delhi_relative_humidity_2m (%)`),
variance(`Delhi_relative_humidity_2m (%)`),
std(`Delhi_relative_humidity_2m (%)`),
avg(power((`Delhi_relative_humidity_2m (%)` - (select avg(`Delhi_relative_humidity_2m (%)`) from pt2)) / (select std(`Delhi_relative_humidity_2m (%)`) from pt2),3)),
avg(power((`Delhi_relative_humidity_2m (%)` - (select avg(`Delhi_relative_humidity_2m (%)`) from pt2)) / (select std(`Delhi_relative_humidity_2m (%)`) from pt2),4)) - 3,
count(`Delhi_relative_humidity_2m (%)`)
from pt2
where `Delhi_relative_humidity_2m (%)` is not null;

# Delhi cloud cover
insert into summary_stats
select
'Delhi_cloud_cover (%)' as col_name,
avg(`Delhi_cloud_cover (%)`),
min(`Delhi_cloud_cover (%)`),
max(`Delhi_cloud_cover (%)`),
variance(`Delhi_cloud_cover (%)`),
std(`Delhi_cloud_cover (%)`),
avg(power((`Delhi_cloud_cover (%)` - (select avg(`Delhi_cloud_cover (%)`) from pt2)) / (select std(`Delhi_cloud_cover (%)`) from pt2),3)),
avg(power((`Delhi_cloud_cover (%)` - (select avg(`Delhi_cloud_cover (%)`) from pt2)) / (select std(`Delhi_cloud_cover (%)`) from pt2),4)) - 3,
count(`Delhi_cloud_cover (%)`)
from pt2
where `Delhi_cloud_cover (%)` is not null;

# Delhi wind speed
insert into summary_stats
select
'Delhi_wind_speed_10m (km/h)' as col_name,
avg(`Delhi_wind_speed_10m (km/h)`),
min(`Delhi_wind_speed_10m (km/h)`),
max(`Delhi_wind_speed_10m (km/h)`),
variance(`Delhi_wind_speed_10m (km/h)`),
std(`Delhi_wind_speed_10m (km/h)`),
avg(power((`Delhi_wind_speed_10m (km/h)` - (select avg(`Delhi_wind_speed_10m (km/h)`) from pt2)) / (select std(`Delhi_wind_speed_10m (km/h)`) from pt2),3)),
avg(power((`Delhi_wind_speed_10m (km/h)` - (select avg(`Delhi_wind_speed_10m (km/h)`) from pt2)) / (select std(`Delhi_wind_speed_10m (km/h)`) from pt2),4)) - 3,
count(`Delhi_wind_speed_10m (km/h)`)
from pt2
where `Delhi_wind_speed_10m (km/h)` is not null;

# Delhi shortwave radiation
insert into summary_stats
select
'Delhi_shortwave_radiation (W/m²)' as col_name,
avg(`Delhi_shortwave_radiation (W/m²)`),
min(`Delhi_shortwave_radiation (W/m²)`),
max(`Delhi_shortwave_radiation (W/m²)`),
variance(`Delhi_shortwave_radiation (W/m²)`),
std(`Delhi_shortwave_radiation (W/m²)`),
avg(power((`Delhi_shortwave_radiation (W/m²)` - (select avg(`Delhi_shortwave_radiation (W/m²)`) from pt2)) / (select std(`Delhi_shortwave_radiation (W/m²)`) from pt2),3)),
avg(power((`Delhi_shortwave_radiation (W/m²)` - (select avg(`Delhi_shortwave_radiation (W/m²)`) from pt2)) / (select std(`Delhi_shortwave_radiation (W/m²)`) from pt2),4)) - 3,
count(`Delhi_shortwave_radiation (W/m²)`)
from pt2
where `Delhi_shortwave_radiation (W/m²)` is not null;

# Hyderabad temp
insert into summary_stats
select
'Hyd_temperature_2m (°C)' as col_name,
avg(`Hyd_temperature_2m (°C)`),
min(`Hyd_temperature_2m (°C)`),
max(`Hyd_temperature_2m (°C)`),
variance(`Hyd_temperature_2m (°C)`),
std(`Hyd_temperature_2m (°C)`),
avg(power((`Hyd_temperature_2m (°C)` - (select avg(`Hyd_temperature_2m (°C)`) from pt2)) / (select std(`Hyd_temperature_2m (°C)`) from pt2),3)),
avg(power((`Hyd_temperature_2m (°C)` - (select avg(`Hyd_temperature_2m (°C)`) from pt2)) / (select std(`Hyd_temperature_2m (°C)`) from pt2),4)) - 3,
count(`Hyd_temperature_2m (°C)`)
from pt2
where `Hyd_temperature_2m (°C)` is not null;

# Hyderabad relative humidity
insert into summary_stats
select
'Hyd_relative_humidity_2m (%)' as col_name,
avg(`Hyd_relative_humidity_2m (%)`),
min(`Hyd_relative_humidity_2m (%)`),
max(`Hyd_relative_humidity_2m (%)`),
variance(`Hyd_relative_humidity_2m (%)`),
std(`Hyd_relative_humidity_2m (%)`),
avg(power((`Hyd_relative_humidity_2m (%)` - (select avg(`Hyd_relative_humidity_2m (%)`) from pt2)) / (select std(`Hyd_relative_humidity_2m (%)`) from pt2),3)),
avg(power((`Hyd_relative_humidity_2m (%)` - (select avg(`Hyd_relative_humidity_2m (%)`) from pt2)) / (select std(`Hyd_relative_humidity_2m (%)`) from pt2),4)) - 3,
count(`Hyd_relative_humidity_2m (%)`)
from pt2
where `Hyd_relative_humidity_2m (%)` is not null;

# Hyderabad cloud cover
insert into summary_stats
select
'Hyd_cloud_cover (%)' as col_name,
avg(`Hyd_cloud_cover (%)`),
min(`Hyd_cloud_cover (%)`),
max(`Hyd_cloud_cover (%)`),
variance(`Hyd_cloud_cover (%)`),
std(`Hyd_cloud_cover (%)`),
avg(power((`Hyd_cloud_cover (%)` - (select avg(`Hyd_cloud_cover (%)`) from pt2)) / (select std(`Hyd_cloud_cover (%)`) from pt2),3)),
avg(power((`Hyd_cloud_cover (%)` - (select avg(`Hyd_cloud_cover (%)`) from pt2)) / (select std(`Hyd_cloud_cover (%)`) from pt2),4)) - 3,
count(`Hyd_cloud_cover (%)`)
from pt2
where `Hyd_cloud_cover (%)` is not null;

# Hyderabad wind speed
insert into summary_stats
select
'Hyd_wind_speed_10m (km/h)' as col_name,
avg(`Hyd_wind_speed_10m (km/h)`),
min(`Hyd_wind_speed_10m (km/h)`),
max(`Hyd_wind_speed_10m (km/h)`),
variance(`Hyd_wind_speed_10m (km/h)`),
std(`Hyd_wind_speed_10m (km/h)`),
avg(power((`Hyd_wind_speed_10m (km/h)` - (select avg(`Hyd_wind_speed_10m (km/h)`) from pt2)) / (select std(`Hyd_wind_speed_10m (km/h)`) from pt2),3)),
avg(power((`Hyd_wind_speed_10m (km/h)` - (select avg(`Hyd_wind_speed_10m (km/h)`) from pt2)) / (select std(`Hyd_wind_speed_10m (km/h)`) from pt2),4)) - 3,
count(`Hyd_wind_speed_10m (km/h)`)
from pt2
where `Hyd_wind_speed_10m (km/h)` is not null;

# Hyderabad shortwave radiation
insert into summary_stats
select
'Hyd_shortwave_radiation (W/m²)' as col_name,
avg(`Hyd_shortwave_radiation (W/m²)`),
min(`Hyd_shortwave_radiation (W/m²)`),
max(`Hyd_shortwave_radiation (W/m²)`),
variance(`Hyd_shortwave_radiation (W/m²)`),
std(`Hyd_shortwave_radiation (W/m²)`),
avg(power((`Hyd_shortwave_radiation (W/m²)` - (select avg(`Hyd_shortwave_radiation (W/m²)`) from pt2)) / (select std(`Hyd_shortwave_radiation (W/m²)`) from pt2),3)),
avg(power((`Hyd_shortwave_radiation (W/m²)` - (select avg(`Hyd_shortwave_radiation (W/m²)`) from pt2)) / (select std(`Hyd_shortwave_radiation (W/m²)`) from pt2),4)) - 3,
count(`Hyd_shortwave_radiation (W/m²)`)
from pt2
where `Hyd_shortwave_radiation (W/m²)` is not null;

# Mumbai temp
insert into summary_stats
select
'Mumbai_temperature_2m (°C)' as col_name,
avg(`Mumbai_temperature_2m (°C)`),
min(`Mumbai_temperature_2m (°C)`),
max(`Mumbai_temperature_2m (°C)`),
variance(`Mumbai_temperature_2m (°C)`),
std(`Mumbai_temperature_2m (°C)`),
avg(power((`Mumbai_temperature_2m (°C)` - (select avg(`Mumbai_temperature_2m (°C)`) from pt2)) / (select std(`Mumbai_temperature_2m (°C)`) from pt2),3)),
avg(power((`Mumbai_temperature_2m (°C)` - (select avg(`Mumbai_temperature_2m (°C)`) from pt2)) / (select std(`Mumbai_temperature_2m (°C)`) from pt2),4)) - 3,
count(`Mumbai_temperature_2m (°C)`)
from pt2
where `Mumbai_temperature_2m (°C)` is not null;

# Mumbai relative humidity
insert into summary_stats
select
'Mumbai_relative_humidity_2m (%)' as col_name,
avg(`Mumbai_relative_humidity_2m (%)`),
min(`Mumbai_relative_humidity_2m (%)`),
max(`Mumbai_relative_humidity_2m (%)`),
variance(`Mumbai_relative_humidity_2m (%)`),
std(`Mumbai_relative_humidity_2m (%)`),
avg(power((`Mumbai_relative_humidity_2m (%)` - (select avg(`Mumbai_relative_humidity_2m (%)`) from pt2)) / (select std(`Mumbai_relative_humidity_2m (%)`) from pt2),3)),
avg(power((`Mumbai_relative_humidity_2m (%)` - (select avg(`Mumbai_relative_humidity_2m (%)`) from pt2)) / (select std(`Mumbai_relative_humidity_2m (%)`) from pt2),4)) - 3,
count(`Mumbai_relative_humidity_2m (%)`)
from pt2
where `Mumbai_relative_humidity_2m (%)` is not null;

# Mumbai cloud cover
insert into summary_stats
select
'Mumbai_cloud_cover (%)' as col_name,
avg(`Mumbai_cloud_cover (%)`),
min(`Mumbai_cloud_cover (%)`),
max(`Mumbai_cloud_cover (%)`),
variance(`Mumbai_cloud_cover (%)`),
std(`Mumbai_cloud_cover (%)`),
avg(power((`Mumbai_cloud_cover (%)` - (select avg(`Mumbai_cloud_cover (%)`) from pt2)) / (select std(`Mumbai_cloud_cover (%)`) from pt2),3)),
avg(power((`Mumbai_cloud_cover (%)` - (select avg(`Mumbai_cloud_cover (%)`) from pt2)) / (select std(`Mumbai_cloud_cover (%)`) from pt2),4)) - 3,
count(`Mumbai_cloud_cover (%)`)
from pt2
where `Mumbai_cloud_cover (%)` is not null;

# Mumbai wind speed
insert into summary_stats
select
'Mumbai_wind_speed_10m (km/h)' as col_name,
avg(`Mumbai_wind_speed_10m (km/h)`),
min(`Mumbai_wind_speed_10m (km/h)`),
max(`Mumbai_wind_speed_10m (km/h)`),
variance(`Mumbai_wind_speed_10m (km/h)`),
std(`Mumbai_wind_speed_10m (km/h)`),
avg(power((`Mumbai_wind_speed_10m (km/h)` - (select avg(`Mumbai_wind_speed_10m (km/h)`) from pt2)) / (select std(`Mumbai_wind_speed_10m (km/h)`) from pt2),3)),
avg(power((`Mumbai_wind_speed_10m (km/h)` - (select avg(`Mumbai_wind_speed_10m (km/h)`) from pt2)) / (select std(`Mumbai_wind_speed_10m (km/h)`) from pt2),4)) - 3,
count(`Mumbai_wind_speed_10m (km/h)`)
from pt2
where `Mumbai_wind_speed_10m (km/h)` is not null;

# Mumbai shortwave radiation
insert into summary_stats
select
'Mumbai_shortwave_radiation (W/m²)' as col_name,
avg(`Mumbai_shortwave_radiation (W/m²)`),
min(`Mumbai_shortwave_radiation (W/m²)`),
max(`Mumbai_shortwave_radiation (W/m²)`),
variance(`Mumbai_shortwave_radiation (W/m²)`),
std(`Mumbai_shortwave_radiation (W/m²)`),
avg(power((`Mumbai_shortwave_radiation (W/m²)` - (select avg(`Mumbai_shortwave_radiation (W/m²)`) from pt2)) / (select std(`Mumbai_shortwave_radiation (W/m²)`) from pt2),3)),
avg(power((`Mumbai_shortwave_radiation (W/m²)` - (select avg(`Mumbai_shortwave_radiation (W/m²)`) from pt2)) / (select std(`Mumbai_shortwave_radiation (W/m²)`) from pt2),4)) - 3,
count(`Mumbai_shortwave_radiation (W/m²)`)
from pt2
where `Mumbai_shortwave_radiation (W/m²)` is not null;


select * from summary_stats;


select count(*) as no_of_rows from summary_stats;

-- # median,mode, range of numerical columns

CREATE TABLE weather_db.stats_2 (
    column_name VARCHAR(100),
    median_value DOUBLE,
    mode_value DOUBLE,
    range_value DOUBLE
);

drop table stats_2;



use weather_db;

drop table if exists median_mode_range_stats;

create table median_mode_range_stats (
    col_name varchar(150),
    median_value double,
    mode_value double,
    range_value double
);

-- 1. Purchase Bid (MW)
insert into median_mode_range_stats
select
'Purchase Bid (MW)' as col_name,

(
    select avg(val)
    from
    (
        select `Purchase Bid (MW)` as val,
               row_number() over(order by `Purchase Bid (MW)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Purchase Bid (MW)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,

(
    select `Purchase Bid (MW)`
    from pt2
    where `Purchase Bid (MW)` is not null
    group by `Purchase Bid (MW)`
    order by count(*) desc, `Purchase Bid (MW)`
    limit 1
) as mode_value,

(
    select max(`Purchase Bid (MW)`) - min(`Purchase Bid (MW)`)
    from pt2
    where `Purchase Bid (MW)` is not null
) as range_value;


-- 2. Sell Bid (MW)
insert into median_mode_range_stats
select
'Sell Bid (MW)' as col_name,

(
    select avg(val)
    from
    (
        select `Sell Bid (MW)` as val,
               row_number() over(order by `Sell Bid (MW)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Sell Bid (MW)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,

(
    select `Sell Bid (MW)`
    from pt2
    where `Sell Bid (MW)` is not null
    group by `Sell Bid (MW)`
    order by count(*) desc, `Sell Bid (MW)`
    limit 1
) as mode_value,

(
    select max(`Sell Bid (MW)`) - min(`Sell Bid (MW)`)
    from pt2
    where `Sell Bid (MW)` is not null
) as range_value;


-- 3. MCV (MW)
insert into median_mode_range_stats
select
'MCV (MW)' as col_name,

(
    select avg(val)
    from
    (
        select `MCV (MW)` as val,
               row_number() over(order by `MCV (MW)`) as rn,
               count(*) over() as total_count
        from pt2
        where `MCV (MW)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,

(
    select `MCV (MW)`
    from pt2
    where `MCV (MW)` is not null
    group by `MCV (MW)`
    order by count(*) desc, `MCV (MW)`
    limit 1
) as mode_value,

(
    select max(`MCV (MW)`) - min(`MCV (MW)`)
    from pt2
    where `MCV (MW)` is not null
) as range_value;


-- 4. Final Scheduled Volume (MW)
insert into median_mode_range_stats
select
'Final Scheduled Volume (MW)' as col_name,

(
    select avg(val)
    from
    (
        select `Final Scheduled Volume (MW)` as val,
               row_number() over(order by `Final Scheduled Volume (MW)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Final Scheduled Volume (MW)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,

(
    select `Final Scheduled Volume (MW)`
    from pt2
    where `Final Scheduled Volume (MW)` is not null
    group by `Final Scheduled Volume (MW)`
    order by count(*) desc, `Final Scheduled Volume (MW)`
    limit 1
) as mode_value,

(
    select max(`Final Scheduled Volume (MW)`) - min(`Final Scheduled Volume (MW)`)
    from pt2
    where `Final Scheduled Volume (MW)` is not null
) as range_value;


-- 5. MCP (Rs/MWh) *
insert into median_mode_range_stats
select
'MCP (Rs/MWh) *' as col_name,

(
    select avg(val)
    from
    (
        select `MCP (Rs/MWh) *` as val,
               row_number() over(order by `MCP (Rs/MWh) *`) as rn,
               count(*) over() as total_count
        from pt2
        where `MCP (Rs/MWh) *` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,

(
    select `MCP (Rs/MWh) *`
    from pt2
    where `MCP (Rs/MWh) *` is not null
    group by `MCP (Rs/MWh) *`
    order by count(*) desc, `MCP (Rs/MWh) *`
    limit 1
) as mode_value,

(
    select max(`MCP (Rs/MWh) *`) - min(`MCP (Rs/MWh) *`)
    from pt2
    where `MCP (Rs/MWh) *` is not null
) as range_value;

select * from median_mode_range_stats;

create table median_mode_range_weather_stats (
    col_name varchar(150),
    median_value double,
    mode_value double,
    range_value double
);
insert into median_mode_range_weather_stats
select
'Mundra_temperature_2m (°C)' as col_name,
(
    select avg(val)
    from
    (
        select `Mundra_temperature_2m (°C)` as val,
               row_number() over(order by `Mundra_temperature_2m (°C)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Mundra_temperature_2m (°C)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Mundra_temperature_2m (°C)`
    from pt2
    where `Mundra_temperature_2m (°C)` is not null
    group by `Mundra_temperature_2m (°C)`
    order by count(*) desc, `Mundra_temperature_2m (°C)`
    limit 1
) as mode_value,
(
    select max(`Mundra_temperature_2m (°C)`) - min(`Mundra_temperature_2m (°C)`)
    from pt2
    where `Mundra_temperature_2m (°C)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Mundra_relative_humidity_2m (%)' as col_name,
(
    select avg(val)
    from
    (
        select `Mundra_relative_humidity_2m (%)` as val,
               row_number() over(order by `Mundra_relative_humidity_2m (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Mundra_relative_humidity_2m (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Mundra_relative_humidity_2m (%)`
    from pt2
    where `Mundra_relative_humidity_2m (%)` is not null
    group by `Mundra_relative_humidity_2m (%)`
    order by count(*) desc, `Mundra_relative_humidity_2m (%)`
    limit 1
) as mode_value,
(
    select max(`Mundra_relative_humidity_2m (%)`) - min(`Mundra_relative_humidity_2m (%)`)
    from pt2
    where `Mundra_relative_humidity_2m (%)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Mundra_cloud_cover (%)' as col_name,
(
    select avg(val)
    from
    (
        select `Mundra_cloud_cover (%)` as val,
               row_number() over(order by `Mundra_cloud_cover (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Mundra_cloud_cover (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Mundra_cloud_cover (%)`
    from pt2
    where `Mundra_cloud_cover (%)` is not null
    group by `Mundra_cloud_cover (%)`
    order by count(*) desc, `Mundra_cloud_cover (%)`
    limit 1
) as mode_value,
(
    select max(`Mundra_cloud_cover (%)`) - min(`Mundra_cloud_cover (%)`)
    from pt2
    where `Mundra_cloud_cover (%)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Mundra_wind_speed_10m (km/h)' as col_name,
(
    select avg(val)
    from
    (
        select `Mundra_wind_speed_10m (km/h)` as val,
               row_number() over(order by `Mundra_wind_speed_10m (km/h)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Mundra_wind_speed_10m (km/h)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Mundra_wind_speed_10m (km/h)`
    from pt2
    where `Mundra_wind_speed_10m (km/h)` is not null
    group by `Mundra_wind_speed_10m (km/h)`
    order by count(*) desc, `Mundra_wind_speed_10m (km/h)`
    limit 1
) as mode_value,
(
    select max(`Mundra_wind_speed_10m (km/h)`) - min(`Mundra_wind_speed_10m (km/h)`)
    from pt2
    where `Mundra_wind_speed_10m (km/h)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Mundra_shortwave_radiation (W/m²)' as col_name,
(
    select avg(val)
    from
    (
        select `Mundra_shortwave_radiation (W/m²)` as val,
               row_number() over(order by `Mundra_shortwave_radiation (W/m²)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Mundra_shortwave_radiation (W/m²)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Mundra_shortwave_radiation (W/m²)`
    from pt2
    where `Mundra_shortwave_radiation (W/m²)` is not null
    group by `Mundra_shortwave_radiation (W/m²)`
    order by count(*) desc, `Mundra_shortwave_radiation (W/m²)`
    limit 1
) as mode_value,
(
    select max(`Mundra_shortwave_radiation (W/m²)`) - min(`Mundra_shortwave_radiation (W/m²)`)
    from pt2
    where `Mundra_shortwave_radiation (W/m²)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'RamaGundem_temperature_2m (°C)' as col_name,
(
    select avg(val)
    from
    (
        select `RamaGundem_temperature_2m (°C)` as val,
               row_number() over(order by `RamaGundem_temperature_2m (°C)`) as rn,
               count(*) over() as total_count
        from pt2
        where `RamaGundem_temperature_2m (°C)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `RamaGundem_temperature_2m (°C)`
    from pt2
    where `RamaGundem_temperature_2m (°C)` is not null
    group by `RamaGundem_temperature_2m (°C)`
    order by count(*) desc, `RamaGundem_temperature_2m (°C)`
    limit 1
) as mode_value,
(
    select max(`RamaGundem_temperature_2m (°C)`) - min(`RamaGundem_temperature_2m (°C)`)
    from pt2
    where `RamaGundem_temperature_2m (°C)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'RamaGundem_relative_humidity_2m (%)' as col_name,
(
    select avg(val)
    from
    (
        select `RamaGundem_relative_humidity_2m (%)` as val,
               row_number() over(order by `RamaGundem_relative_humidity_2m (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `RamaGundem_relative_humidity_2m (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `RamaGundem_relative_humidity_2m (%)`
    from pt2
    where `RamaGundem_relative_humidity_2m (%)` is not null
    group by `RamaGundem_relative_humidity_2m (%)`
    order by count(*) desc, `RamaGundem_relative_humidity_2m (%)`
    limit 1
) as mode_value,
(
    select max(`RamaGundem_relative_humidity_2m (%)`) - min(`RamaGundem_relative_humidity_2m (%)`)
    from pt2
    where `RamaGundem_relative_humidity_2m (%)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'RamaGundem_cloud_cover (%)' as col_name,
(
    select avg(val)
    from
    (
        select `RamaGundem_cloud_cover (%)` as val,
               row_number() over(order by `RamaGundem_cloud_cover (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `RamaGundem_cloud_cover (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `RamaGundem_cloud_cover (%)`
    from pt2
    where `RamaGundem_cloud_cover (%)` is not null
    group by `RamaGundem_cloud_cover (%)`
    order by count(*) desc, `RamaGundem_cloud_cover (%)`
    limit 1
) as mode_value,
(
    select max(`RamaGundem_cloud_cover (%)`) - min(`RamaGundem_cloud_cover (%)`)
    from pt2
    where `RamaGundem_cloud_cover (%)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'RamaGundem_wind_speed_10m (km/h)' as col_name,
(
    select avg(val)
    from
    (
        select `RamaGundem_wind_speed_10m (km/h)` as val,
               row_number() over(order by `RamaGundem_wind_speed_10m (km/h)`) as rn,
               count(*) over() as total_count
        from pt2
        where `RamaGundem_wind_speed_10m (km/h)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `RamaGundem_wind_speed_10m (km/h)`
    from pt2
    where `RamaGundem_wind_speed_10m (km/h)` is not null
    group by `RamaGundem_wind_speed_10m (km/h)`
    order by count(*) desc, `RamaGundem_wind_speed_10m (km/h)`
    limit 1
) as mode_value,
(
    select max(`RamaGundem_wind_speed_10m (km/h)`) - min(`RamaGundem_wind_speed_10m (km/h)`)
    from pt2
    where `RamaGundem_wind_speed_10m (km/h)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'RamaGundem_shortwave_radiation (W/m²)' as col_name,
(
    select avg(val)
    from
    (
        select `RamaGundem_shortwave_radiation (W/m²)` as val,
               row_number() over(order by `RamaGundem_shortwave_radiation (W/m²)`) as rn,
               count(*) over() as total_count
        from pt2
        where `RamaGundem_shortwave_radiation (W/m²)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `RamaGundem_shortwave_radiation (W/m²)`
    from pt2
    where `RamaGundem_shortwave_radiation (W/m²)` is not null
    group by `RamaGundem_shortwave_radiation (W/m²)`
    order by count(*) desc, `RamaGundem_shortwave_radiation (W/m²)`
    limit 1
) as mode_value,
(
    select max(`RamaGundem_shortwave_radiation (W/m²)`) - min(`RamaGundem_shortwave_radiation (W/m²)`)
    from pt2
    where `RamaGundem_shortwave_radiation (W/m²)` is not null
) as range_value;


insert into median_mode_range_weather_stats
select
'Vindhyachal_temperature_2m (°C)' as col_name,
(
    select avg(val)
    from
    (
        select `Vindhyachal_temperature_2m (°C)` as val,
               row_number() over(order by `Vindhyachal_temperature_2m (°C)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Vindhyachal_temperature_2m (°C)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Vindhyachal_temperature_2m (°C)`
    from pt2
    where `Vindhyachal_temperature_2m (°C)` is not null
    group by `Vindhyachal_temperature_2m (°C)`
    order by count(*) desc, `Vindhyachal_temperature_2m (°C)`
    limit 1
) as mode_value,
(
    select max(`Vindhyachal_temperature_2m (°C)`) - min(`Vindhyachal_temperature_2m (°C)`)
    from pt2
    where `Vindhyachal_temperature_2m (°C)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Vindhyachal_relative_humidity_2m (%)' as col_name,
(
    select avg(val)
    from
    (
        select `Vindhyachal_relative_humidity_2m (%)` as val,
               row_number() over(order by `Vindhyachal_relative_humidity_2m (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Vindhyachal_relative_humidity_2m (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Vindhyachal_relative_humidity_2m (%)`
    from pt2
    where `Vindhyachal_relative_humidity_2m (%)` is not null
    group by `Vindhyachal_relative_humidity_2m (%)`
    order by count(*) desc, `Vindhyachal_relative_humidity_2m (%)`
    limit 1
) as mode_value,
(
    select max(`Vindhyachal_relative_humidity_2m (%)`) - min(`Vindhyachal_relative_humidity_2m (%)`)
    from pt2
    where `Vindhyachal_relative_humidity_2m (%)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Vindhyachal_cloud_cover (%)' as col_name,
(
    select avg(val)
    from
    (
        select `Vindhyachal_cloud_cover (%)` as val,
               row_number() over(order by `Vindhyachal_cloud_cover (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Vindhyachal_cloud_cover (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Vindhyachal_cloud_cover (%)`
    from pt2
    where `Vindhyachal_cloud_cover (%)` is not null
    group by `Vindhyachal_cloud_cover (%)`
    order by count(*) desc, `Vindhyachal_cloud_cover (%)`
    limit 1
) as mode_value,
(
    select max(`Vindhyachal_cloud_cover (%)`) - min(`Vindhyachal_cloud_cover (%)`)
    from pt2
    where `Vindhyachal_cloud_cover (%)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Vindhyachal_wind_speed_10m (km/h)' as col_name,
(
    select avg(val)
    from
    (
        select `Vindhyachal_wind_speed_10m (km/h)` as val,
               row_number() over(order by `Vindhyachal_wind_speed_10m (km/h)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Vindhyachal_wind_speed_10m (km/h)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Vindhyachal_wind_speed_10m (km/h)`
    from pt2
    where `Vindhyachal_wind_speed_10m (km/h)` is not null
    group by `Vindhyachal_wind_speed_10m (km/h)`
    order by count(*) desc, `Vindhyachal_wind_speed_10m (km/h)`
    limit 1
) as mode_value,
(
    select max(`Vindhyachal_wind_speed_10m (km/h)`) - min(`Vindhyachal_wind_speed_10m (km/h)`)
    from pt2
    where `Vindhyachal_wind_speed_10m (km/h)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Vindhyachal_shortwave_radiation (W/m²)' as col_name,
(
    select avg(val)
    from
    (
        select `Vindhyachal_shortwave_radiation (W/m²)` as val,
               row_number() over(order by `Vindhyachal_shortwave_radiation (W/m²)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Vindhyachal_shortwave_radiation (W/m²)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Vindhyachal_shortwave_radiation (W/m²)`
    from pt2
    where `Vindhyachal_shortwave_radiation (W/m²)` is not null
    group by `Vindhyachal_shortwave_radiation (W/m²)`
    order by count(*) desc, `Vindhyachal_shortwave_radiation (W/m²)`
    limit 1
) as mode_value,
(
    select max(`Vindhyachal_shortwave_radiation (W/m²)`) - min(`Vindhyachal_shortwave_radiation (W/m²)`)
    from pt2
    where `Vindhyachal_shortwave_radiation (W/m²)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Bhadla_temperature_2m (°C)' as col_name,
(
    select avg(val)
    from
    (
        select `Bhadla_temperature_2m (°C)` as val,
               row_number() over(order by `Bhadla_temperature_2m (°C)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Bhadla_temperature_2m (°C)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Bhadla_temperature_2m (°C)`
    from pt2
    where `Bhadla_temperature_2m (°C)` is not null
    group by `Bhadla_temperature_2m (°C)`
    order by count(*) desc, `Bhadla_temperature_2m (°C)`
    limit 1
) as mode_value,
(
    select max(`Bhadla_temperature_2m (°C)`) - min(`Bhadla_temperature_2m (°C)`)
    from pt2
    where `Bhadla_temperature_2m (°C)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Bhadla_relative_humidity_2m (%)' as col_name,
(
    select avg(val)
    from
    (
        select `Bhadla_relative_humidity_2m (%)` as val,
               row_number() over(order by `Bhadla_relative_humidity_2m (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Bhadla_relative_humidity_2m (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Bhadla_relative_humidity_2m (%)`
    from pt2
    where `Bhadla_relative_humidity_2m (%)` is not null
    group by `Bhadla_relative_humidity_2m (%)`
    order by count(*) desc, `Bhadla_relative_humidity_2m (%)`
    limit 1
) as mode_value,
(
    select max(`Bhadla_relative_humidity_2m (%)`) - min(`Bhadla_relative_humidity_2m (%)`)
    from pt2
    where `Bhadla_relative_humidity_2m (%)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Bhadla_cloud_cover (%)' as col_name,
(
    select avg(val)
    from
    (
        select `Bhadla_cloud_cover (%)` as val,
               row_number() over(order by `Bhadla_cloud_cover (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Bhadla_cloud_cover (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Bhadla_cloud_cover (%)`
    from pt2
    where `Bhadla_cloud_cover (%)` is not null
    group by `Bhadla_cloud_cover (%)`
    order by count(*) desc, `Bhadla_cloud_cover (%)`
    limit 1
) as mode_value,
(
    select max(`Bhadla_cloud_cover (%)`) - min(`Bhadla_cloud_cover (%)`)
    from pt2
    where `Bhadla_cloud_cover (%)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Bhadla_wind_speed_10m (km/h)' as col_name,
(
    select avg(val)
    from
    (
        select `Bhadla_wind_speed_10m (km/h)` as val,
               row_number() over(order by `Bhadla_wind_speed_10m (km/h)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Bhadla_wind_speed_10m (km/h)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Bhadla_wind_speed_10m (km/h)`
    from pt2
    where `Bhadla_wind_speed_10m (km/h)` is not null
    group by `Bhadla_wind_speed_10m (km/h)`
    order by count(*) desc, `Bhadla_wind_speed_10m (km/h)`
    limit 1
) as mode_value,
(
    select max(`Bhadla_wind_speed_10m (km/h)`) - min(`Bhadla_wind_speed_10m (km/h)`)
    from pt2
    where `Bhadla_wind_speed_10m (km/h)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Bhadla_shortwave_radiation (W/m²)' as col_name,
(
    select avg(val)
    from
    (
        select `Bhadla_shortwave_radiation (W/m²)` as val,
               row_number() over(order by `Bhadla_shortwave_radiation (W/m²)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Bhadla_shortwave_radiation (W/m²)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Bhadla_shortwave_radiation (W/m²)`
    from pt2
    where `Bhadla_shortwave_radiation (W/m²)` is not null
    group by `Bhadla_shortwave_radiation (W/m²)`
    order by count(*) desc, `Bhadla_shortwave_radiation (W/m²)`
    limit 1
) as mode_value,
(
    select max(`Bhadla_shortwave_radiation (W/m²)`) - min(`Bhadla_shortwave_radiation (W/m²)`)
    from pt2
    where `Bhadla_shortwave_radiation (W/m²)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Akaltara_temperature_2m (°C)' as col_name,
(
    select avg(val)
    from
    (
        select `Akaltara_temperature_2m (°C)` as val,
               row_number() over(order by `Akaltara_temperature_2m (°C)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Akaltara_temperature_2m (°C)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Akaltara_temperature_2m (°C)`
    from pt2
    where `Akaltara_temperature_2m (°C)` is not null
    group by `Akaltara_temperature_2m (°C)`
    order by count(*) desc, `Akaltara_temperature_2m (°C)`
    limit 1
) as mode_value,
(
    select max(`Akaltara_temperature_2m (°C)`) - min(`Akaltara_temperature_2m (°C)`)
    from pt2
    where `Akaltara_temperature_2m (°C)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Akaltara_relative_humidity_2m (%)' as col_name,
(
    select avg(val)
    from
    (
        select `Akaltara_relative_humidity_2m (%)` as val,
               row_number() over(order by `Akaltara_relative_humidity_2m (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Akaltara_relative_humidity_2m (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Akaltara_relative_humidity_2m (%)`
    from pt2
    where `Akaltara_relative_humidity_2m (%)` is not null
    group by `Akaltara_relative_humidity_2m (%)`
    order by count(*) desc, `Akaltara_relative_humidity_2m (%)`
    limit 1
) as mode_value,
(
    select max(`Akaltara_relative_humidity_2m (%)`) - min(`Akaltara_relative_humidity_2m (%)`)
    from pt2
    where `Akaltara_relative_humidity_2m (%)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Akaltara_cloud_cover (%)' as col_name,
(
    select avg(val)
    from
    (
        select `Akaltara_cloud_cover (%)` as val,
               row_number() over(order by `Akaltara_cloud_cover (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Akaltara_cloud_cover (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Akaltara_cloud_cover (%)`
    from pt2
    where `Akaltara_cloud_cover (%)` is not null
    group by `Akaltara_cloud_cover (%)`
    order by count(*) desc, `Akaltara_cloud_cover (%)`
    limit 1
) as mode_value,
(
    select max(`Akaltara_cloud_cover (%)`) - min(`Akaltara_cloud_cover (%)`)
    from pt2
    where `Akaltara_cloud_cover (%)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Akaltara_wind_speed_10m (km/h)' as col_name,
(
    select avg(val)
    from
    (
        select `Akaltara_wind_speed_10m (km/h)` as val,
               row_number() over(order by `Akaltara_wind_speed_10m (km/h)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Akaltara_wind_speed_10m (km/h)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Akaltara_wind_speed_10m (km/h)`
    from pt2
    where `Akaltara_wind_speed_10m (km/h)` is not null
    group by `Akaltara_wind_speed_10m (km/h)`
    order by count(*) desc, `Akaltara_wind_speed_10m (km/h)`
    limit 1
) as mode_value,
(
    select max(`Akaltara_wind_speed_10m (km/h)`) - min(`Akaltara_wind_speed_10m (km/h)`)
    from pt2
    where `Akaltara_wind_speed_10m (km/h)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Akaltara_shortwave_radiation (W/m²)' as col_name,
(
    select avg(val)
    from
    (
        select `Akaltara_shortwave_radiation (W/m²)` as val,
               row_number() over(order by `Akaltara_shortwave_radiation (W/m²)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Akaltara_shortwave_radiation (W/m²)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Akaltara_shortwave_radiation (W/m²)`
    from pt2
    where `Akaltara_shortwave_radiation (W/m²)` is not null
    group by `Akaltara_shortwave_radiation (W/m²)`
    order by count(*) desc, `Akaltara_shortwave_radiation (W/m²)`
    limit 1
) as mode_value,
(
    select max(`Akaltara_shortwave_radiation (W/m²)`) - min(`Akaltara_shortwave_radiation (W/m²)`)
    from pt2
    where `Akaltara_shortwave_radiation (W/m²)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Khavda_temperature_2m (°C)' as col_name,
(
    select avg(val)
    from
    (
        select `Khavda_temperature_2m (°C)` as val,
               row_number() over(order by `Khavda_temperature_2m (°C)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Khavda_temperature_2m (°C)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Khavda_temperature_2m (°C)`
    from pt2
    where `Khavda_temperature_2m (°C)` is not null
    group by `Khavda_temperature_2m (°C)`
    order by count(*) desc, `Khavda_temperature_2m (°C)`
    limit 1
) as mode_value,
(
    select max(`Khavda_temperature_2m (°C)`) - min(`Khavda_temperature_2m (°C)`)
    from pt2
    where `Khavda_temperature_2m (°C)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Khavda_relative_humidity_2m (%)' as col_name,
(
    select avg(val)
    from
    (
        select `Khavda_relative_humidity_2m (%)` as val,
               row_number() over(order by `Khavda_relative_humidity_2m (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Khavda_relative_humidity_2m (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Khavda_relative_humidity_2m (%)`
    from pt2
    where `Khavda_relative_humidity_2m (%)` is not null
    group by `Khavda_relative_humidity_2m (%)`
    order by count(*) desc, `Khavda_relative_humidity_2m (%)`
    limit 1
) as mode_value,
(
    select max(`Khavda_relative_humidity_2m (%)`) - min(`Khavda_relative_humidity_2m (%)`)
    from pt2
    where `Khavda_relative_humidity_2m (%)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Khavda_cloud_cover (%)' as col_name,
(
    select avg(val)
    from
    (
        select `Khavda_cloud_cover (%)` as val,
               row_number() over(order by `Khavda_cloud_cover (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Khavda_cloud_cover (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Khavda_cloud_cover (%)`
    from pt2
    where `Khavda_cloud_cover (%)` is not null
    group by `Khavda_cloud_cover (%)`
    order by count(*) desc, `Khavda_cloud_cover (%)`
    limit 1
) as mode_value,
(
    select max(`Khavda_cloud_cover (%)`) - min(`Khavda_cloud_cover (%)`)
    from pt2
    where `Khavda_cloud_cover (%)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Khavda_wind_speed_10m (km/h)' as col_name,
(
    select avg(val)
    from
    (
        select `Khavda_wind_speed_10m (km/h)` as val,
               row_number() over(order by `Khavda_wind_speed_10m (km/h)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Khavda_wind_speed_10m (km/h)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Khavda_wind_speed_10m (km/h)`
    from pt2
    where `Khavda_wind_speed_10m (km/h)` is not null
    group by `Khavda_wind_speed_10m (km/h)`
    order by count(*) desc, `Khavda_wind_speed_10m (km/h)`
    limit 1
) as mode_value,
(
    select max(`Khavda_wind_speed_10m (km/h)`) - min(`Khavda_wind_speed_10m (km/h)`)
    from pt2
    where `Khavda_wind_speed_10m (km/h)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Khavda_wind_speed_10m (km/h)' as col_name,
(
    select avg(val)
    from
    (
        select `Khavda_wind_speed_10m (km/h)` as val,
               row_number() over(order by `Khavda_wind_speed_10m (km/h)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Khavda_wind_speed_10m (km/h)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Khavda_wind_speed_10m (km/h)`
    from pt2
    where `Khavda_wind_speed_10m (km/h)` is not null
    group by `Khavda_wind_speed_10m (km/h)`
    order by count(*) desc, `Khavda_wind_speed_10m (km/h)`
    limit 1
) as mode_value,
(
    select max(`Khavda_wind_speed_10m (km/h)`) - min(`Khavda_wind_speed_10m (km/h)`)
    from pt2
    where `Khavda_wind_speed_10m (km/h)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Khavda_shortwave_radiation (W/m²)' as col_name,
(
    select avg(val)
    from
    (
        select `Khavda_shortwave_radiation (W/m²)` as val,
               row_number() over(order by `Khavda_shortwave_radiation (W/m²)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Khavda_shortwave_radiation (W/m²)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Khavda_shortwave_radiation (W/m²)`
    from pt2
    where `Khavda_shortwave_radiation (W/m²)` is not null
    group by `Khavda_shortwave_radiation (W/m²)`
    order by count(*) desc, `Khavda_shortwave_radiation (W/m²)`
    limit 1
) as mode_value,
(
    select max(`Khavda_shortwave_radiation (W/m²)`) - min(`Khavda_shortwave_radiation (W/m²)`)
    from pt2
    where `Khavda_shortwave_radiation (W/m²)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Muppandal_temperature_2m (°C)' as col_name,
(
    select avg(val)
    from
    (
        select `Muppandal_temperature_2m (°C)` as val,
               row_number() over(order by `Muppandal_temperature_2m (°C)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Muppandal_temperature_2m (°C)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Muppandal_temperature_2m (°C)`
    from pt2
    where `Muppandal_temperature_2m (°C)` is not null
    group by `Muppandal_temperature_2m (°C)`
    order by count(*) desc, `Muppandal_temperature_2m (°C)`
    limit 1
) as mode_value,
(
    select max(`Muppandal_temperature_2m (°C)`) - min(`Muppandal_temperature_2m (°C)`)
    from pt2
    where `Muppandal_temperature_2m (°C)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Muppandal_relative_humidity_2m (%)' as col_name,
(
    select avg(val)
    from
    (
        select `Muppandal_relative_humidity_2m (%)` as val,
               row_number() over(order by `Muppandal_relative_humidity_2m (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Muppandal_relative_humidity_2m (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Muppandal_relative_humidity_2m (%)`
    from pt2
    where `Muppandal_relative_humidity_2m (%)` is not null
    group by `Muppandal_relative_humidity_2m (%)`
    order by count(*) desc, `Muppandal_relative_humidity_2m (%)`
    limit 1
) as mode_value,
(
    select max(`Muppandal_relative_humidity_2m (%)`) - min(`Muppandal_relative_humidity_2m (%)`)
    from pt2
    where `Muppandal_relative_humidity_2m (%)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Muppandal_cloud_cover (%)' as col_name,
(
    select avg(val)
    from
    (
        select `Muppandal_cloud_cover (%)` as val,
               row_number() over(order by `Muppandal_cloud_cover (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Muppandal_cloud_cover (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Muppandal_cloud_cover (%)`
    from pt2
    where `Muppandal_cloud_cover (%)` is not null
    group by `Muppandal_cloud_cover (%)`
    order by count(*) desc, `Muppandal_cloud_cover (%)`
    limit 1
) as mode_value,
(
    select max(`Muppandal_cloud_cover (%)`) - min(`Muppandal_cloud_cover (%)`)
    from pt2
    where `Muppandal_cloud_cover (%)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Muppandal_wind_speed_10m (km/h)' as col_name,
(
    select avg(val)
    from
    (
        select `Muppandal_wind_speed_10m (km/h)` as val,
               row_number() over(order by `Muppandal_wind_speed_10m (km/h)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Muppandal_wind_speed_10m (km/h)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Muppandal_wind_speed_10m (km/h)`
    from pt2
    where `Muppandal_wind_speed_10m (km/h)` is not null
    group by `Muppandal_wind_speed_10m (km/h)`
    order by count(*) desc, `Muppandal_wind_speed_10m (km/h)`
    limit 1
) as mode_value,
(
    select max(`Muppandal_wind_speed_10m (km/h)`) - min(`Muppandal_wind_speed_10m (km/h)`)
    from pt2
    where `Muppandal_wind_speed_10m (km/h)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Muppandal_shortwave_radiation (W/m²)' as col_name,
(
    select avg(val)
    from
    (
        select `Muppandal_shortwave_radiation (W/m²)` as val,
               row_number() over(order by `Muppandal_shortwave_radiation (W/m²)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Muppandal_shortwave_radiation (W/m²)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Muppandal_shortwave_radiation (W/m²)`
    from pt2
    where `Muppandal_shortwave_radiation (W/m²)` is not null
    group by `Muppandal_shortwave_radiation (W/m²)`
    order by count(*) desc, `Muppandal_shortwave_radiation (W/m²)`
    limit 1
) as mode_value,
(
    select max(`Muppandal_shortwave_radiation (W/m²)`) - min(`Muppandal_shortwave_radiation (W/m²)`)
    from pt2
    where `Muppandal_shortwave_radiation (W/m²)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Srisailam_temperature_2m (°C)' as col_name,
(
    select avg(val)
    from
    (
        select `Srisailam_temperature_2m (°C)` as val,
               row_number() over(order by `Srisailam_temperature_2m (°C)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Srisailam_temperature_2m (°C)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Srisailam_temperature_2m (°C)`
    from pt2
    where `Srisailam_temperature_2m (°C)` is not null
    group by `Srisailam_temperature_2m (°C)`
    order by count(*) desc, `Srisailam_temperature_2m (°C)`
    limit 1
) as mode_value,
(
    select max(`Srisailam_temperature_2m (°C)`) - min(`Srisailam_temperature_2m (°C)`)
    from pt2
    where `Srisailam_temperature_2m (°C)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Srisailam_relative_humidity_2m (%)' as col_name,
(
    select avg(val)
    from
    (
        select `Srisailam_relative_humidity_2m (%)` as val,
               row_number() over(order by `Srisailam_relative_humidity_2m (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Srisailam_relative_humidity_2m (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Srisailam_relative_humidity_2m (%)`
    from pt2
    where `Srisailam_relative_humidity_2m (%)` is not null
    group by `Srisailam_relative_humidity_2m (%)`
    order by count(*) desc, `Srisailam_relative_humidity_2m (%)`
    limit 1
) as mode_value,
(
    select max(`Srisailam_relative_humidity_2m (%)`) - min(`Srisailam_relative_humidity_2m (%)`)
    from pt2
    where `Srisailam_relative_humidity_2m (%)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Srisailam_cloud_cover (%)' as col_name,
(
    select avg(val)
    from
    (
        select `Srisailam_cloud_cover (%)` as val,
               row_number() over(order by `Srisailam_cloud_cover (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Srisailam_cloud_cover (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Srisailam_cloud_cover (%)`
    from pt2
    where `Srisailam_cloud_cover (%)` is not null
    group by `Srisailam_cloud_cover (%)`
    order by count(*) desc, `Srisailam_cloud_cover (%)`
    limit 1
) as mode_value,
(
    select max(`Srisailam_cloud_cover (%)`) - min(`Srisailam_cloud_cover (%)`)
    from pt2
    where `Srisailam_cloud_cover (%)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Srisailam_wind_speed_10m (km/h)' as col_name,
(
    select avg(val)
    from
    (
        select `Srisailam_wind_speed_10m (km/h)` as val,
               row_number() over(order by `Srisailam_wind_speed_10m (km/h)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Srisailam_wind_speed_10m (km/h)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Srisailam_wind_speed_10m (km/h)`
    from pt2
    where `Srisailam_wind_speed_10m (km/h)` is not null
    group by `Srisailam_wind_speed_10m (km/h)`
    order by count(*) desc, `Srisailam_wind_speed_10m (km/h)`
    limit 1
) as mode_value,
(
    select max(`Srisailam_wind_speed_10m (km/h)`) - min(`Srisailam_wind_speed_10m (km/h)`)
    from pt2
    where `Srisailam_wind_speed_10m (km/h)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Srisailam_shortwave_radiation (W/m²)' as col_name,
(
    select avg(val)
    from
    (
        select `Srisailam_shortwave_radiation (W/m²)` as val,
               row_number() over(order by `Srisailam_shortwave_radiation (W/m²)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Srisailam_shortwave_radiation (W/m²)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Srisailam_shortwave_radiation (W/m²)`
    from pt2
    where `Srisailam_shortwave_radiation (W/m²)` is not null
    group by `Srisailam_shortwave_radiation (W/m²)`
    order by count(*) desc, `Srisailam_shortwave_radiation (W/m²)`
    limit 1
) as mode_value,
(
    select max(`Srisailam_shortwave_radiation (W/m²)`) - min(`Srisailam_shortwave_radiation (W/m²)`)
    from pt2
    where `Srisailam_shortwave_radiation (W/m²)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Tehri_temperature_2m (°C)' as col_name,
(
    select avg(val)
    from
    (
        select `Tehri_temperature_2m (°C)` as val,
               row_number() over(order by `Tehri_temperature_2m (°C)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Tehri_temperature_2m (°C)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Tehri_temperature_2m (°C)`
    from pt2
    where `Tehri_temperature_2m (°C)` is not null
    group by `Tehri_temperature_2m (°C)`
    order by count(*) desc, `Tehri_temperature_2m (°C)`
    limit 1
) as mode_value,
(
    select max(`Tehri_temperature_2m (°C)`) - min(`Tehri_temperature_2m (°C)`)
    from pt2
    where `Tehri_temperature_2m (°C)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Tehri_relative_humidity_2m (%)' as col_name,
(
    select avg(val)
    from
    (
        select `Tehri_relative_humidity_2m (%)` as val,
               row_number() over(order by `Tehri_relative_humidity_2m (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Tehri_relative_humidity_2m (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Tehri_relative_humidity_2m (%)`
    from pt2
    where `Tehri_relative_humidity_2m (%)` is not null
    group by `Tehri_relative_humidity_2m (%)`
    order by count(*) desc, `Tehri_relative_humidity_2m (%)`
    limit 1
) as mode_value,
(
    select max(`Tehri_relative_humidity_2m (%)`) - min(`Tehri_relative_humidity_2m (%)`)
    from pt2
    where `Tehri_relative_humidity_2m (%)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Tehri_cloud_cover (%)' as col_name,
(
    select avg(val)
    from
    (
        select `Tehri_cloud_cover (%)` as val,
               row_number() over(order by `Tehri_cloud_cover (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Tehri_cloud_cover (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Tehri_cloud_cover (%)`
    from pt2
    where `Tehri_cloud_cover (%)` is not null
    group by `Tehri_cloud_cover (%)`
    order by count(*) desc, `Tehri_cloud_cover (%)`
    limit 1
) as mode_value,
(
    select max(`Tehri_cloud_cover (%)`) - min(`Tehri_cloud_cover (%)`)
    from pt2
    where `Tehri_cloud_cover (%)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Tehri_wind_speed_10m (km/h)' as col_name,
(
    select avg(val)
    from
    (
        select `Tehri_wind_speed_10m (km/h)` as val,
               row_number() over(order by `Tehri_wind_speed_10m (km/h)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Tehri_wind_speed_10m (km/h)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Tehri_wind_speed_10m (km/h)`
    from pt2
    where `Tehri_wind_speed_10m (km/h)` is not null
    group by `Tehri_wind_speed_10m (km/h)`
    order by count(*) desc, `Tehri_wind_speed_10m (km/h)`
    limit 1
) as mode_value,
(
    select max(`Tehri_wind_speed_10m (km/h)`) - min(`Tehri_wind_speed_10m (km/h)`)
    from pt2
    where `Tehri_wind_speed_10m (km/h)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Tehri_shortwave_radiation (W/m²)' as col_name,
(
    select avg(val)
    from
    (
        select `Tehri_shortwave_radiation (W/m²)` as val,
               row_number() over(order by `Tehri_shortwave_radiation (W/m²)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Tehri_shortwave_radiation (W/m²)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Tehri_shortwave_radiation (W/m²)`
    from pt2
    where `Tehri_shortwave_radiation (W/m²)` is not null
    group by `Tehri_shortwave_radiation (W/m²)`
    order by count(*) desc, `Tehri_shortwave_radiation (W/m²)`
    limit 1
) as mode_value,
(
    select max(`Tehri_shortwave_radiation (W/m²)`) - min(`Tehri_shortwave_radiation (W/m²)`)
    from pt2
    where `Tehri_shortwave_radiation (W/m²)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Blr_temperature_2m (°C)' as col_name,
(
    select avg(val)
    from
    (
        select `Blr_temperature_2m (°C)` as val,
               row_number() over(order by `Blr_temperature_2m (°C)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Blr_temperature_2m (°C)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Blr_temperature_2m (°C)`
    from pt2
    where `Blr_temperature_2m (°C)` is not null
    group by `Blr_temperature_2m (°C)`
    order by count(*) desc, `Blr_temperature_2m (°C)`
    limit 1
) as mode_value,
(
    select max(`Blr_temperature_2m (°C)`) - min(`Blr_temperature_2m (°C)`)
    from pt2
    where `Blr_temperature_2m (°C)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Blr_relative_humidity_2m (%)' as col_name,
(
    select avg(val)
    from
    (
        select `Blr_relative_humidity_2m (%)` as val,
               row_number() over(order by `Blr_relative_humidity_2m (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Blr_relative_humidity_2m (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Blr_relative_humidity_2m (%)`
    from pt2
    where `Blr_relative_humidity_2m (%)` is not null
    group by `Blr_relative_humidity_2m (%)`
    order by count(*) desc, `Blr_relative_humidity_2m (%)`
    limit 1
) as mode_value,
(
    select max(`Blr_relative_humidity_2m (%)`) - min(`Blr_relative_humidity_2m (%)`)
    from pt2
    where `Blr_relative_humidity_2m (%)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Blr_cloud_cover (%)' as col_name,
(
    select avg(val)
    from
    (
        select `Blr_cloud_cover (%)` as val,
               row_number() over(order by `Blr_cloud_cover (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Blr_cloud_cover (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Blr_cloud_cover (%)`
    from pt2
    where `Blr_cloud_cover (%)` is not null
    group by `Blr_cloud_cover (%)`
    order by count(*) desc, `Blr_cloud_cover (%)`
    limit 1
) as mode_value,
(
    select max(`Blr_cloud_cover (%)`) - min(`Blr_cloud_cover (%)`)
    from pt2
    where `Blr_cloud_cover (%)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Blr_wind_speed_10m (km/h)' as col_name,
(
    select avg(val)
    from
    (
        select `Blr_wind_speed_10m (km/h)` as val,
               row_number() over(order by `Blr_wind_speed_10m (km/h)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Blr_wind_speed_10m (km/h)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Blr_wind_speed_10m (km/h)`
    from pt2
    where `Blr_wind_speed_10m (km/h)` is not null
    group by `Blr_wind_speed_10m (km/h)`
    order by count(*) desc, `Blr_wind_speed_10m (km/h)`
    limit 1
) as mode_value,
(
    select max(`Blr_wind_speed_10m (km/h)`) - min(`Blr_wind_speed_10m (km/h)`)
    from pt2
    where `Blr_wind_speed_10m (km/h)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Blr_shortwave_radiation (W/m²)' as col_name,
(
    select avg(val)
    from
    (
        select `Blr_shortwave_radiation (W/m²)` as val,
               row_number() over(order by `Blr_shortwave_radiation (W/m²)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Blr_shortwave_radiation (W/m²)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Blr_shortwave_radiation (W/m²)`
    from pt2
    where `Blr_shortwave_radiation (W/m²)` is not null
    group by `Blr_shortwave_radiation (W/m²)`
    order by count(*) desc, `Blr_shortwave_radiation (W/m²)`
    limit 1
) as mode_value,
(
    select max(`Blr_shortwave_radiation (W/m²)`) - min(`Blr_shortwave_radiation (W/m²)`)
    from pt2
    where `Blr_shortwave_radiation (W/m²)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Chn_temperature_2m (°C)' as col_name,
(
    select avg(val)
    from
    (
        select `Chn_temperature_2m (°C)` as val,
               row_number() over(order by `Chn_temperature_2m (°C)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Chn_temperature_2m (°C)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Chn_temperature_2m (°C)`
    from pt2
    where `Chn_temperature_2m (°C)` is not null
    group by `Chn_temperature_2m (°C)`
    order by count(*) desc, `Chn_temperature_2m (°C)`
    limit 1
) as mode_value,
(
    select max(`Chn_temperature_2m (°C)`) - min(`Chn_temperature_2m (°C)`)
    from pt2
    where `Chn_temperature_2m (°C)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Chn_relative_humidity_2m (%)' as col_name,
(
    select avg(val)
    from
    (
        select `Chn_relative_humidity_2m (%)` as val,
               row_number() over(order by `Chn_relative_humidity_2m (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Chn_relative_humidity_2m (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Chn_relative_humidity_2m (%)`
    from pt2
    where `Chn_relative_humidity_2m (%)` is not null
    group by `Chn_relative_humidity_2m (%)`
    order by count(*) desc, `Chn_relative_humidity_2m (%)`
    limit 1
) as mode_value,
(
    select max(`Chn_relative_humidity_2m (%)`) - min(`Chn_relative_humidity_2m (%)`)
    from pt2
    where `Chn_relative_humidity_2m (%)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Chn_cloud_cover (%)' as col_name,
(
    select avg(val)
    from
    (
        select `Chn_cloud_cover (%)` as val,
               row_number() over(order by `Chn_cloud_cover (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Chn_cloud_cover (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Chn_cloud_cover (%)`
    from pt2
    where `Chn_cloud_cover (%)` is not null
    group by `Chn_cloud_cover (%)`
    order by count(*) desc, `Chn_cloud_cover (%)`
    limit 1
) as mode_value,
(
    select max(`Chn_cloud_cover (%)`) - min(`Chn_cloud_cover (%)`)
    from pt2
    where `Chn_cloud_cover (%)` is not null
) as range_value;


insert into median_mode_range_weather_stats
select
'Chn_wind_speed_10m (km/h)' as col_name,
(
    select avg(val)
    from
    (
        select `Chn_wind_speed_10m (km/h)` as val,
               row_number() over(order by `Chn_wind_speed_10m (km/h)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Chn_wind_speed_10m (km/h)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Chn_wind_speed_10m (km/h)`
    from pt2
    where `Chn_wind_speed_10m (km/h)` is not null
    group by `Chn_wind_speed_10m (km/h)`
    order by count(*) desc, `Chn_wind_speed_10m (km/h)`
    limit 1
) as mode_value,
(
    select max(`Chn_wind_speed_10m (km/h)`) - min(`Chn_wind_speed_10m (km/h)`)
    from pt2
    where `Chn_wind_speed_10m (km/h)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Chn_shortwave_radiation (W/m²)' as col_name,
(
    select avg(val)
    from
    (
        select `Chn_shortwave_radiation (W/m²)` as val,
               row_number() over(order by `Chn_shortwave_radiation (W/m²)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Chn_shortwave_radiation (W/m²)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Chn_shortwave_radiation (W/m²)`
    from pt2
    where `Chn_shortwave_radiation (W/m²)` is not null
    group by `Chn_shortwave_radiation (W/m²)`
    order by count(*) desc, `Chn_shortwave_radiation (W/m²)`
    limit 1
) as mode_value,
(
    select max(`Chn_shortwave_radiation (W/m²)`) - min(`Chn_shortwave_radiation (W/m²)`)
    from pt2
    where `Chn_shortwave_radiation (W/m²)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Delhi_temperature_2m (°C)' as col_name,
(
    select avg(val)
    from
    (
        select `Delhi_temperature_2m (°C)` as val,
               row_number() over(order by `Delhi_temperature_2m (°C)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Delhi_temperature_2m (°C)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Delhi_temperature_2m (°C)`
    from pt2
    where `Delhi_temperature_2m (°C)` is not null
    group by `Delhi_temperature_2m (°C)`
    order by count(*) desc, `Delhi_temperature_2m (°C)`
    limit 1
) as mode_value,
(
    select max(`Delhi_temperature_2m (°C)`) - min(`Delhi_temperature_2m (°C)`)
    from pt2
    where `Delhi_temperature_2m (°C)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Delhi_relative_humidity_2m (%)' as col_name,
(
    select avg(val)
    from
    (
        select `Delhi_relative_humidity_2m (%)` as val,
               row_number() over(order by `Delhi_relative_humidity_2m (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Delhi_relative_humidity_2m (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Delhi_relative_humidity_2m (%)`
    from pt2
    where `Delhi_relative_humidity_2m (%)` is not null
    group by `Delhi_relative_humidity_2m (%)`
    order by count(*) desc, `Delhi_relative_humidity_2m (%)`
    limit 1
) as mode_value,
(
    select max(`Delhi_relative_humidity_2m (%)`) - min(`Delhi_relative_humidity_2m (%)`)
    from pt2
    where `Delhi_relative_humidity_2m (%)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Delhi_cloud_cover (%)' as col_name,
(
    select avg(val)
    from
    (
        select `Delhi_cloud_cover (%)` as val,
               row_number() over(order by `Delhi_cloud_cover (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Delhi_cloud_cover (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Delhi_cloud_cover (%)`
    from pt2
    where `Delhi_cloud_cover (%)` is not null
    group by `Delhi_cloud_cover (%)`
    order by count(*) desc, `Delhi_cloud_cover (%)`
    limit 1
) as mode_value,
(
    select max(`Delhi_cloud_cover (%)`) - min(`Delhi_cloud_cover (%)`)
    from pt2
    where `Delhi_cloud_cover (%)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Delhi_wind_speed_10m (km/h)' as col_name,
(
    select avg(val)
    from
    (
        select `Delhi_wind_speed_10m (km/h)` as val,
               row_number() over(order by `Delhi_wind_speed_10m (km/h)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Delhi_wind_speed_10m (km/h)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Delhi_wind_speed_10m (km/h)`
    from pt2
    where `Delhi_wind_speed_10m (km/h)` is not null
    group by `Delhi_wind_speed_10m (km/h)`
    order by count(*) desc, `Delhi_wind_speed_10m (km/h)`
    limit 1
) as mode_value,
(
    select max(`Delhi_wind_speed_10m (km/h)`) - min(`Delhi_wind_speed_10m (km/h)`)
    from pt2
    where `Delhi_wind_speed_10m (km/h)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Delhi_shortwave_radiation (W/m²)' as col_name,
(
    select avg(val)
    from
    (
        select `Delhi_shortwave_radiation (W/m²)` as val,
               row_number() over(order by `Delhi_shortwave_radiation (W/m²)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Delhi_shortwave_radiation (W/m²)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Delhi_shortwave_radiation (W/m²)`
    from pt2
    where `Delhi_shortwave_radiation (W/m²)` is not null
    group by `Delhi_shortwave_radiation (W/m²)`
    order by count(*) desc, `Delhi_shortwave_radiation (W/m²)`
    limit 1
) as mode_value,
(
    select max(`Delhi_shortwave_radiation (W/m²)`) - min(`Delhi_shortwave_radiation (W/m²)`)
    from pt2
    where `Delhi_shortwave_radiation (W/m²)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Hyd_temperature_2m (°C)' as col_name,
(
    select avg(val)
    from
    (
        select `Hyd_temperature_2m (°C)` as val,
               row_number() over(order by `Hyd_temperature_2m (°C)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Hyd_temperature_2m (°C)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Hyd_temperature_2m (°C)`
    from pt2
    where `Hyd_temperature_2m (°C)` is not null
    group by `Hyd_temperature_2m (°C)`
    order by count(*) desc, `Hyd_temperature_2m (°C)`
    limit 1
) as mode_value,
(
    select max(`Hyd_temperature_2m (°C)`) - min(`Hyd_temperature_2m (°C)`)
    from pt2
    where `Hyd_temperature_2m (°C)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Hyd_relative_humidity_2m (%)' as col_name,
(
    select avg(val)
    from
    (
        select `Hyd_relative_humidity_2m (%)` as val,
               row_number() over(order by `Hyd_relative_humidity_2m (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Hyd_relative_humidity_2m (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Hyd_relative_humidity_2m (%)`
    from pt2
    where `Hyd_relative_humidity_2m (%)` is not null
    group by `Hyd_relative_humidity_2m (%)`
    order by count(*) desc, `Hyd_relative_humidity_2m (%)`
    limit 1
) as mode_value,
(
    select max(`Hyd_relative_humidity_2m (%)`) - min(`Hyd_relative_humidity_2m (%)`)
    from pt2
    where `Hyd_relative_humidity_2m (%)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Hyd_cloud_cover (%)' as col_name,
(
    select avg(val)
    from
    (
        select `Hyd_cloud_cover (%)` as val,
               row_number() over(order by `Hyd_cloud_cover (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Hyd_cloud_cover (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Hyd_cloud_cover (%)`
    from pt2
    where `Hyd_cloud_cover (%)` is not null
    group by `Hyd_cloud_cover (%)`
    order by count(*) desc, `Hyd_cloud_cover (%)`
    limit 1
) as mode_value,
(
    select max(`Hyd_cloud_cover (%)`) - min(`Hyd_cloud_cover (%)`)
    from pt2
    where `Hyd_cloud_cover (%)` is not null
) as range_value;


insert into median_mode_range_weather_stats
select
'Hyd_wind_speed_10m (km/h)' as col_name,
(
    select avg(val)
    from
    (
        select `Hyd_wind_speed_10m (km/h)` as val,
               row_number() over(order by `Hyd_wind_speed_10m (km/h)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Hyd_wind_speed_10m (km/h)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Hyd_wind_speed_10m (km/h)`
    from pt2
    where `Hyd_wind_speed_10m (km/h)` is not null
    group by `Hyd_wind_speed_10m (km/h)`
    order by count(*) desc, `Hyd_wind_speed_10m (km/h)`
    limit 1
) as mode_value,
(
    select max(`Hyd_wind_speed_10m (km/h)`) - min(`Hyd_wind_speed_10m (km/h)`)
    from pt2
    where `Hyd_wind_speed_10m (km/h)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Hyd_shortwave_radiation (W/m²)' as col_name,
(
    select avg(val)
    from
    (
        select `Hyd_shortwave_radiation (W/m²)` as val,
               row_number() over(order by `Hyd_shortwave_radiation (W/m²)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Hyd_shortwave_radiation (W/m²)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Hyd_shortwave_radiation (W/m²)`
    from pt2
    where `Hyd_shortwave_radiation (W/m²)` is not null
    group by `Hyd_shortwave_radiation (W/m²)`
    order by count(*) desc, `Hyd_shortwave_radiation (W/m²)`
    limit 1
) as mode_value,
(
    select max(`Hyd_shortwave_radiation (W/m²)`) - min(`Hyd_shortwave_radiation (W/m²)`)
    from pt2
    where `Hyd_shortwave_radiation (W/m²)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Mumbai_temperature_2m (°C)' as col_name,
(
    select avg(val)
    from
    (
        select `Mumbai_temperature_2m (°C)` as val,
               row_number() over(order by `Mumbai_temperature_2m (°C)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Mumbai_temperature_2m (°C)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Mumbai_temperature_2m (°C)`
    from pt2
    where `Mumbai_temperature_2m (°C)` is not null
    group by `Mumbai_temperature_2m (°C)`
    order by count(*) desc, `Mumbai_temperature_2m (°C)`
    limit 1
) as mode_value,
(
    select max(`Mumbai_temperature_2m (°C)`) - min(`Mumbai_temperature_2m (°C)`)
    from pt2
    where `Mumbai_temperature_2m (°C)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Mumbai_relative_humidity_2m (%)' as col_name,
(
    select avg(val)
    from
    (
        select `Mumbai_relative_humidity_2m (%)` as val,
               row_number() over(order by `Mumbai_relative_humidity_2m (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Mumbai_relative_humidity_2m (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Mumbai_relative_humidity_2m (%)`
    from pt2
    where `Mumbai_relative_humidity_2m (%)` is not null
    group by `Mumbai_relative_humidity_2m (%)`
    order by count(*) desc, `Mumbai_relative_humidity_2m (%)`
    limit 1
) as mode_value,
(
    select max(`Mumbai_relative_humidity_2m (%)`) - min(`Mumbai_relative_humidity_2m (%)`)
    from pt2
    where `Mumbai_relative_humidity_2m (%)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Mumbai_cloud_cover (%)' as col_name,
(
    select avg(val)
    from
    (
        select `Mumbai_cloud_cover (%)` as val,
               row_number() over(order by `Mumbai_cloud_cover (%)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Mumbai_cloud_cover (%)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Mumbai_cloud_cover (%)`
    from pt2
    where `Mumbai_cloud_cover (%)` is not null
    group by `Mumbai_cloud_cover (%)`
    order by count(*) desc, `Mumbai_cloud_cover (%)`
    limit 1
) as mode_value,
(
    select max(`Mumbai_cloud_cover (%)`) - min(`Mumbai_cloud_cover (%)`)
    from pt2
    where `Mumbai_cloud_cover (%)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Mumbai_wind_speed_10m (km/h)' as col_name,
(
    select avg(val)
    from
    (
        select `Mumbai_wind_speed_10m (km/h)` as val,
               row_number() over(order by `Mumbai_wind_speed_10m (km/h)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Mumbai_wind_speed_10m (km/h)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Mumbai_wind_speed_10m (km/h)`
    from pt2
    where `Mumbai_wind_speed_10m (km/h)` is not null
    group by `Mumbai_wind_speed_10m (km/h)`
    order by count(*) desc, `Mumbai_wind_speed_10m (km/h)`
    limit 1
) as mode_value,
(
    select max(`Mumbai_wind_speed_10m (km/h)`) - min(`Mumbai_wind_speed_10m (km/h)`)
    from pt2
    where `Mumbai_wind_speed_10m (km/h)` is not null
) as range_value;

insert into median_mode_range_weather_stats
select
'Mumbai_shortwave_radiation (W/m²)' as col_name,
(
    select avg(val)
    from
    (
        select `Mumbai_shortwave_radiation (W/m²)` as val,
               row_number() over(order by `Mumbai_shortwave_radiation (W/m²)`) as rn,
               count(*) over() as total_count
        from pt2
        where `Mumbai_shortwave_radiation (W/m²)` is not null
    ) x
    where rn in ((total_count + 1) div 2, (total_count + 2) div 2)
) as median_value,
(
    select `Mumbai_shortwave_radiation (W/m²)`
    from pt2
    where `Mumbai_shortwave_radiation (W/m²)` is not null
    group by `Mumbai_shortwave_radiation (W/m²)`
    order by count(*) desc, `Mumbai_shortwave_radiation (W/m²)`
    limit 1
) as mode_value,
(
    select max(`Mumbai_shortwave_radiation (W/m²)`) - min(`Mumbai_shortwave_radiation (W/m²)`)
    from pt2
    where `Mumbai_shortwave_radiation (W/m²)` is not null
) as range_value;


select * from median_mode_range_weather_stats;
































































































































































































  