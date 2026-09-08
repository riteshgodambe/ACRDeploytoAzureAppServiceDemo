# Stage 1: Base image for runtime
FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS base
USER app
WORKDIR /app
EXPOSE 8080
EXPOSE 8081

# Stage 2: Build environment
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src

# Copy the csproj file and restore dependencies
COPY ["ACRDeploytoAzureAppServiceDemo.csproj", "./"]
RUN dotnet restore "ACRDeploytoAzureAppServiceDemo.csproj"

# Copy the remaining source code and build
COPY . .
RUN dotnet build "ACRDeploytoAzureAppServiceDemo.csproj" -c Release -o /app/build

# Stage 3: Publish the application
FROM build AS publish
RUN dotnet publish "ACRDeploytoAzureAppServiceDemo.csproj" -c Release -o /app/publish /p:UseAppHost=false

# Stage 4: Final production image
FROM base AS final
WORKDIR /app
COPY --from=publish /app/publish .
ENTRYPOINT ["dotnet", "ACRDeploytoAzureAppServiceDemo.dll"]