# 🚀 Kubernetes Probes – Liveness, Readiness & Startup (Complete Guide)

This repository contains a hands-on implementation of **Kubernetes health probes** using a Java Spring Boot application.  
I practiced and validated how each probe works in real-world scenarios and how they help prevent issues like **CrashLoopBackOff**, slow startup failures, and traffic misrouting.

---

## 🔍 What I Learned

### 🟦 1. Liveness Probe
Liveness probes check whether the container is *alive*.  
If the application hangs, deadlocks, or becomes unresponsive — Kubernetes automatically **restarts** it.

**Key use-cases:**
- Application freeze  
- Deadlocks  
- Infinite loops  
- Stuck threads  

---

### 🟩 2. Readiness Probe
Readiness probes ensure that the application is *ready to receive traffic*.  
If the probe fails, Kubernetes removes the pod from service endpoints.

**Key use-cases:**
- Database initialization  
- Cache warming  
- Configuration loading  
- Dependency startup delays  

---

### 🟪 3. Startup Probe
Startup probes are essential for **slow-starting apps** like Java Spring Boot.

They prevent Kubernetes from killing the container during startup.  
Until the startup probe succeeds, liveness & readiness probes are disabled.

**Key use-cases:**
- Heavy Java apps  
- Large bean initialization  
- Services with long boot times  

---

## 🏗️ Architecture Diagram

Below is a simple conceptual diagram of how all three probes work together inside Kubernetes:

<img width="1170" height="730" alt="image" src="https://github.com/user-attachments/assets/a745dded-5446-45bd-b665-aa9431ab772e" />


