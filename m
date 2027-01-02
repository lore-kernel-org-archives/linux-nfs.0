Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798863560;
	b=ANZUcjo8Y+TSVT90+d6IOT0E/5jTeYwF0UYfNckjVQcZ5PydL/XxAJPqeF554L4RDueU
	 KbTrgx2ucf9ZsKvstnbt6YgkfwQ/PEauSTw5pe18yf9Iyqoyu47vp36B+KH1BMRj4yDeV
	 OymIZYMrsb9uT05d1qx9KKaceQD3sYdKAMmFnNUBBzvFeYUFubdWLQD6zhd7MYaABMi5O
	 LeOzZmMy3/53guWHU7QJMMarhueeNnUNQVu3Q7LpjegRITxpPgKpxRV1JlSzmAChlQXlD
	 YpJiareJKgT6e+JrQoCr7SuuD8Am1k1xYG30zWaCPT+sZ6A/eRblcDwE9ixJzsmq2gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798863560;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cM9mwROVbkAzWDJv71gD7LHzAh72Vn9zu96Cem1vkVs=;
	b=3wRWEfS5+/g+Mr4c/bXaPhPpSmB6KBs1o0LfD+MIJSm7hi8Xdi99AJGUkuOQw9gPq74N
	 s/FYK3ppbwzqMwgnE3Uy6hAmFZ0H10EttWNyDyiDrFLh5bvmfmdh76urL6o0CWC+MX1LN
	 aJhGScA3evrrD9w0KQC9qMZlqpBGpcLAGdQX2Lr1etzMJ3smAfF9E/lCSJyUujiaxU7Vw
	 J2P+RVKqLb9qoiyGy+j4D1b1rSXWLsTu+ZNadO6SUnpmgEoLMa8ZDduw0GF8pY4rsqcct
	 5gbRFZlsCnFKtzzu6sbJ6h4eoMa5pkStZh5DzKAUn5NWJYaBTXbWrY9YgJ5sFwEvAkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hr5In+Y8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 64409606A684;
	Sat,  2 Jan 2027 04:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hr5In+Y8
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 52D5F1F000C4;
	Sat,  2 Jan 2027 04:19:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798863560;
	bh=cM9mwROVbkAzWDJv71gD7LHzAh72Vn9zu96Cem1vkVs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Hr5In+Y8L9/VGrQ3cY1CMnN95RNPvQ0CmSY8BMAQeDDr4WtPSUqZMuoPmUniLYLiV
	 Aeo5Qax0J9KU8v4mpVsVlO4RFMrS7FtpCtC+BTSbw8kQRFFdeduAZFQcLWhZtelQW2
	 PYv6UJEPbGmZ/49/biFvxJK4VOe+dQLkYb4FdzjwZVCaE6fNKRSDWhFKXR1W8pFQjP
	 8Y+2nj8gWtPYNbd0iapVAVdF/VtiReJGISzGfa9mSOyyLL0+gwE1ejxVM+448oDi7Y
	 bkouiipsbnZrMZFSStEJOT4eGr9O745Z0mvugQtDypvrZPlbSQ0XofRMtURL+KIAxE
	 dm2Y2FYb4YlMg==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org,
	linux-afs@lists.infradead.org,
	linux-cifs@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-nvme@lists.infradead.org,
	linux-s390@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	netdev@vger.kernel.org,
	samba-technical@lists.samba.org,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Anna Schumaker <anna@kernel.org>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Christoph Hellwig <hch@lst.de>,
	David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Jakub Kicinski <kuba@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jens Axboe <axboe@kernel.dk>,
	Jonathan Corbet <corbet@lwn.net>,
	Keith Busch <kbusch@kernel.org>,
	Marc Dionne <marc.dionne@auristor.com>,
	=?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Sagi Grimberg <sagi@grimberg.me>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Simon Horman <horms@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Sven Schnelle <svens@linux.ibm.com>,
	Tom Talpey <tom@talpey.com>,
	Trond Myklebust <trondmy@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Willem de Bruijn <willemb@google.com>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>
Subject: [PATCH v11 13/15] KEYS: trusted: Unregister key type on module exit in TEE backend
Date: Sat,  2 Jan 2027 06:18:21 +0200
Message-ID: <20270102041823.1606873-14-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270102041823.1606873-1-jarkko@kernel.org>
References: <20270102041823.1606873-1-jarkko@kernel.org>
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

trusted_key_remove() is a TEE client bus .remove() callback that runs
when the underlying TEE device unbinds, whereas key_type_trusted is
owned by trusted.ko.

Once keys pin trusted.ko and unregister_key_type() no longer reaps
extant keys via key_type_dead, unregistering key_type_trusted from
trusted_key_remove() can run while trusted keys still exist.

Keep key_type_trusted registered until trusted_tee_exit(), matching the
other trusted-key backends, while trusted_key_remove() tears down the
TEE session so subsequent TEE operations return -ENODEV. If client
driver registration fails after a device was probed, unregister the key
type in trusted_tee_init(), as trusted_tee_exit() is not called then.

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/keys/trusted-keys/trusted_tee.c | 30 +++++++++++++++++++-----
 1 file changed, 24 insertions(+), 6 deletions(-)

diff --git a/security/keys/trusted-keys/trusted_tee.c b/security/keys/trusted-keys/trusted_tee.c
index 87ea549f7f0b..21fe9ecf89d8 100644
--- a/security/keys/trusted-keys/trusted_tee.c
+++ b/security/keys/trusted-keys/trusted_tee.c
@@ -57,6 +57,7 @@ struct trusted_key_tee_private {
 };
 
 static struct trusted_key_tee_private pvt_data;
+static bool trusted_key_registered;
 /* Do not hold this mutex across key type registration or unregistration. */
 static DEFINE_MUTEX(trusted_key_tee_mutex);
 
@@ -266,10 +267,15 @@ static int trusted_key_probe(struct tee_client_device *rng_device)
 	pvt_data.dev = dev;
 	mutex_unlock(&trusted_key_tee_mutex);
 
-	ret = register_key_type(&key_type_trusted);
-	if (!ret)
-		return 0;
+	if (!trusted_key_registered) {
+		ret = register_key_type(&key_type_trusted);
+		if (ret)
+			goto err_close_session;
+		trusted_key_registered = true;
+	}
+	return 0;
 
+err_close_session:
 	mutex_lock(&trusted_key_tee_mutex);
 	tee_client_close_session(ctx, pvt_data.session_id);
 out_ctx:
@@ -284,8 +290,6 @@ static int trusted_key_probe(struct tee_client_device *rng_device)
 
 static void trusted_key_remove(struct tee_client_device *dev)
 {
-	unregister_key_type(&key_type_trusted);
-
 	mutex_lock(&trusted_key_tee_mutex);
 	tee_client_close_session(pvt_data.ctx, pvt_data.session_id);
 	tee_client_close_context(pvt_data.ctx);
@@ -312,14 +316,28 @@ static struct tee_client_driver trusted_key_driver = {
 	},
 };
 
+static void trusted_tee_unregister_key_type(void)
+{
+	if (trusted_key_registered) {
+		unregister_key_type(&key_type_trusted);
+		trusted_key_registered = false;
+	}
+}
+
 static int trusted_tee_init(void)
 {
-	return tee_client_driver_register(&trusted_key_driver);
+	int ret;
+
+	ret = tee_client_driver_register(&trusted_key_driver);
+	if (ret)
+		trusted_tee_unregister_key_type();
+	return ret;
 }
 
 static void trusted_tee_exit(void)
 {
 	tee_client_driver_unregister(&trusted_key_driver);
+	trusted_tee_unregister_key_type();
 }
 
 struct trusted_key_ops trusted_key_tee_ops = {
-- 
2.47.3

