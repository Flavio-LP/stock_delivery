require 'net/http'
require 'json'
require 'dotenv/load'

class HomeController < ApplicationController

    STOCKS = [
                {stock_code: 'BBSE3'},
                {stock_code: 'BBAS3'},
                {stock_code: 'CMIG4'},
                {stock_code: 'PETR4'},
                {stock_code: 'ITSA4'},
                {stock_code: 'BRBI11'},
                {stock_code: 'FIQE3'},
                {stock_code: 'RZTR11'},
                {stock_code: 'XPLG11'},
                {stock_code: 'GGRC11'},
                {stock_code: 'GARE11'},
                {stock_code: 'MXRF11'},
                {stock_code: 'KNCR11'},
                {stock_code: 'BTLG11'},
                {stock_code: 'HSLG11'},
                {stock_code: 'PORD11'},
                {stock_code: 'NEWL11'},
                {stock_code: 'CPTS11'}
    ]

    def index
        @stocks_funds = []

        STOCKS.each do |stock|
            url = URI("https://brapi.dev/api/quote/#{stock[:stock_code]}")

            http = Net::HTTP.new(url.host, url.port)
            http.use_ssl = (url.scheme == "https")

            request = Net::HTTP::Get.new(url)
            request['Authorization'] = "Bearer #{ENV['BEARER_TOKEN']}"


            response = http.request(request)

            data = JSON.parse(response.body)


            data = data["results"][data["results"].size-1]
#   
            stock_fund = {  symbol:  data['symbol'], #Simbolo da ação/fii
                            currency:  data['currency'], #Moeda
                            logo:  data['logourl'], #Logo 
                            regularMarketTime:  data['regularMarketTime'], #data da última cotação
                            regularMarketPrice:  data['regularMarketPrice'], #Preço atual/último negócio registrado.
                            priceEarnings:  data['priceEarnings'], #Preço/Lucro
                            earningsPerShare:  data['earningsPerShare']} # Lucro por ação



            @stocks_funds << { data: stock_fund }

        end

        UserMailer.welcome_email(@stocks_funds).deliver_now
    end
end
