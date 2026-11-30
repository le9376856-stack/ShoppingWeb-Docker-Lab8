
# Build ASP.NET Core MVC 8.0
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build

WORKDIR /src

COPY ShoppingWeb.csproj ./
RUN dotnet restore ShoppingWeb.csproj

COPY . .
RUN dotnet publish ShoppingWeb.csproj -c Release -o /app/publish --no-restore

# Run application
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS runtime

WORKDIR /app

COPY --from=build /app/publish .

ENV ASPNETCORE_URLS=http://+:8080
EXPOSE 8080

ENTRYPOINT ["dotnet", "ShoppingWeb.dll"]
