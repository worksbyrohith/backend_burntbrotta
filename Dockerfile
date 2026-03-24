# Stage 1: Build
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /app

COPY *.csproj ./
RUN dotnet restore

COPY . ./
RUN dotnet publish -c Release -o /out

# Stage 2: Runtime
FROM mcr.microsoft.com/dotnet/aspnet:10.0
WORKDIR /app

COPY --from=build /out ./

ENV ASPNETCORE_URLS=http://+:5231

EXPOSE 5231

ENTRYPOINT ["dotnet", "FoodOrderingPlatform.Api.dll"]