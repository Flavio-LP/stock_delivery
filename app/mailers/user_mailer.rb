class UserMailer < ApplicationMailer
  def welcome_email()
    mail(to: ENV['EMAIL'], subject: 'Bem-vindo ao Meu App!')
  end
end