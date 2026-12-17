Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507326;
	b=cT30K8y/ukZVVb27SRlQyrpso9R1sHIhDXN322fj7Xt9ofgMdjCF9EIV0JhBObLugOZO
	 00rgaKTI+AgXkRW/eR6OlXMtlYLExExoKh0Lc6/VWANL/s6XUkj1vb70c/IJfXwuYj0hJ
	 WxRwmGaCwvTkzDDNGX6A5RfRoc+2rKp6vdQiF4Srnt8xWsbZxE9Z1irJn2PnYxV6U0CEm
	 Le1+CtXQe4NeYMD79cIQ5BYxKSV310T5v5rH8TCX1xGYOrQUSbSO0jkr1NLlbmpaUF4o7
	 Fd8VLEascbk/N/OA1AZo0yYo7N6W+K4bZYKKQuJQKSbDgj4bEriasgvyNrRAmzyZLyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507326;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KDwYnLjgeQD7dtBv/Q5w0JnyXBESfku1HGtOrOKbMRw=;
	b=J8dOClBp3YUNdVw0crJ/lC3/wexgzIhJ0s746dd+cdXWnU6otV2RvrE2UbDaw+Q+l9hX
	 Mn4s/JDgqMtX4nN2ksZC5SMrUFSvl7J7GKZmSLcBVAaDI/7Z3NxoRvBDVf94mZRqdeEuf
	 4F3+3ntvjP8kkMBT2sObKYV2aIgeicwIEKGoFXkVabwKla/5LCqbbfrHQPXreLV9vGiD7
	 RNaC/MrAavxGsFZjXhowFTF7FOlMy3NFdzTHMwNxWt0Cf4nxQm4tsxgRkCw63o0NNyjAX
	 fBt77eEDiYKd/UMM4njZCIqn9L2NNcAFK1CwEJC4HVU7Mcj73Tea76iNIN27Hmip/Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8F998606A329
	for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 11:35:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F998606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id F04D8C8EEC; Thu, 17 Dec 2026 20:35:17 +0900 (JST)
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
Subject: [PATCH 3/3] nfsd: return NFS4ERR_INVAL for a bad mode_umask
Date: Thu, 17 Dec 2026 20:35:17 +0900
Message-ID: <20261217113517.24892-4-zakinko@snowrabbit.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217113517.24892-1-zakinko@snowrabbit.org>
References: <20261217113517.24892-1-zakinko@snowrabbit.org>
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

RFC 8275 section 5 requires NFS4ERR_INVAL when mu_umask has bits set
other than the low nine, and when mode_umask appears in an operation
other than CREATE or OPEN. nfsd masks the extra bits off and creates the
object, and answers SETATTR with NFS4ERR_BADXDR. A minor version without
mode_umask gets NFS4ERR_ATTRNOTSUPP instead, as for delegated times.

With pynfs taught mode_umask and run over NFSv4.2 against nfsd-testing
959f772d0364, OPEN and CREATE with mu_umask 01022 returned NFS4_OK and
SETATTR NFS4ERR_BADXDR; all three now return NFS4ERR_INVAL. The rest of
pynfs 4.0 and 4.1 gives the same results as without the change.

Fixes: 47057abde515 ("nfsd: add support for the umask attribute")
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/nfsd/nfs4xdr.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/nfsd/nfs4xdr.c b/fs/nfsd/nfs4xdr.c
index b825f1ad06815..8681d96f44374 100644
--- a/fs/nfsd/nfs4xdr.c
+++ b/fs/nfsd/nfs4xdr.c
@@ -654,13 +654,17 @@ nfsd4_decode_fattr4(struct nfsd4_compoundargs *argp, u32 *bmval, u32 bmlen,
 		u32 mode, mask;
 
 		if (!umask)
-			return nfserr_bad_xdr;
+			return nfsd_attrs_supported(argp->minorversion, bmval) ?
+					nfserr_inval : nfserr_attrnotsupp;
 		if (xdr_stream_decode_u32(argp->xdr, &mode) < 0)
 			return nfserr_bad_xdr;
 		iattr->ia_mode = mode & (S_IFMT | S_IALLUGO);
 		if (xdr_stream_decode_u32(argp->xdr, &mask) < 0)
 			return nfserr_bad_xdr;
-		*umask = mask & S_IRWXUGO;
+		if (mask & ~S_IRWXUGO)
+			return nfsd_attrs_supported(argp->minorversion, bmval) ?
+					nfserr_inval : nfserr_attrnotsupp;
+		*umask = mask;
 		iattr->ia_valid |= ATTR_MODE;
 	}
 	if (bmval[2] & FATTR4_WORD2_TIME_DELEG_ACCESS) {
-- 
2.54.0 (Apple Git-157)

