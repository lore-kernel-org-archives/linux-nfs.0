Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598007;
	b=sq81Kkv2B7o4zOf6P6zH4nxS30QVdIW3+PWSkgdcHiN6OlmXukrh4hn88xV8L7+vseJW
	 L+9x+RosZf9VR8mCuM2n0/JUjQ0zfQW5C/sNJwgmXill+tA/MYi+cGJfqUNfqtnKbtugg
	 UkLT7VN7wfcYCBoU5WRJjETfMtCH1b4jOencq0Bw9AAvtLY1aigb9hs3sDlHRLbyYlF6k
	 OTws05ee7PQ+PA0Dix5Dfmi2O9gqP0Ob88A+1K7dsVta0U0KLIN/AdoV46kHzy8vcqngD
	 JXVOtUR/ki8T2hM7iBZZYJTN6MVF17TzbgMXTqwiiiOFttj8Q4+66E+7RRZSaVgkGqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598007;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=OY0M749J4ELw1KleD3ae/jtXE6oFU/twQjGF3WqZtPk=;
	b=p8MxitGkOuNyQ/FTOIl6Jx44eM6jnRI3ACrTPrR1ARtJx5jc1mskjrypr3MTdJ+4yQSK
	 51PhRXD/R5Zcuv8KhbJjbINp+gdhtdVeeUFNrkO03aDmio+ybGxbEGD8abGxW1qgZxrEE
	 pOJGpO+D432vQfsnUSbX0aeRAhF/TDntLfmmXeI2gBKhzAux8GB3Y+csdfITaF84NstE8
	 skyrVaTv4dNwpAb3GuwjZJigkOTiig87l+eYYQOTVhksEOCEcspTWk+FKVtzMX9O8vwGF
	 e3TwG66PCgixexzNj3uKH2MEAnBFd5cliMO8EPE8EIxvl2fwrl+2I3qEwcY8me35xeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuPB1PUh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C92606A6AE;
	Fri, 18 Dec 2026 12:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuPB1PUh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41A701F000DE;
	Fri, 18 Dec 2026 12:46:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598007;
	bh=OY0M749J4ELw1KleD3ae/jtXE6oFU/twQjGF3WqZtPk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XuPB1PUhmCF0DLNV+hlHTv4ZDV5RwbTg1oLT71sfH1h0nL3T2Q0w+6huyGBOlQ4wn
	 DNN6vtAkk0pr5dr4XMOmMXnbGk0xFh7ZVzSwTnTSNeVNpm9Z2TIWk10Ir+1+x9EIh1
	 xugfDcsbAO4J8yYGjP8TgcReSSggPPnVgr/b6FVRX8QHFlvMjnfI5W452nOXIdiayK
	 fLOURhFiAiKsbovYsLho26jECnK+7SQKvWWbLDyVlsFrq6nCzL2CX58D01FdUZ7DTF
	 JrjWaYGZ/ATkJmZhVmHwCbjL7SOEOXs1oPebbSLYSu67n5ynS2uv6s6Jfd1x8aR7YC
	 kXwZ4CPY8m7+A==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:46:19 -0500
Subject: [PATCH v3 10/26] NFS: refresh the delegation's change attribute on
 reclaim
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
Message-Id: <20261218-nfs-write-congestion-v3-10-1da701b0b38a@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2229; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=1LdRUocmIhSn/P5y4zeHn1LuVLlW6qeLfEkYZgyW3vk=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJSsmvQYiEH4rJbnY6g1yad7Y0C90RddaCFiIL
 VAs30IYIymJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUrJgAKCRAADmhBGVaC
 FbHbEAC86IAhanNxAYdkIyc3n06E9n0AxgMfKnSCbymOIKKAF4Mx7CpyNvtGY7+m/lR/nVEeLzh
 ouU+sD0/8Wk0JgF2hVm1zdeyR/L7iH+dSl/shFuuSh2V71pg6a6ARDGkHihZIfph2sUDJGkjzlM
 NnKFAASXhXRSZXac5kZawTeMxxOJP3g6gB0Dv01duqLX1c8fuweJ5cfttHD9G4+2UujMCoHpD7b
 di2N3Q7n2TBBBF1RlGpxCatyY4YoIO8OEQjSSL9hafoEsE0Ds6WmFL6P8BKosXlu+25vj6rGvPa
 dVLvJdoy7GPH9gxdGw/87O6L4+73v4WX6Ux/Av1rm6MIcJxfnmVt62H2dVll1l69wONVWl/As0m
 ow+eYLENMA9qRQ4rlvSSkEbpMJ0fVBY0lGqvyfvNS/6MRBvbr9Njja/O3uIn7IiLfHH0H/3iuR0
 MxQEGTpMhw9dEjbIPyEwIgy2DYlKxpXc5HE1AMjpqzDULBInRjCHZJRD/FQWyx7QS1JWY2n37ro
 IGEz+4G1yqwBexErr5svOpjCqx41WUGG8Fuz4rp6by5vCgNGKL3Tm/Gb0mr3wqDPnhg45Jx+2KL
 BPrsAlwTRVO+zXPa2Ze4ygjLY6MxWZGN2zvDJ9UNjrmttORxYEneDkt0a10kAYIrvFplYZWbe+P
 VqYQNuvm+jh0cTw==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

nfs4_callback_getattr() answers CB_GETATTR with delegation->change_attr,
plus one if writeback is pending. The server compares that with the
change attribute it recorded when it granted the delegation, and treats
a mismatch as a modification by the holder.

nfs_inode_reclaim_delegation() updates the stateid, type and cred of an
existing delegation but keeps the change attribute from the original
grant. After a server restart, the server records the file's current
change attribute when it grants the reclaim. If the file was written
before the restart, that differs from the client's value, so every
CB_GETATTR reply looks like a modification even after writeback has
drained. knfsd then marks the file modified, or for a delegation with
delegated timestamps, recalls it on the first GETATTR from another
client.

The reclaim OPEN's attributes are applied before the delegation is
processed, so i_version already holds the server's change attribute.
Take it, as nfs_inode_set_delegation() does for a new grant and
nfs_update_inplace_delegation() does when it revives a revoked
delegation.

Fixes: beb2a5ec386e ("NFSv4: Ensure change attribute returned by GETATTR callback conforms to spec")
Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/delegation.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/nfs/delegation.c b/fs/nfs/delegation.c
index ad774316f716..3a3a6c45d157 100644
--- a/fs/nfs/delegation.c
+++ b/fs/nfs/delegation.c
@@ -279,6 +279,13 @@ void nfs_inode_reclaim_delegation(struct inode *inode, const struct cred *cred,
 	nfs4_stateid_copy(&delegation->stateid, stateid);
 	delegation->type = type;
 	delegation->pagemod_limit = pagemod_limit;
+	/*
+	 * The server compares the change attribute in a CB_GETATTR reply
+	 * with its own at the time it granted this reclaim, which the
+	 * reclaim OPEN's attributes have just put in i_version. The
+	 * value from the original grant would look like a modification.
+	 */
+	delegation->change_attr = inode_peek_iversion_raw(inode);
 	oldcred = delegation->cred;
 	delegation->cred = get_cred(cred);
 	switch (deleg_type) {

-- 
2.56.1

