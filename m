Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291768;
	b=PDDceBixKe6FjhM4HflC/I6PBPPGXeJqK6euEcAbXbEYXbTG29jCeqxkdOwRWK1HaG/Z
	 AYxgVHl+ebveWJ2v4NLONTIYrRmBArVIofejSYH1D+oY67CrYbmo9EmXymg4dGNxe0aBo
	 uyM4ar718fthWaIt+BILy1DwQp1XGgH+ipIs0y3XJVa71fyZylsu2ujJjmckfq4cJdj7Z
	 Ajv72CL1qGcsKcJKFSmsDw/K7U4NVfZZjEVhAWtQC/gjv0Eqfz/HL+AtDFLZ8g74Wv/o2
	 WW8NWbhZF3wl7RdjjJjJ30xCjF4KyGwdxx+RVUP9umGN4Je9DxuqNiajcWtgsGtSItA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p20NeCeI8FYnDSw+VQeEh5zQokUorQnnM27cqZvCI1E=;
	b=k67pgRTGJ9FHUHEtX08UrONQJMzHdvau9gqIbcw5aH+vPheLUnt/3A4ziTGE6O4jDG8c
	 9Ki7iVFKE3WE4YbGejBjUp1lKBIHTzUOWoq7ycQdcE3cmyEu7IABj4MRMLnFqAQ0wrtf8
	 UR+S88geH6lz+U/z+MdhYmTeN8wshUxF/j9mc24JLBs99ZCUvcyMtMske+OUlyzbuab9p
	 WTTBa9je7hiOcy3z0HLwIg7CEfgwn0aS8pOd+k1j3O/4pZpS4ftOPPvUIfznPeU6Y8PQ+
	 xzr6TfnbwY8GRm5aTaOpH+jn2zoaHnqVJfJH32royUjH9KdRkFjbfinHBqFXPnjpwHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yar76m9A;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D25606A320
	for <linux-nfs@vger.kernel.org>; Sat, 26 Dec 2026 13:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D25606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yar76m9A
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bbeab7f0c3so1278670a91.1
        for <linux-nfs@vger.kernel.org>; Sat, 26 Dec 2026 05:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798291766; x=1798896566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p20NeCeI8FYnDSw+VQeEh5zQokUorQnnM27cqZvCI1E=;
        b=yar76m9AHYd6Du5FBDk2UQ7k9kQd0Utb70Vj/mjKjaUCtUX6ezqazY3I2qqP0Dp4/2
         AY3T59szW4pekryDZ2XNE8viyxh/cvgBX2t2imWeAzxXdxwPa5g8K4fQYB+eG0bHcs45
         4mnuGx/vU1RbTDbIY85os2BZYNBO8cF3v+yf8XjcanCXmZXfRckmK6+KCe5/oBk8UIk8
         cfJen2IT0hbmaJ313K7hvG/R8lmy/RCWzvJWR3jYjBjBCEtR2XErfWnROt5B4MGYVWT7
         B908XA6tKaV94BV3Sery1lXXb0dX7AFhYLQYZFqB8SnvEq7viCcubACRetoaPKp/DVRR
         H4rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291766; x=1798896566;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p20NeCeI8FYnDSw+VQeEh5zQokUorQnnM27cqZvCI1E=;
        b=T6y9qE99XOHVPSBr3Ybj1h5GUSsi2m/oH0o9SfJh2TWlBJ4Kj0To/NX+sE+NJqygC1
         5u1jKcUGgZyvM29gGJ2n4HqzMCbGbrjEY0jp9N/sKzCTBxj/4nYfKnx0T6crjPcg8yok
         T6AY65i04n7x+8185GAxTlI9ymFBYjgwlZGv8nQ6gqsexPCuGYjRVC32Yzw3a5Aycl/y
         Z4YEuEQJWuXtQ4sRk0i0C//v1oxzIR0vHjW0qkzcpa0RcKNI/goZ8bECkzaPirJHu4C6
         tFje6qyaeHqkgIcnomSHCsq8n2O86LJN6bOrq6CUmWuD2U0jubuvnraWod0cbGYVJVRK
         URZw==
X-Forwarded-Encrypted: i=1; AL+hErGZB+dLnqrOObT/QTwBzjIKcq3FeMa29tKqSBfLD3AeLlHQdgAvihdTLvvnMaWZstL8khKn7NthTNc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8HD4DDTvA9ijrbMzYkcJilz29oUd8exKXa4y5i2+IJ1Q53Apw
	o5cpwXEQci/wFMi3wMFDl9UYxrywUtBVuG85w1I+BDT1UIyLozonsbZWwEV/6Ajr
X-Gm-Gg: AZFdTZe6i30e0RINb3WremuPvxqfdo0A35jvY+nI/75FcX05P6I3T/z1SRdEPxkp5AP
	wAJpd9YKSvquRlmt5cDD/Uj+g28Jv24+UCKpCb1ELN2R3rDs4oZ93hPLKHBbbL7qJ06bnHLGgzx
	FaplZ8Pq/vzwIBMPDxwDfyCtXFOXt6e+rt/1hINRlpJ0YsLLb48i4ohvww5zRgs2R6N8BGC0gUt
	bPQQiFiGwOxzeW+9icmfaoMYH7V6xbTZ8OTaeOtD4QtZCVJGIT28WvgGBVD3UBAPO7fVPK/g5Eu
	RxqjiAnUn3BFcHXomM3ZHr1UEjsESZAqBX4qo28fLiW+lBQIXTMwvYY3xLqdK1TcfRTfYwTOzRf
	Fz5MUYtWSvxbhihkGbxcmEfMNhJv9PgSUBD7bsZbTzcz6VQHy4yFzg4oh1bPYAnYQzEo0LMWuwD
	U/Vy3e0GbFlS0P/YGt9/BLH6cfTisAV1cxDUi9E8WifgN7hXe6muX5FVyzyk8Ibv8YD494A4Ysx
	rPeQB+C5frmm8RLcJWd+rIhhjRHbtxqRwWv/0E9h7QaXtbij9c6j55J/TL+vyDsIkoFaYP3Y8BJ
	pRSyNyixr8NS2Jb+NCpjlRo5yViBG/ZNmnLbt06GEauO8LyttSrXSsIJdMB8tA32TI1ueX/y7ko
	=
X-Received: by 2002:a17:90b:588b:b0:3bb:97b9:9829 with SMTP id 98e67ed59e1d1-3bbbb482f97mr8084814a91.18.1798291765965;
        Sat, 26 Dec 2026 05:29:25 -0800 (PST)
Received: from localhost.localdomain ([112.158.7.247])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm30671223a91.5.2026.12.26.05.29.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 05:29:25 -0800 (PST)
From: Jiwoong Wi <dwdnlzj@gmail.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	stable@vger.kernel.org,
	bobtobabz@gmail.com,
	Jiwoong Wi <dwdnlzj@gmail.com>
Subject: [PATCH] SUNRPC: serialize backchannel client creation per connection
Date: Sat, 26 Dec 2026 22:29:17 +0900
Message-ID: <20261226132917.73568-1-dwdnlzj@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Different NFSv4.1 clients can share a server transport while their
callback workqueues run independently. Concurrent rpc_create() calls
can both observe an uninitialized xpt_bc_xps and allocate switches for
the same rpc_xprt. Each switch inserts the transport's single
xprt_switch list node into its own list, corrupting the lists and
causing invalid memory accesses during iteration or teardown.

Serialize backchannel rpc_create() calls with a mutex in svc_xprt.
Cover transport lookup and creation as well as switch allocation,
since xpt_bc_xprt is published before xpt_bc_xps is initialized.
The wrapper releases the mutex on both success and failure.

The NFSD caller holds a svc_xprt reference across rpc_create(), keeping
the connection alive while waiting for or holding the mutex. A dedicated
mutex keeps creation independent of xpt_mutex, which serializes sends.

On nfsd-testing 24aebe23e8bed40b365aa68c626c65e1c23e7e55, the
AUTH_SYS UID 1000 CREATE_SESSION reproducer triggered a KASAN
use-after-free read on an x86-64 QEMU kernel. With SUNRPC_DEBUG
disabled, it caused an Oops during switch teardown. With this change,
128 concurrent CREATE_SESSION pairs and 128 BIND_CONN_TO_SESSION
pairs succeeded. Tracing recorded one switch allocation for each of
the 256 newly created backchannel transports. CB_RECALL delivery over a
shared connection was verified, including after destroying a sibling
session. NFSv4.0 and NFSv4.1 mount, write, read, and unmount tests passed,
followed by clean NFSD shutdown. The test kernels used GCC 12.2, Generic
KASAN, and lockdep.

The vulnerability research and validation were conducted by members of
the Tobabz team as part of the Best of the Best 15th program.

Fixes: ad01b2c68d0a ("SUNRPC: Make rpc_clnt store the multipath iterators")
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoong Wi <dwdnlzj@gmail.com>
---
 include/linux/sunrpc/svc_xprt.h |  1 +
 net/sunrpc/clnt.c               | 36 +++++++++++++++++++++++----------
 net/sunrpc/svc_xprt.c           |  1 +
 3 files changed, 27 insertions(+), 11 deletions(-)

diff --git a/include/linux/sunrpc/svc_xprt.h b/include/linux/sunrpc/svc_xprt.h
index c10dea8c4..f08a077a4 100644
--- a/include/linux/sunrpc/svc_xprt.h
+++ b/include/linux/sunrpc/svc_xprt.h
@@ -80,6 +80,7 @@ struct svc_xprt {
 	struct net		*xpt_net;
 	netns_tracker		ns_tracker;
 	const struct cred	*xpt_cred;
+	struct mutex		xpt_bc_mutex;	/* serializes backchannel creation */
 	struct rpc_xprt		*xpt_bc_xprt;	/* NFSv4.1 backchannel */
 	struct rpc_xprt_switch	*xpt_bc_xps;	/* NFSv4.1 backchannel */
 };
diff --git a/net/sunrpc/clnt.c b/net/sunrpc/clnt.c
index 2f076b4bf..c39234907 100644
--- a/net/sunrpc/clnt.c
+++ b/net/sunrpc/clnt.c
@@ -519,17 +519,7 @@ static struct rpc_clnt *rpc_create_xprt(struct rpc_create_args *args,
 	return clnt;
 }
 
-/**
- * rpc_create - create an RPC client and transport with one call
- * @args: rpc_clnt create argument structure
- *
- * Creates and initializes an RPC transport and an RPC client.
- *
- * It can ping the server in order to determine if it is up, and to see if
- * it supports this program and version.  RPC_CLNT_CREATE_NOPING disables
- * this behavior so asynchronous tasks can also use rpc_create.
- */
-struct rpc_clnt *rpc_create(struct rpc_create_args *args)
+static struct rpc_clnt *__rpc_create(struct rpc_create_args *args)
 {
 	struct rpc_xprt *xprt;
 	struct xprt_create xprtargs = {
@@ -626,6 +616,30 @@ struct rpc_clnt *rpc_create(struct rpc_create_args *args)
 	}
 	return clnt;
 }
+
+/**
+ * rpc_create - create an RPC client and transport with one call
+ * @args: rpc_clnt create argument structure
+ *
+ * Creates and initializes an RPC transport and an RPC client.
+ *
+ * It can ping the server in order to determine if it is up, and to see if
+ * it supports this program and version.  RPC_CLNT_CREATE_NOPING disables
+ * this behavior so asynchronous tasks can also use rpc_create.
+ */
+struct rpc_clnt *rpc_create(struct rpc_create_args *args)
+{
+	struct rpc_clnt *clnt;
+
+	if (!args->bc_xprt)
+		return __rpc_create(args);
+
+	/* Initialize the shared backchannel transport and switch together. */
+	mutex_lock(&args->bc_xprt->xpt_bc_mutex);
+	clnt = __rpc_create(args);
+	mutex_unlock(&args->bc_xprt->xpt_bc_mutex);
+	return clnt;
+}
 EXPORT_SYMBOL_GPL(rpc_create);
 
 /*
diff --git a/net/sunrpc/svc_xprt.c b/net/sunrpc/svc_xprt.c
index 4e7e49e03..b4374399a 100644
--- a/net/sunrpc/svc_xprt.c
+++ b/net/sunrpc/svc_xprt.c
@@ -208,6 +208,7 @@ void svc_xprt_init(struct net *net, struct svc_xprt_class *xcl,
 	INIT_LIST_HEAD(&xprt->xpt_deferred);
 	INIT_LIST_HEAD(&xprt->xpt_users);
 	mutex_init(&xprt->xpt_mutex);
+	mutex_init(&xprt->xpt_bc_mutex);
 	spin_lock_init(&xprt->xpt_lock);
 	set_bit(XPT_BUSY, &xprt->xpt_flags);
 	xprt->xpt_net = get_net_track(net, &xprt->ns_tracker, GFP_ATOMIC);

base-commit: 24aebe23e8bed40b365aa68c626c65e1c23e7e55
-- 
2.54.0 (Apple Git-157)

