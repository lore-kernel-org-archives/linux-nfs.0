Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598008;
	b=cSguesiSZOB3v6riT7BXDOkW13yDWAK0xIYDzSIH0+j0vK3eEQSuLn5KTEk/GIMcfdFb
	 owzZwrSY47Ndc1qZvEPk+YRBZ87B9oyiGKR0Awp4OYvz7LqirXJDCGGtO7x0fm2Q3KLXB
	 71/HdMBzBfamkiqkNd2ZJqO/n5tdwTrWIDjkLpHdnMegEAQkWOJ8WouNsVekIfPok334t
	 jcSwKhtJfnSx3l7iqY0TWbzI+9P4/bhwbO2w1Xjqr8Gy2x4CNeeUxDpQvQh0FLCW8yVzd
	 IQ3Lf4lZpuUDoOuE+FVVOqc4FpANPt8al6uQNMElPBdeGHXhJfnQtsAKK6jxRfCYNzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598008;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=NHscvM2h4alwzepQX0m77W+1c5yToOx0nWBuGMcQOH4=;
	b=Tg8BjEv2s8YtR9zpFd/m42psXUVwYqqSiWag1bMBD6p9NzYMy9Pk2GhrbWDSeUawB0yn
	 b11bYN2ZiktPBeRsmVzA9g/glkMt4SS3QCtnAyi+ptxpgRDMh7rwjY2kmA8ihJ6oQFeVn
	 Z6dkvZvrpH3xUXAgE/+6i9FkuOrGdPgHYo4VbyUkFPxQ0Egs1aeRlq9PPfsAJjw2rUBIr
	 c2AXtceBK9CIotZRiX8jdTj4+izJssqnQq1h4iyt7epEgM1/WAibGwo0ZDgPEKtQeNLU/
	 lVmkA9/GbJMnTw09XKtr9AhAyt1Td09XpuFooH7RlLKcYKFFah5W5btCidTLjHe85qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dokw7Txx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C15606A689;
	Fri, 18 Dec 2026 12:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dokw7Txx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 707BA1F000DC;
	Fri, 18 Dec 2026 12:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598008;
	bh=NHscvM2h4alwzepQX0m77W+1c5yToOx0nWBuGMcQOH4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Dokw7TxxGbVlHIfcW05Rokby6r6qamLpYy8TRDUqt6ARe5JHcxwUp7jJkvwbdU+Es
	 wFl5IXQGHHEz9rBJQmtGW9ZsNi8r4mjld/0iwMG8xsQYYviGUG5ASGYc/KNivOt5vp
	 gmbLx8KzcphO139BX4z1FxKa3itG3hzorP0pLmgjKRuH++Gm0Z9wfxn/iX8gBORi3y
	 13qrVQvl0/9J+q49pr/o/u+93gAn5+viO2/oCIsbQwtLX2AiRJVsS0iW60qg25gZoB
	 l8ODWR+wjYt0EvsezuRFqFu1h/9RyHbls5WXNjxtFQr9pIi+G+9iVZw8KTOU0l1asq
	 ISDmiASJWKkwQ==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:46:20 -0500
Subject: [PATCH v3 11/26] NFS: return NFS4ERR_DELAY when a referring call
 wait times out
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-nfs-write-congestion-v3-11-1da701b0b38a@kernel.org>
References: <20261218-nfs-write-congestion-v3-0-1da701b0b38a@kernel.org>
In-Reply-To: <20261218-nfs-write-congestion-v3-0-1da701b0b38a@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Tim Menninger <tmenninger@everpuredata.com>, 
 Gary Kim <gakim@janestreet.com>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, Jeff Layton <jlayton@kernel.org>, 
 linux-nfs@vger.kernel.org, linux-doc@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1796; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=yx8mXymHQQ2LlAXOCq6C32Dn+tChEQMNGVekNd3pPnY=;
 b=kA0DAAoBAA5oQRlWghUByyZiAGslKybIyIoMTC9t20RTyuBrMP5z6gZ5/n6TNayUlcnd16pNo
 IkCMwQAAQoAHRYhBEvA17JEcbKhhOr10wAOaEEZVoIVBQJrJSsmAAoJEAAOaEEZVoIV9iUQAKpS
 tTEb5kT4vr0v74crErOcI1EfV7xYb80JrWNNVI5ajO0q/3SvK2Awr5M7CQ3jgFI3HvTvqzbbfmq
 zgvn1PKMk7P7x25Ua6Iwmj5bKpc6PgbKrAXbCsgJqI6aepqhQaWazPrK9u7KNhMtDB8I8CUoI5T
 PHG0zME0+mdwQWdsS0m9kQuDKq6TMEKKUlj9vHVAZ4yQWfUgZgm77pDsqiDmMuIhO1bqY6jJB44
 VOZ1Tct2kvCa3r0g+0CdpieA4Md7Mqr7RuWBq9uDW4MhNJj+yZEklSOk6mp7Xnh+JLKSMuGIfmp
 IThu58anoLSfGqiVpH8G1L9GOqN4nv3/tTw6dNpaPxwwvIXJYhnqAIfEJEgA0uiPK2xIHkHD4kt
 ZvVhJRQ6OMelNPJvv6ayQf0x6pMUIpLTQo7Lma2ceWoCKfrZYq6TRouHjhdRzLcoCtmuwTiz048
 7a/aNT51g+jkRb88B9lavDNBTsCmljlTSn5hT1QhKyjOi7yDC8G1tOnKklsrImGUhir/qoUo5Y7
 Cq9k8ARbI4MPmq94iH/3S4WvroA0NJF45Eo+u/v01GwSe6EVc9VqqfeVqCn+QNlBp1iQwo6AYVt
 DJcitnHp5R//+gCB8juifJgmytXg64L2p6UcQvaRUFi2Dn/qCkM7XAW3B1s+GhNJhP4S6mA8wxx
 0a6zT
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

When a CB_SEQUENCE names referring calls that are still in flight,
referring_call_exists() waits up to half a second for each of them,
and nfs4_callback_sequence() answers NFS4ERR_DELAY if the wait fails.
But referring_call_exists() stores the result of the comparison
"nfs4_slot_wait_on_seqid(...) < 0", so a timeout gives a status of 1,
not -ETIMEDOUT. The function then returns the count of referring calls
found so far, which is never negative, and the client processes the
callback while the referring call is still in flight. For CB_GETATTR,
that means it answers with the attributes from before the call it was
told to wait for.

The comparison dates from the commit that added the wait, whose caller
tested the result for true. Commit 8618289c4655 ("NFSv4: Fix a sleep in
atomic context in nfs4_callback_sequence()") changed the caller to test
for a negative value, but kept the comparison, so a timeout has not
given NFS4ERR_DELAY since.

Keep the error from nfs4_slot_wait_on_seqid(), so that a timeout gives
NFS4ERR_DELAY again.

Fixes: 8618289c4655 ("NFSv4: Fix a sleep in atomic context in nfs4_callback_sequence()")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/callback_proc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/nfs/callback_proc.c b/fs/nfs/callback_proc.c
index f9362f7409d1..b8066b568967 100644
--- a/fs/nfs/callback_proc.c
+++ b/fs/nfs/callback_proc.c
@@ -513,7 +513,7 @@ static int referring_call_exists(struct nfs_client *clp,
 			ref = &rclist->rcl_refcalls[j];
 			spin_unlock(lock);
 			status = nfs4_slot_wait_on_seqid(tbl, ref->rc_slotid,
-					ref->rc_sequenceid, HZ >> 1) < 0;
+					ref->rc_sequenceid, HZ >> 1);
 			spin_lock(lock);
 			if (status)
 				goto out;

-- 
2.56.1

