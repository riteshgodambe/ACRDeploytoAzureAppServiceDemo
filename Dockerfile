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
COPY ["BasicASPNETCoreWebApplication.csproj", "./"]
RUN dotnet restore "BasicASPNETCoreWebApplication.csproj"

# Copy the remaining source code and build
COPY . .
RUN dotnet build "BasicASPNETCoreWebApplication.csproj" -c Release -o /app/build

# Stage 3: Publish the application
FROM build AS publish
RUN dotnet publish "BasicASPNETCoreWebApplication.csproj" -c Release -o /app/publish /p:UseAppHost=false

# Stage 4: Final production image
FROM base AS final
WORKDIR /app
COPY --from=publish /app/publish .
ENTRYPOINT ["dotnet", "BasicASPNETCoreWebApplication.dll"]