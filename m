Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797984687;
	b=puaMwPBYoYoXOMCi9RkAlItGnp7YV61Lt2A5ylQ6HAXaCy+y71MlfeGm08v+NJihLGFC
	 NCoqCICzbcZDn2egFvorgcu/3aAcwZE/RJcn/0K9AsbmZM9jWJUtDgg2ATpSGL7I8cI03
	 SQUAitrD3gJXDVcC3bwyIIB7WhLwJMkh/1kDZIvgaZEBykv9sere9NNzt69KT0D8xTC8u
	 nH4Id7xeM94M2bizsukXu6jfPRSosRN4iJ9CEIiYfWb2ntjCKx0+X5T5Tb/oj6qEqXorQ
	 Krjri+b807ONWp2FZnc5r/3cSyr1FlCxCzDMnRA/hC2iSrjVTHQ4pfPsCp52CnZd1sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Jap3W4oM0bVUlzttUwNbBfO1HDaBkSAyubC59hAbwJ0=;
	b=gED2xSSysTYy5+5WS/BAooVwmXVEr4tr42TTvI0RKA6O09Uv9QdKA7bcUP/LAM7kyvqr
	 BUzDguzd86OOPJFfRlZYfFj2k8qP5u5gHj8U2eJ9DUcuDhH3J/KHkMP15sm+uEpF+MWJo
	 ZJ5kHNAMP3T6UHkkZwDnXJJlU8eP8YXwUO4NwUpRAQfSDhGrTiDqWzuQXz7Msk6OdyzhZ
	 QzGMK7Y6fNXFQZhCzJLIL0nGTNvrUVlu3vzXo0D5le4vHZbmO3e7mnPiutsnFFyygSzjw
	 XsFJRi5XHdUE29zPWmWqrKpUPFN4wpC2fZiuJBVFWx/q+73cyMM/isAUstMBCv8xsyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FSFvz6f9;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB521606A31A
	for <linux-nfs@vger.kernel.org>; Wed, 23 Dec 2026 00:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB521606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FSFvz6f9
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38abd922fc3so2105256eec.0
        for <linux-nfs@vger.kernel.org>; Tue, 22 Dec 2026 16:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797984686; x=1798589486; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jap3W4oM0bVUlzttUwNbBfO1HDaBkSAyubC59hAbwJ0=;
        b=FSFvz6f9wcQ7Cjo6BIghT/KyDQ6rBDwhTxr4SKsK9wB5BNfFPVQJLj+VykamYy6Mtl
         /exAuuWZUnJJ+FGzG6vz1WDBtl7zJ+XJmzjpXU1ObS1SGetfRWw/4vtuiG/PfcoB57ig
         LOCey+UhCjRmIBIyIesXNOYx3dYYHeECKOt+dzwmdhovR8gOGutIZUrfcuCvOB3bvyob
         UAXd+Gxdao7dUrI7hkSTYCRo6DZHsbHErVdESLqwWrt0pVLokZxUR59EHEwXtV2Hqab/
         Huo1mz5Th0f8jLSnr4H8oSkT1O5ldLwHsbAlqHM6pT9KkeUYMM9YR0dJMFK3jsfaiBk8
         BsYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797984686; x=1798589486;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jap3W4oM0bVUlzttUwNbBfO1HDaBkSAyubC59hAbwJ0=;
        b=JnuLJqb7ZSkx2GM+WubDWpB7OoPI7c7G3h32H5EiJPMu3Oesgto+0b5qg8i+3oLT4C
         FsqbbdBnDpDSJVV2iXU03B10GJhZT1/o4P+cSVNRC4DfgvmkW1I41jzZcTmM5/Jf2XCk
         K7LIBvdiGpV7GOr/cEqVXJ1atUrpGboFHYJ+fEd+j0oUNTCFtFgFM9cJZ3IdsC3l1sV1
         cNGvtwzhXOemVkV2nT2Hsc6B6xb5leftgBCKGGKpp9xC66MuI3no0eSzer/4/yoBgeId
         ekgVNBM7+WHiYAk/gl19mcv3lt73x8VdreQa1/rQMMfhlEbETfO0U2RyLfsfCVvFlNqN
         2heQ==
X-Gm-Message-State: AB4q+uEsYnkvJeH+2ODH+C+QkK/h1DsApNhoDbNPzNRAkmWG69aoeCc+
	nQ4Xxd9wPObDYYHS24W+7MOG4grityRJNXURPNvA40ffe0YMSzDXsZSf
X-Gm-Gg: AZFdTZe99VVYdyrM0aW43dZMkUm0yK26w43dkNu3ECYwBmY6uo0BcMQWvi5wEwdQIAC
	6+PGslUMAMSF8hDJ1psv2rsiSZdz5RWB7U4ur0WGBd3LqR5sTRi28SWc/ADjnc4BtYfczKeAKX9
	1PvDCxJVdXFhVXar8ysOhQYqlrgisY68gEl8PbmKwnpSXLiQGp3l7RjrYcqlDUFLteSO02s6uyQ
	LXqRgzH6BBMolbaZsvDxMjSU6JuEUNLqgzEmWXT3IYooHvunn+4j37+wmxwEe+tUFSQQC5bdmHx
	5IopSvA+ZglkrokaT+vcp3pbzT4jWgfC0HZUsemtE+dugVVb0HcISfuAjsf+84AcxwLk8lUWlr6
	Qzb8F99JNqX468xm4803YGxt9Zl2TBw/NNqWIzvbRUfmboKc22N/4DEJywVk0XGDIPHFr4SobKN
	Eg7s5NJ5xP4AtTTh6EIt22k9U4s3EAyWXYm4/Kpl6eeiob7rEK0hlJvPwjPJVFFMMVRnbPyKxMC
	qvItmLFF8VLFRdGfo82nvFva2LCwbFeaDUmyUePwN2tz9XiCeEOhI9P2s+FmOfUgT0Mam4MSkx1
	SzIQlJEmkGArD5Vk84NXL7VMwA7zFXBYne4/5cH6arGATYLtxFEEHdYIx2GhckKTQlo+OTJf2Bc
	=
X-Received: by 2002:a05:7300:dc11:b0:38a:3cd6:10f7 with SMTP id 5a478bee46e88-38b181e6befmr4513233eec.4.1797984685869;
        Tue, 22 Dec 2026 16:11:25 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.220.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm36780105eec.17.2026.12.22.16.11.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:11:25 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH] NFSv4: don't decrement nr_active_delegations for a duplicate delegation
Date: Wed, 23 Dec 2026 08:11:21 +0800
Message-ID: <20261223001121.1210786-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

A server can hand out a second delegation for a file that already has
one, for example when a client returns a delegation and the reply to a
concurrent OPEN of the same file (carrying a fresh delegation) arrives
before the DELEGRETURN reply is processed.  When the new delegation is
not an upgrade to a write delegation, nfs_inode_set_delegation() keeps
the existing delegation and returns the duplicate to the server.

Currently that branch assigns the duplicate to freeme, sending it
through nfs_mark_delegation_revoked() on the exit path, which decrements
server->nr_active_delegations.  That decrement dates back to
commit d2269ea14ebd ("NFSv4: Add accounting for the number of active
delegations held"), where the counter was still global.  Because the
duplicate was never added to server->delegations or counted, every such
race permanently decrements nr_active_delegations below the actual
number of held delegations, skewing the delegation LRU watermark and
nfs_delegations_present().

Set orphaned = true instead so the duplicate is returned and freed
through the existing unattached-delegation path without touching
nr_active_delegations, matching the sibling branches directly below it.
This also stops a needless nfs_clear_verifier_delegated() on an inode
whose original delegation is still held.

Verified on v7.4-rc5+ (d14d00a5fea1) against knfsd over NFSv4.1.  On
one connection knfsd sends the DELEGRETURN reply before the OPEN reply,
so a test proxy held the DELEGRETURN reply until the OPEN reply had
reached the client.  A diagnostic check comparing
server->nr_active_delegations against the non-revoked entries on
server->delegations fired before this patch and stayed quiet across
repeated runs with the patch applied.

Fixes: d2269ea14ebd ("NFSv4: Add accounting for the number of active delegations held")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/nfs/delegation.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/delegation.c b/fs/nfs/delegation.c
index ad774316f..1f79bcd08 100644
--- a/fs/nfs/delegation.c
+++ b/fs/nfs/delegation.c
@@ -498,8 +498,12 @@ int nfs_inode_set_delegation(struct inode *inode, const struct cred *cred,
 				__func__, clp->cl_hostname);
 		if (delegation->type == old_delegation->type ||
 		    !(delegation->type & FMODE_WRITE)) {
-			freeme = delegation;
-			delegation = NULL;
+			/*
+			 * The new delegation was never added to the list or
+			 * counted, so return and free it via the orphaned
+			 * path instead of nfs_mark_delegation_revoked().
+			 */
+			orphaned = true;
 			goto out;
 		}
 		if (test_and_set_bit(NFS_DELEGATION_RETURNING,

base-commit: 01501348095533e86c662735e2b45e32950f77a6
-- 
2.49.0

