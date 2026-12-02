Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796239552;
	b=sDln5mKp+adYP2GJ6p/jCfW7kT54yzGcs0r0cO49X+2mfCgB7IqceqFiIn/F81/4Etjv
	 pM5W6fXpgKAeYBb+fl6hWKlmAIEsR9IRlo1UDUD5SdvLKVVrjdZIew0onI13Y/eybxFaU
	 ZKT+w8EVW0/JbBlhteq71Vi78KhJNSW2yH6Fax3uRLcljc3gSINJcIxNlFbWyum//xb5u
	 /gtMTryBVmt2pjaSw5syevy64B3DBpT3T6nM1eGS6mWt9m16S85WFpMZ6Gm6RXpG47+MU
	 efc+u058/NfzzmqQHg2ote1UqEtV4y8UZKwdAlQ1JWUW+Dbvh2IScnjlULMw0QltpeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239552;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ce9HjS3vqjq/aVUTuFl0CGzD27t4U5nUUPXjsbSrJk8=;
	b=cXe2o2je2/bFc7s7qSkSn5BXBonflOWLb37AgOsPtPDzBgrZnfcuK1mdTEwKRR2Nk7+a
	 QReEPEZcf1fIJj0uNmo6ADD7nBgiMtW7NliAxUyTxAPdvqnJU+L0uY4N2Vik2FFqUmq0x
	 l6tyvNxvgHIVF2U5NgxbKgpm6HJRkMuk1DSzAZHRjCMc9fHIw/ZSED3QBpMvHHbtSO9ve
	 XyiKt6vTKEj50ULexy49RK+ZJKmp1GYAiAOjYfXUVcnKcavFMZ9+vK6cPQR9X+2/cCUDo
	 yQF6UXsYbdAF+eS2FPMdLyHb8zpX6xQ7CMXpVCeB4MATg/5jmqc1AsoRDM0i0zcQYIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgDIwsB+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA697606A333
	for <linux-nfs@vger.kernel.org>; Wed,  2 Dec 2026 19:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgDIwsB+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4142E1F00893;
	Wed,  2 Dec 2026 19:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796239552;
	bh=ce9HjS3vqjq/aVUTuFl0CGzD27t4U5nUUPXjsbSrJk8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hgDIwsB+Fuoncz+tDwUDvxlfo36MfIjYDGJWTZqe1H+wqafNVvkN6bmj+bwstervd
	 MHau6G32cja2ekoSmhtjzkVTlzCXgNhRKKyG2SDdimaFWtDBzAEMEM3fpwau09idAx
	 GbXeKNDsxTHY3YYgiMWyRRj+NDrW0FHBKLra9CvmJm9yACzxcyS1+HYsc15IbIspOF
	 cRoDAaMVz7MKXSsnBdpD9esES3YIi+ZEeAsd3xO86OOs0rD2HFSBCDOwDxiSXP0QPa
	 OCh0vwqhFe7L3F2Vy+dLG24oItvwNsAMc5XGtQwaafC1RawPsM5L225I37Uv80x5nc
	 eTeSCAXo2E3JA==
From: Jeff Layton <jlayton@kernel.org>
Date: Wed, 02 Dec 2026 14:25:38 -0500
Subject: [PATCH 1/5] nfsd: skip the owner check when CB_GETATTR applies
 delegated times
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
Message-Id: <20261202-delegts-fixes-v1-1-e3b237925b24@kernel.org>
References: <20261202-delegts-fixes-v1-0-e3b237925b24@kernel.org>
In-Reply-To: <20261202-delegts-fixes-v1-0-e3b237925b24@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1220; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=YVJb1HBiCJRznfrypsbqn11XYCS80QqEZIOGuKa7UBE=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrEHC+YgDj1iqGD7b1dEUAQHIYn+dCanjv1F6jw
 lwQXUxP34CJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxBwvgAKCRAADmhBGVaC
 FenxD/95Qg4EJ8EXOQ99OCEZCTQlSKm4TOMoF1oqUK5KnXsvKM/LDNdSyAQj2w6VNqijRw8Fd8D
 hKh7Z+Iz9+Mm8Frc9NPJlV0qI3Z/QnqWDtaqBryjEaR1m5O0NXPvZAmjUnX61gPQJO5sFpK6NYm
 Nxl/UPsO+Af0u+EdApgpNdyNwBkjg/UyomtaD0wN7tbFjKgbr/yTsnSzrUhKuzJGsRetY+FBwN0
 A0gzrRs22BqmdgWXxNb+or/HA/vYTj5oyoYlUyVqGBq/dL0IJaPteYGHiY6BYOedJC4Z5mooP1o
 iuQj6CUj70rx+9c9YIXYVCvxpPjuO5JT+3DZ3Vi9OGyM7DMvEpnpRqa940Wh5azSw/Dt5akMimL
 nh6Vee3CS0er3yH/eb6qrv9R5HN14mcjFguXTSn8YQs2X/IRDCU2R01+7kjAqNnFnY4KORN2OqQ
 jLPWC3vsPueaMfnIVWRSznza5qgJWd7Bv31pYZhwyXxiXmZAX/Q0N43CquzpK1QQ4anijgh7pNd
 NAk+bEgU32Ea2FXyQ6CjiolOFw8y0yKN19OOPMGuxCNNUiLglEeAUQw8kDcFHi9Kmwr7BHBdEDL
 tt9GXrkERErWIIGYkhqwSWKqpxbHlL18KeJqRa/49zWgPFT0lZYk7G3PdPQiu2g5a93ZJSgIgy2
 ZVhVmirMYdgwrcw==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

cb_getattr_update_times() runs under the credentials of the client
whose GETATTR triggered the CB_GETATTR. Setting explicit times
(ATTR_[AM]TIME_SET) requires that caller to own the file, so a GETATTR
from a non-owner fails with NFS4ERR_PERM when the holder reports newer
times.

The times come from the delegation holder, so set ATTR_FORCE, as
nfsd4_deleg_set_times() does.

Fixes: 6ae30d6eb26b ("nfsd: add support for delegated timestamps")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfsd/nfs4state.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 6ddb35f5ae5a..40a598bc5b51 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -10704,6 +10704,12 @@ static int cb_getattr_update_times(struct dentry *dentry, struct nfs4_delegation
 			if (nfsd4_vet_deleg_time(&attrs.ia_ctime, &dp->dl_ctime, &now))
 				attrs.ia_valid |= ATTR_CTIME_SET;
 		}
+		/*
+		 * The times are the holder's. The GETATTR caller whose
+		 * credentials this runs under need not own the file.
+		 */
+		if (attrs.ia_valid)
+			attrs.ia_valid |= ATTR_FORCE;
 	} else {
 		attrs.ia_valid |= ATTR_MTIME | ATTR_CTIME;
 	}

-- 
2.56.1

