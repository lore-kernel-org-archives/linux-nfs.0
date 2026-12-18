Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597996;
	b=sz7XcQcFEVXXAGursOfA0F+NIycmb0myVdcPEn8ahobrIRYEy8y8djoHsY2W7vJtDAXf
	 PuqF4gh5y6+4Dvl0MYTOemdLaSuVH9Q1Jhc+1Tjn1+Hdca3L3W7q5oW8RkQ/9RuCkbJ3c
	 UtyxV3e5wDOQrviSl/7g7AV1nUX0ZdFeaskNhqCRzjHiEqaCrmqWpBuC4UavOkoFMoB6P
	 xA8JVdvYVik3MgFrjrbHFD6wdGPXiRvHXrSkDCQiZDBwNs2m/qR2rUfPXUcVhtS662Umi
	 xd2fWv3GYsIlMtG8ru4OTesAh4De9djvLEpYpaM1QfIILp1XI4Yql0SCQVljL0c+0Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597996;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=CxJsOptNwf+2X7uQRl6HFj7zIRubl+1rPgYxDHIlF/E=;
	b=rL+6ZPfYgdVDR/ejkotrcs19Gfg2f/Ip2dx1cXyk30q1UCTwTdxe42fiUG9A4A28Hmn6
	 vpEAEPKzrxaLdvuTsqtxa7U8ZFsDNPQVwhedCAdO3z+6iQLOwXZ3e5XB3Fyl47mhI4ceE
	 9a4xNW9lEmw+u/tAoUzWjNEtKE28BRp62F5yfgP8UVTATfAX6+V36d4Mjs1jlSrvKKwMh
	 +uRqAqKFHZNIYBuseqzsXxIvOvgqf6fAeQWOBPs5aLviEY10j8WSqC/JmgXHF+KATcVs1
	 2m9p7V9zswWoucFHDaYTd+5pwanJqTshlv8m6rtMDpzT2Vxlbdqm9JtCkLnvgzXjLtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nx4CGSJQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B46F6606A6AF;
	Fri, 18 Dec 2026 12:46:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nx4CGSJQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0A9B1F000DB;
	Fri, 18 Dec 2026 12:46:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797597996;
	bh=CxJsOptNwf+2X7uQRl6HFj7zIRubl+1rPgYxDHIlF/E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nx4CGSJQfHACDNPj35EPneTArOdOkh4nOhT7PgLWJrmzw3jwPW25AAB19CAyXdpt1
	 18VSnbN2prQ40JpCnfYFzmrqNXLDH0LRwdfCQKJ9YuRvNGARv2n9JX7fjqjcRmOG4g
	 LdbcdT2kQz//vwK8HCBK6RoV6m6msG94qvFoe5CQlM4r0cuUMxD0NBiO427X3AjzL3
	 k4rKGT0pUOvz6gFbuIP0H+93F+YD66XpzInYNVVDYhcTsYtuHBg9mjwPFtbRqwRVz6
	 6Y3xAJ0GKaQY6RqWCk3alFjk81W3rcxNc2wfaXd4D7Dam2BHLVLzlgbuSrHFXCDj7S
	 ACZlHeaoY29ug==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:46:10 -0500
Subject: [PATCH v3 01/26] NFS: count write congestion in pages, not folios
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
Message-Id: <20261218-nfs-write-congestion-v3-1-1da701b0b38a@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1596; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=WIjmqQRZuijZP/pjAIj0OQOYDVP9vW2sg+IYtIkHxdM=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJSskFnu3W7fGt9HhktpTRtLBqrNGICNt6Hb/o
 v3mIWYdGFqJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUrJAAKCRAADmhBGVaC
 FRVhD/44a6bVxczAu8CjPNMCk4+28NkEar4mZ49N/2InN0a8GUdcfiVNga53mj0/Lb5V9N6ONTM
 6VN9qhMco8zbP5oBGJUuU3fd/uCdaM+TuJSuhRPxmSgmPKjE/p3uTkXacdkJCCq/M40lZpFfLKj
 GyWe+u6wYVziNCt4qs2uV0Z7BTVnG2A7E7bab4KWlSnvz93WKvPF4lQbuFUOp8VjbOqNrvQZ8QO
 5jIPAbNIopbuGxIvACvLtEYAbrBPz8sTvkrq4ntk8WWvZvMYlcbSSWXXK+CY1+ITRoz1X4T7fHW
 dlsjP7qSBInf5GorgA8068C9FbwWS2fMSjKAm9dRIyalBxzvoDv7Mg6Y9UkpJEaW3mogAWf83k0
 Jama/Rygp9r0/+6/QF3jkeJuboyy6jwdng60n2/w/yEmNlAIaQQnQeO3HbuD4slXEkyYYhttd+r
 RUlPWj5hnLZHU7dPJIJmWYYjme9rzQx7QB0mikW6D6vaXMMLKiwCrYEIh6HY8kWdCzn9VGJsbxW
 6QQTLih/FK7ylRgGOZvhiT0epA3G3pR5cl/h7CsJQtTBJnB4R5pOw19AUqppYNjPDIM0iYclDqu
 Xzy+DITXh2SVw5hJiOx4vBr0SmQmiYZLOlAshaCy6SlqxDPuy/Tp8eZf9w3kbcbfDhA/hx6Xmuk
 xHbuwZtR7v2/s9A==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

From: Tim Menninger <tmenninger@everpuredata.com>

nfs_folio_set_writeback() and nfs_folio_end_writeback() account
writeback in folios, but the congestion thresholds are expressed in base
pages. Since the introduction of large folio support, this undercounts
the number of pages under writeback, delaying congestion control.

Account folio_nr_pages() instead of counting each folio as a single
page.

Fixes: 49b29a573da8 ("nfs: add support for large folios")
Signed-off-by: Tim Menninger <tmenninger@everpuredata.com>
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/write.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/write.c b/fs/nfs/write.c
index af8735d0d67f..715ff14ca6db 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -288,16 +288,18 @@ static void nfs_folio_set_writeback(struct folio *folio)
 	struct nfs_server *nfss = NFS_SERVER(folio->mapping->host);
 
 	folio_start_writeback(folio);
-	if (atomic_long_inc_return(&nfss->writeback) > NFS_CONGESTION_ON_THRESH)
+	if (atomic_long_add_return(folio_nr_pages(folio), &nfss->writeback) >
+	    NFS_CONGESTION_ON_THRESH)
 		nfss->write_congested = 1;
 }
 
 static void nfs_folio_end_writeback(struct folio *folio)
 {
 	struct nfs_server *nfss = NFS_SERVER(folio->mapping->host);
+	long nr_pages = folio_nr_pages(folio);
 
 	folio_end_writeback_no_dropbehind(folio);
-	if (atomic_long_dec_return(&nfss->writeback) <
+	if (atomic_long_sub_return(nr_pages, &nfss->writeback) <
 	    NFS_CONGESTION_OFF_THRESH) {
 		nfss->write_congested = 0;
 		wake_up_all(&nfss->write_congestion_wait);

-- 
2.56.1

