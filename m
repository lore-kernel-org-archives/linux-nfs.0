Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507326;
	b=NIvBD7digMX8JDNn7dD9qy1cwLr20t8nxJUaFslQkjptlumE8LbdXpEZTKwhr5oL1n+T
	 KnULSuR614qPpPFf47dwOWNev9XYnu61Bders/CPszxuSiDb885/JF7mqdgCGx1KqeeQJ
	 KaEMp6Y88o6cer5eIaW+jB5oCKgJ2Xva4E6U+5oczKG5FOCP3dlIY1+06x2VKafaAXWEz
	 tKkRjalbibwtUqIqiLbagb7JPbTBD8PK9tu6tK7uE6jdsP00cFcmVZBoNS1gCfXhtPfmb
	 +0CPoG4lZDhtg8y4tlLrpW0D1dFOh5F2bmQikD8feLItCW5StZ0xAioBnNkrmkVOWnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507326;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m+b5TS5l7NkTYKiw4nBnpqyRulU9LAdJJn7sre1e1Ag=;
	b=2l9q3EwGHKSZIhH0Zt2J8hQbMZY7owuxyXNC3/Ql3Q7gOMe1ENUq9fE2mxaBhlNPU1tu
	 RqqwZ5WXzzCsicCCfpYoOPrNbRN5GLgs3FU3lU5T3W61+4+KxI9MlSC7ssxSng/yvnjQ1
	 dx8xhUG6HblNCnHzMQqIiVkzT5o3Q81sOhh+Ub2LfbCLv9X2cGSx9zSER/e9Nof3FOXK6
	 rMFia0W9u2iecp2y6hM/Q7xkqw/eeURT2Y7kCNx3YpGRYjcJqqE8pUjCOLdyAduum4i23
	 zp9wZo18VU5CRn+8UPYmoHP7VXkqNWD+AIPQOdmnOk0I2sJidmqYMAaxvzSFw2UyvYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8F949606A31D
	for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 11:35:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F949606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id C0280C92FA; Thu, 17 Dec 2026 20:35:17 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: linux-nfs@vger.kernel.org
Cc: zakinko@snowrabbit.org,
	cel@kernel.org,
	jlayton@kernel.org,
	neil@brown.name,
	okorniev@redhat.com,
	Dai.Ngo@oracle.com,
	tom@talpey.com,
	brauner@kernel.org,
	agruenba@redhat.com,
	bfields@fieldses.org
Subject: [PATCH 0/3] nfsd: umask fixes for NFSv4 creates and mode_umask
Date: Thu, 17 Dec 2026 20:35:14 +0900
Message-ID: <20261217113517.24892-1-zakinko@snowrabbit.org>
X-Mailer: git-send-email 2.56.1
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

I ran into the first of these while testing ACLs over a re-exported
NFSv4.2 mount: a default ACL on the directory underneath stopped overriding the
umask, and files that should have been 0666 came out 0600. It goes
back to 5aa8fd9cea2e, after which nfsd strips the umask itself on
anything that is not IS_POSIXACL(). The VFS already strips it on the
create paths nfsd uses, so patch 1 leaves it to the VFS, and patch 2
drops the same check from NFSv3 CREATE, where the umask is always 0.

Patch 3 is a smaller RFC 8275 point I noticed in the same code: a
mu_umask with bits above the low nine, or mode_umask in SETATTR,
should get NFS4ERR_INVAL.

I measured on nfsd-testing 959f772d0364 in a VM, with and without the
series. The re-export case gives 0600/0700 without and 0666/0777 with.
To check patch 3 I taught pynfs the mode_umask attribute. pynfs 4.0
and 4.1 otherwise give the same results with and without the series
(LOCK24 fails in both).

I had a fourth patch rejecting mode_umask in GETATTR, READDIR and
(N)VERIFY, and see that 3aac88de90e2 does the same, so I have dropped
it.

Showta Ishizaki (3):
  nfsd: leave the umask to the VFS in NFSv4 creates
  nfsd: drop the umask check from NFSv3 CREATE
  nfsd: return NFS4ERR_INVAL for a bad mode_umask

 fs/nfsd/nfs3proc.c | 5 -----
 fs/nfsd/nfs4proc.c | 3 ---
 fs/nfsd/nfs4xdr.c  | 8 ++++++--
 fs/nfsd/vfs.c      | 3 ---
 4 files changed, 6 insertions(+), 13 deletions(-)


base-commit: 959f772d0364d4890e5b435e904774e0c7b743ed
-- 
2.54.0 (Apple Git-157)

