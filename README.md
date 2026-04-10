# База даних Barbershop

## Таблиця clients
client_id: int – ідентифікатор клієнта  
full_name: string – ПІБ клієнта  
phone: string – номер телефону  
email: string – електронна пошта  
birth_date: date – дата народження  

## Таблиця barbers
barber_id: int – ідентифікатор барбера  
full_name: string – ПІБ барбера  
specialization: string – спеціалізація  
phone: string – номер телефону  

## Таблиця services
service_id: int – ідентифікатор послуги  
service_name: string – назва послуги  
price: decimal – ціна  
duration_minutes: int – тривалість у хвилинах  

## Таблиця appointments
appointment_id: int – ідентифікатор запису  
client_id: int – клієнт  
barber_id: int – барбер  
service_id: int – послуга  
appointment_date: date – дата  
appointment_time: time – час  
status: string – статус запису  
