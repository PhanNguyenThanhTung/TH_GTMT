set(SDK_PATH "/home/artorius/SimplicityStudio/SDKs/simplicity_sdk")
set(COPIED_SDK_PATH "")
set(PKG_PATH "/home/artorius/.silabs/slt/installs")

add_library(slc_ OBJECT
    "../autogen/gatt_db.c"
)

target_include_directories(slc_ PUBLIC
   "../autogen"
)

target_compile_definitions(slc_ PUBLIC
)

target_link_libraries(slc_ PUBLIC
    "-Wl,--start-group"
    "-Wl,--end-group"
)
target_compile_options(slc_ PUBLIC
)

set(post_build_command )

target_link_options(slc_ INTERFACE
)

# BEGIN_SIMPLICITY_STUDIO_METADATA=eJy1VW2P2jgQ/itRPp6onWSBWyK61Ymlt1yXA0G2UlVXkXEMuE3syHG6rRD//cZ5g91uV+1KJyFjz4xnxs88Mzm4y9Xin+kkileLReSG7oG4q+ntX9Hs/TQ+VxE3JC5CxD26ve7OenG3mkzXcG385luWOl+5LoSSr4nrI4+4DpdMJULuQHAXvX11Sdw3V0SOc60+c2Yc+M+5Nt/XDP7BppETF4wcZ7xVacK1I2lmlbQ0asdlo7RqkfJWuaPGxMkGMQhaagESqw3xXmUcU22UFmWBbxSLI5rjm3d+/C/N+ji6if+O5hFe1oHxhJYBlirhF3GWl0Nv4OEmLD6LgJ/LYP+/Z7BvMxjjGqH6wJTcil2pqYEKtFld8y0tU0DUSemGpw8kG0V1MlFZDjc2IhXmO6iZylAhwLhAlR5JJXnoIa+qZw4PeXwjYyWiOkN8qy8ClO0Cv97aHfUCb+t7QV9kFwHcN0qlbE+FfOwEdEXy5ZlkQIsKQxmsAvZh4AUDNEQXKB79OfT8gT/yTsxIeMG0yC0QV2N8fqphewCVJSRumAd7YPd6Nl/eziaz6EO8ju6uZ4t4vri+u614/hH6Y1OK1Ag5/cbSEpxDZ3z81COu5pn6yhM4bmla8F5nuFalZrVdR+NzPvV+lEKNrctMJWXKq9ZrmyaczyuhA/0mi7CRviaEuHtj8hDj+/v7FjUAEBdFSy7EmdLcWjpNZtU1o8taKJLqXDJUx0UFN2WOaA6wxxsovEUNoR1jlXmeZA/uX5EKXSEBFjsFCqCLMVzXUdAfdsXWqIO7fctVhUGTE7zWejx+erISy+t5N24IeTxwQPLkyCGnoQMmTW/8yjutx2emFPgFA/g1s+rk/GxadUatKcyFk+EZD0DY1aVG1YrACwem8qQT4l/1uX+Zz9NcOYmqqiZ8Sc0ejvWAK0yZCBW21cTdm2tnZ11FftJX8B1ZTlfRrGqtgx0DwPSDJUpBoZXWRrEv76kWdJNC/xCrhuVwtOuxIk03zn7rov2GQTUFT94CcEXT1x0qDQV7Xa2rZ9sQT3cvzPadkDTtzCppw00Q+D07y6Th0ibq9y9Hl/5gNBgeey+Lun9J1OHA6wejvhdAZx3/AyoYs+A==END_SIMPLICITY_STUDIO_METADATA
