Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798863518;
	b=ben9nBvyJWqehZzigyKdPvasMDwSpn0vuwLWzh9I/hOBa9T4o7ZP7+mWBRUQQot2w9dy
	 1PMfsFPbbJi/7sI2ANxLGF75cD7i0ucR4Kg+eNQ2WWmRnx1VyHj9AGgIFuKhQlLGgUcae
	 hL9JstNHvli9qWs8EygazwFrbM0hGw0jWy6rS7Q4cu69ot1m4mACFjreWGPUiGUU00nkd
	 XRfBXTKgbSUl6pYlsd5uzl9oWKrL5Z0Q3vPnvBjHkqhNB1GjpCEKpVxoiVzpwnSUT2ezu
	 TLYr8TeZXpqv4W/NIqDnKNlMKB72z4h1IeKY3SYkue2Xp+5cO1Hg0PIyFcaIopGGW1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798863518;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vLlj6LAIGeYX532xW0s/XjFaq3widbO/eHUwE2kW0YM=;
	b=EtKOpPtTc/nybHc3X1PAhBGqDeJuOMs1hb/tKlldPElKC8SPruYb33TF81wub0r1gFTR
	 oKwTpiLcsfbitvzIyP7CiUpCdvHX4SH6/rvtsulW+dsc7gGt8QaTK+oe8i1SO927DiLJc
	 EGbRyun2cJC8+Boua2KcnHJCw1xdwdcC0Cf661R4kmYyZQ5h3o3kOXTRm3KjztjpncUoh
	 sygJ9RTbhB/rEUruqV3Onw+qIcJcb583qWj6xCA2PTE0/bRpN5v0/Wra0OIQ0qYFvttxx
	 mMsP2giO9JMWakmbIJ8n09RJ7OtkPqjW00sJg/pyGC1c+DjDOZJoDl5CmCmg3FjuYrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NomUadbj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 6825C606A683;
	Sat,  2 Jan 2027 04:18:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NomUadbj
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 429061F000E6;
	Sat,  2 Jan 2027 04:18:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798863518;
	bh=vLlj6LAIGeYX532xW0s/XjFaq3widbO/eHUwE2kW0YM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NomUadbjXffeUs2InTQO6ziPPlLUyz4XqmEzQvxU2mrdrJLkGsgUW7foaJqxN85hb
	 LyK//UIATiWy75AuSLpEbUt8nfJn9fJ33RKT3rdmz4DmhzsdHsFFYEtBB8BwtPPsel
	 GbBTKQF31EtD+jaYuKT+mqiJQuYSXK74Pc7xcSlBrw5SteFSzmMJDl1X2vU/LcgYr/
	 h5B0OuUA7pp2hprhmGAyTp93zS6MxMC63f02vfdrAQAe9fQRA850NhBzsN+nc32YL2
	 rTlnpk1DL1wCgs8V0lfX5+kjihIZLtg3c686V9lW2FdU5/+4ssdJ7p2iWcsyLDUUGf
	 +rNJAAGtwoIOQ==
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
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH v11 02/15] rxrpc: Release conn->key when init_connection_security() fails
Date: Sat,  2 Jan 2027 06:18:10 +0200
Message-ID: <20270102041823.1606873-3-jarkko@kernel.org>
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

Clear conn->key before calling key_put() when init_connection_security()
fails, publish conn->key with smp_store_release(), and read its serial
under rcu_read_lock() in rxrpc_connection_seq_show().

Fixes: 17926a79320a ("[AF_RXRPC]: Provide secure RxRPC sockets for use by userspace and kernel both")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 net/rxrpc/conn_event.c | 7 ++++++-
 net/rxrpc/key.c        | 3 ++-
 net/rxrpc/proc.c       | 6 +++++-
 net/rxrpc/rxgk.c       | 3 ++-
 4 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/net/rxrpc/conn_event.c b/net/rxrpc/conn_event.c
index 611c790bc6d0..096807f13354 100644
--- a/net/rxrpc/conn_event.c
+++ b/net/rxrpc/conn_event.c
@@ -298,8 +298,13 @@ static int rxrpc_process_event(struct rxrpc_connection *conn,
 
 		ret = conn->security->init_connection_security(
 			conn, conn->key->payload.data[0]);
-		if (ret < 0)
+		if (ret < 0) {
+			struct key *key = conn->key;
+
+			WRITE_ONCE(conn->key, NULL);
+			key_put(key);
 			return ret;
+		}
 
 		spin_lock_irq(&conn->state_lock);
 		if (conn->state == RXRPC_CONN_SERVICE_CHALLENGING) {
diff --git a/net/rxrpc/key.c b/net/rxrpc/key.c
index cbd26da44951..8fb30848011d 100644
--- a/net/rxrpc/key.c
+++ b/net/rxrpc/key.c
@@ -686,7 +686,8 @@ int rxrpc_get_server_data_key(struct rxrpc_connection *conn,
 	if (ret < 0)
 		goto error;
 
-	conn->key = key;
+	/* Pair with READ_ONCE() in rxrpc_connection_seq_show(). */
+	smp_store_release(&conn->key, key);
 	_leave(" = 0 [%d]", key_serial(key));
 	return 0;
 
diff --git a/net/rxrpc/proc.c b/net/rxrpc/proc.c
index e9a27fa7b25d..8c17514c0c57 100644
--- a/net/rxrpc/proc.c
+++ b/net/rxrpc/proc.c
@@ -146,6 +146,7 @@ static int rxrpc_connection_seq_show(struct seq_file *seq, void *v)
 	struct rxrpc_connection *conn;
 	struct rxrpc_net *rxnet = rxrpc_net(seq_file_net(seq));
 	const char *state;
+	key_serial_t kserial;
 	char lbuff[RXRPC_PROC_ADDRBUF_SIZE], rbuff[RXRPC_PROC_ADDRBUF_SIZE];
 
 	if (v == &rxnet->conn_proc_list) {
@@ -168,6 +169,9 @@ static int rxrpc_connection_seq_show(struct seq_file *seq, void *v)
 	scnprintf(lbuff, sizeof(lbuff), "%pISpc", &conn->local->srx.transport);
 	scnprintf(rbuff, sizeof(rbuff), "%pISpc", &conn->peer->srx.transport);
 print:
+	rcu_read_lock();
+	kserial = key_serial(READ_ONCE(conn->key));
+	rcu_read_unlock();
 	state = rxrpc_is_conn_aborted(conn) ?
 		rxrpc_call_completions[conn->completion] :
 		rxrpc_conn_states[conn->state];
@@ -182,7 +186,7 @@ static int rxrpc_connection_seq_show(struct seq_file *seq, void *v)
 		   refcount_read(&conn->ref),
 		   atomic_read(&conn->active),
 		   state,
-		   key_serial(conn->key),
+		   kserial,
 		   conn->tx_serial,
 		   conn->hi_serial,
 		   conn->channels[0].call_id,
diff --git a/net/rxrpc/rxgk.c b/net/rxrpc/rxgk.c
index 77a67ace1d24..ad0c883ab5d8 100644
--- a/net/rxrpc/rxgk.c
+++ b/net/rxrpc/rxgk.c
@@ -1255,7 +1255,8 @@ static int rxgk_verify_response(struct rxrpc_connection *conn,
 	if (ret < 0)
 		goto out_gk;
 
-	conn->key = key;
+	/* Pair with READ_ONCE() in rxrpc_connection_seq_show(). */
+	smp_store_release(&conn->key, key);
 	key = NULL;
 	ret = 0;
 out_gk:
-- 
2.47.3

