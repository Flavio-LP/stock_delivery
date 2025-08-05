class UserMailer < ApplicationMailer
  
  def welcome_email(stocks_funds)
    @stocks_funds = stocks_funds
    mail(to: ENV['EMAIL'], subject: 'Bem-vindo ao Meu App!')
  end
end