Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476102;
	b=ANx7t7xo8bECXCRn+RI7lsCmjHThvmAtrIx0O6GEu/UBWCSkF4HkBMUlW+lzTCouV1QW
	 faC22gUrJVi4d56yJgptjSG3kaV0ILLts9sID8/aVAJgqAdjWxG/8+IDkQ8UrBqThpMns
	 rS7v/7Iol9pxrMGxRC8897N+qI2Sa7O/hMI1iJ3Q82MDgxMza0KByf5/w43FFy07ABVHf
	 lqp1SrGxuAiEjFfzKaQbenWcCm7h1MzasHLnfKAIN37d+O9nQUjMpLHnl6kw7+m+LnJnQ
	 VQAHKfrQyFRyAk6GCwqJHRmfS7RfvePYzkE5vl8VeZnRENzSeL/HsoGwAnrFWI1QzwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476102;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Sas8BgsTix/eAaVa/9KLneWZ+zAo/Qfr0aKWibD5pJM=;
	b=IWL6j5TnxGUl4eoNoBlCcX4LHkbQIasxVqjq+1Z4WGWkuEqRQ85E8QfPFZPo5t5HZ9pR
	 A6ESqJM4BKoPF/e+f/uxkf2bU8T09IYaLPaVRy96zrf6akfm6/9oylL06av5PAgNo1SQr
	 ZS7hGQn6VnvJA/zYOJ/W9HvY+VVquU5VHJifyDZBfSl7jMLzUy9BCaWFc0fa7UEoZDtlh
	 uvrrRee22AA7zPXG1NXJEnSvFdGdWOdqRKy0BE6FVBh8B+vmsqzuylorbrE/9QwOl18oL
	 hojI9HX2YgnjSg2c3xzPcmkV++Mdjdjpu9CEuKeIfTK88qJeIp1WuuV7cgQO4IBPReA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=if5V++AZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96DA9606A31F
	for <linux-nfs@vger.kernel.org>; Mon, 28 Dec 2026 16:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=if5V++AZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97A401F000DC;
	Mon, 28 Dec 2026 16:41:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798476102;
	bh=Sas8BgsTix/eAaVa/9KLneWZ+zAo/Qfr0aKWibD5pJM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=if5V++AZOiNJWELgvhGNwz+3r83Wn51K9i0z5QKwEeq2dENFz27WLsW6FQqVsOn2n
	 poUzncaQXikm0JD7SEeNnNo4V0OfUDt740nvY1N+WRlv9IOHMSM0tqtqkGidzYzVJn
	 EUn1CDZHJDO6qmpQELYCUVAbYl7gcGH88OasFn8nH5Bb7ICbaTqbZnGEgc0cAUohCH
	 3e/ZsdwWCpOuHdynyHtvEp82jcSqUjKvHciCaOxRUOL3p3HfRTtZzBB0qR5Cbg/tQD
	 3RXApZzSmeE5pmFAI8VxFf91fSK6vHAfLZBcPMGufFBHymqV/MHThX8NsFyV7grQj1
	 ubi9vmBI1gQ6w==
From: Chuck Lever <cel@kernel.org>
Date: Mon, 28 Dec 2026 11:41:26 -0500
Subject: [PATCH 1/3] NFSD: Store spo_must_allow in the layout that
 test_bit() reads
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
Message-Id: <20261228-nfsd-spo-must-allow-gap-v1-1-8a703e677eb1@kernel.org>
References: <20261228-nfsd-spo-must-allow-gap-v1-0-8a703e677eb1@kernel.org>
In-Reply-To: <20261228-nfsd-spo-must-allow-gap-v1-0-8a703e677eb1@kernel.org>
To: Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Andrew Elble <aweits@rit.edu>
Cc: linux-nfs@vger.kernel.org, Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=1834; i=cel@kernel.org;
 h=from:subject:message-id; bh=TlaF+mk+PHQwzj7ACYjVZtbuGS6747PS9hVyVGclUjI=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrMpFDfiVHhj1QVP1AvDDVW2NGSCaEyaGmYNf4n
 62zTL7V22+JAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazKRQwAKCRAzarMzb2Z/
 ly0DD/0UuPDIB8oLblTI7IOnQFrnEqpFHY0AqGw2p618u2Qd5qcT3vdWsO3aBlLnIRWMxXBEEmT
 0YZiWCXOuACVdnQxnf8NC/47bi8jR1pvwqOt/QfqGFs7TcT/g80eFwyagRr5oedgo+VGFNyCvQp
 3y0Ic4giflKib1DGbCISvt3YihPuBvaLpeopUREM84ppHpCYmbVyMBaQVmaEJMkpVKFEYHjLyDw
 dG3TplaDmvIRe4rX9cyv/xYCwDHosAYPboDZWBl52rL4Bu0PY9SxON5DRZpP7vd9TFDpnnMa8Ui
 rIKMVAwTjWzN/qwIiAwyCcrgrRjGg6wDillbSiY+wogOpGEVl/8C98y1Oc3mMlN9TreZ/W2KrYI
 RJ9X1Ucmh706k6NctmmLRoeY5IbCb9anElYIt5+JW6dKpFh4GTRGM3v9EvrHjK289tY1YkBdtjD
 EeMXlFpaOUPrCPtmOheGAEnMF0n22onuvmV2KrpuWP6YPKD4Q0qj1eG/7a9JbbTS46QwHaagbf8
 fLPM2TLWCDHvioS/DKf69c3XxOHo6Nc8/dMhvi8esIF2ZfvTpgzZDTdSmRwRl+MXQmG5MQ1ElGP
 b4auJ1WB7iZiUrO8CP2WB/aUmSSRUWmRH69tjyOmOQKuV7R4a53zZ4vhW3jw9L9n6g6Zo0eQYNr
 2GLdvuD9W9cHYXQ==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

On a 64-bit big-endian host, nfsd4_spo_must_allow() tests the wrong
bits of a client's spo_must_allow map. nfsd4_exchange_id() stores the
map through the u32 view of struct nfs4_op_map, and
nfsd4_spo_must_allow() reads it with test_bit() through the unsigned
long view. On such a host the first u32 is the upper half of the first
unsigned long, so operations 0-31 and 32-63 trade places.

When an NFSv4.1 client uses SP4_MACH_CRED and the export's sec= list
excludes the machine credential's flavor, PUTFH returns
NFS4ERR_WRONGSEC ahead of a CLOSE, OPEN_DOWNGRADE, LOCKU, or
DELEGRETURN that carries the machine credential, and the state stays
on the server. NFSD also skips the sec= check for a LOCKT or a
GET_DIR_DELEGATION that carries the machine credential, because those
operations land on the bits stored for FREE_STATEID and LOCKU.

Store the map with bitmap_from_arr32().

Fixes: ed94164398c9 ("nfsd: implement machine credential support for some operations")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4state.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 7f91405f3f8f..f13850225da9 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -4569,8 +4569,8 @@ nfsd4_exchange_id(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		trace_nfsd_clid_replaced(&conf->cl_clientid);
 	}
 	new->cl_minorversion = cstate->minorversion;
-	new->cl_spo_must_allow.u.words[0] = exid->spo_must_allow[0];
-	new->cl_spo_must_allow.u.words[1] = exid->spo_must_allow[1];
+	bitmap_from_arr32(new->cl_spo_must_allow.u.longs,
+			  exid->spo_must_allow, 2 * BITS_PER_TYPE(u32));
 
 	/* Contrived initial CREATE_SESSION response */
 	new->cl_cs_slot.sl_status = nfserr_seq_misordered;

-- 
2.56.1

