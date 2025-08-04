require 'net/http'
require 'json'
require 'dotenv/load'

class HomeController < ApplicationController

    REAL_ESTATE_FUNDS = [
                            "RZTR11",
                            "XPLG11",
                            "GGRC11",
                            "GARE11",
                            "MXRF11",
                            "KNCR11",
                            "BTLG11",
                            "HSLG11",
                            "PORD11",
                            "NEWL11",
                            "CPTS11"]
    STOCKS = [
               {stock_code: 'BBSE3'}
              # {stock_code: 'BBAS3'},
              # {stock_code: 'CMIG4'},
              # {stock_code: 'PETR4'},
              # {stock_code: 'ITSA4'},
              # {stock_code: 'BRBI11'},
              # {stock_code: 'FIQE3'}
    ]

    def index
         puts "Bearer Token: #{ENV['BEARER_TOKEN'].inspect}" # Adicione esta linha para debug
        @stocks_funds = []

        STOCKS.each do |stock|
            url = URI("https://brapi.dev/api/quote/#{stock[:stock_code]}")

            http = Net::HTTP.new(url.host, url.port)
            http.use_ssl = (url.scheme == "https")

            request = Net::HTTP::Get.new(url)
            request['Authorization'] = "Bearer #{ENV['BEARER_TOKEN']}"


            response = http.request(request)

            data = JSON.parse(response.body)

            hash = {}

            puts data

            UserMailer.welcome_email().deliver_now
        end
    end
end
