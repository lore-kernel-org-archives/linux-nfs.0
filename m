Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998027;
	b=Ivl1gz6PEFn4JDr/wKzsoCDOL2LHKqAdWUQMIa3YTVuacPeZt149WP9fKRsmPEn24FaX
	 HEpKCt8AVOiKW7XtNn7AX6nOBDCHQJszw6z9cLZZw8No/+56EXOQoPz9SMHUSyjIcfQjk
	 avKBG/wNzuPuBKB2hpmi7eZwHr8HPw1UzWWovAjMMCJaCKyjwbbC4Ic1og3pmQ5M1FoH1
	 Q8l2eeUKvLKUooeo495T6n+DIEhIK8rMaaNjyF4sGaPZEZzbPeJuc/ZnypqzUM+D9cHjD
	 TQq76ZVTusfXUmAYvlEf9NYzvUzfEuyoN5xFrtUVjT9Zhb8gRbvBBnxWQ+drHAXWWaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998027;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qKC/+pumKsb8sC70sG6X4tuC2b3m/U1FBarmMNwR/is=;
	b=tiqUpyB+Ik4+B+sU2p28rFFE6dl9zTeCDErQ6aI2cb816jxsyGsm2FPwCbeyAvpFIqv+
	 fe24+Mfd6rm+UwOUP9OaqCxL5h3Z7NgScsKnru2A4dEr+kIUhsstBHXJQ7W0K/9UCrL6h
	 831eM0GmCajeuxayG/hC2pblpBYpj8Nzs93ykOk2QTNc+RPouo9rzkCNZd6OyhWhCrPMQ
	 Ox/b22JPtS4K9aB3DpaQCD/b+6ZPh/+Y0DJTDsgeLFNX1L/AWaQ9vSBS5lam7B6vWhTg+
	 t7qQbgNJ1Sc7LLdN4elsHwFFlx7+04yP01GTuCo5sQbtnIxElAagZ2iNQd74dBvIPig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CvQWw86M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 862A6606A31A;
	Fri, 11 Dec 2026 14:07:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CvQWw86M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D40C1F00A10;
	Fri, 11 Dec 2026 14:07:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998027;
	bh=qKC/+pumKsb8sC70sG6X4tuC2b3m/U1FBarmMNwR/is=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CvQWw86MLe6enDrzp2UUMOg3JW4XbUoTW7HySNo2ZkN0hTVhmslxEa3kJ6flYXF8q
	 kOBkbE2YnndPRhd2OIC+zFc9n2XLr4QvJJUeTnk/f2pY6wduNuqgqFuh3PyJnDNOAp
	 sVGqNDdmk8d5RhY4NaqCfHACFWZwnpLLI1BwDLvQoZejFIkEQSxb4J3ri1rUuJULd6
	 BTkrEI+nwbGpWOOpHOK8guJ1NEH7+Hy2pf5/tGqvwJUsIl8v45sRTmor1zf8PnkAp1
	 Wf3/Yhvluoe/dDrLdTGk/FVMcYCTzzLhkr7DCcwN5jjuZrn9/KwHExd9QQNRILv433
	 UgfKY9eIKg9lg==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 11 Dec 2026 09:06:16 -0500
Subject: [PATCH v2 10/23] NFS: don't block in getattr's flush under a
 delegated mtime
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
Message-Id: <20261211-nfs-write-congestion-v2-10-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
In-Reply-To: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Jan Kara <jack@suse.cz>, Sagi Grimberg <sagi@grimberg.me>, 
 Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2092; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=8ziBdQxzqDVdZ19fahu0yjuNgx/wnNiFOCj5EQ0PoSQ=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrHAN8k6HRz9T/b9FgKIOXxfAOQFxAGkSwJn9ET
 xCWaNgE0tiJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxwDfAAKCRAADmhBGVaC
 FedPD/9sQELIiVLnZ4NfUQ5WWJeWUQ1AEEvUlwfCPBVsOL/8x0eRzQPIwzKpd9x2qhfMv9ewERz
 O1KdPKxqXLgEdYQPsBWw90LIspDbybfneXhlZJ/ZhpGD5nKrC/q13RjOBwxTt1cQ7u6iVEsi6q8
 gBTCKYna0QlKaoMIgVdi+dKWddjKOOO91f196F/gCk2lM0q7MQ0d62xmWhGBrQhfHoL9+EhphvG
 ZWjVs0ISgHrQAXUZ7yOQ1Y5SbYPQdU3Hdm4Z5C4MKoINdep6ITT0PecZ0Uvj43AAd0Gb38pqB7Q
 AEhHCaVfN8Qh1PUD1XdF/1h56D5eaPOXUq0+vWPEhNdDgfoeoyb+27ehL2iOKSTUWzxTX3TsGgv
 hpja0Eg5eY/w9Sz46r07HHTTm+DK1wgWWX1GdcDesDIVouZvGDXkxj2i5zbSed4myibGRtmuXe7
 J+kQok+LK9Kaj3usYE4BileTZRcy4yQRvvAa6Rul7adVOD75re46bmUjBGf1jkOuSidL5Eqy/r6
 2CO7Er8rKxTX2sDF8zH4BX5kU2Y7UuqvLj+v5vdQOfLgdLsN/HZFtmG1IoSlwmw8fB7v0q9gtt/
 mJmm3tXb1doCt71p2bPcewc0dkhW7kW+CcN/NgiI2O7unec+9X3pI733rqgUs1YVF2i/VPuoybg
 2d4C6EwQ94hj49Q==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

Since commit e12912d94137 ("NFSv4: Add support for delegated atime and
mtime attributes"), nfs_getattr() only starts writeback, with
filemap_fdatawrite(), when the client holds a delegation of the mtime.
The client keeps the timestamps itself then, so getattr doesn't need the
data on the server, and the flush is opportunistic.

But filemap_fdatawrite() is WB_SYNC_ALL writeback. It submits every
dirty folio before it returns, and since "NFS: throttle writeback in the
writepages loop, for all sync modes" it waits for write congestion along
the way. So stat() of a file with a lot of dirty data blocks until all
but nfs_congestion_kb of it is in flight. On a 25GbE link, stat() of a
file with 4GB dirty took 1.4s. rm, which stats each file before it
unlinks it, ends up writing back data that it is about to delete.

Use nfs_flush_nowait() instead. It starts writeback of the whole file
the same way, but stops at the first WRITE to a congested server and
hands the rest to a throttled work item, so stat() doesn't wait.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/inode.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/inode.c b/fs/nfs/inode.c
index 037a1a78a06a..3817b78f7602 100644
--- a/fs/nfs/inode.c
+++ b/fs/nfs/inode.c
@@ -1024,11 +1024,16 @@ int nfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 		goto out_no_revalidate;
 	}
 
-	/* Flush out writes to the server in order to update c/mtime/version.  */
+	/*
+	 * Flush out writes to the server in order to update c/mtime/version.
+	 * With a delegated mtime the client keeps the timestamps itself, so
+	 * the flush is only opportunistic: start it, but don't wait for it
+	 * or for write congestion.
+	 */
 	if ((request_mask & (STATX_CTIME | STATX_MTIME | STATX_CHANGE_COOKIE)) &&
 	    S_ISREG(inode->i_mode)) {
 		if (nfs_have_delegated_mtime(inode))
-			filemap_fdatawrite(inode->i_mapping);
+			nfs_flush_nowait(inode->i_mapping);
 		else
 			filemap_write_and_wait(inode->i_mapping);
 	}

-- 
2.56.1

