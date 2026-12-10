Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=166.125.252.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877205;
	b=aSA8ck+0F67JOMQASw5BiKR93QMa81mY9uKcXmY7sEW3c2xwRW5NWeI14lOLtbf4i8JB
	 A0BVPMhxzPFJPlFVN8hfpGv85CssNi0+Uwuz6HBc5luaJ/dk1KmrEx2RBWYGIA22UArqC
	 iqxl+qY6l0oaem4CkjHh6VirdTaWK2DF69tgUUybOgM6CFQcb6QaPXsoheEiQXYkizwtv
	 ByNKaM633QmJ/Kx//tC+Oot18T6y0FDYeOcy8fivlmOigg7C/i2tupRPhjlGV3r6uHakS
	 INhBOEVfXhpuVbtOgifO9FdLRNDyMrpSt68uX8qOiOrdG3SCZto6VsX3BXiA6Jp4QCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877205;
	h=DMARC-Filter:DKIM-Signature:X-AuditID:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Brightmail-Tracker:X-Brightmail-Tracker:
	 X-CFilter-Loop;
	bh=AxBEXPt71zTgD52J0Iik1wLlXeMZ1UcP1JZqJW4xITE=;
	b=slBUD5GCYo/Qz8xTUKEJnjAiDYIwOfzqdJUF9loYF3AURXDfSIhLUfDUKodukcLU3aZ/
	 TADSGAXJluSF4VLx2n2iaSQyl/73p1Xlj7BizxKpUB1/oVtMxz/gqOfgRctoFjRt4b9eB
	 jI50FUu4C/XR+JTMoVOwhIVBrPHnE5jmzqnf+rUzkxWOH3iBB17+nkR85Kbk2graK/7U3
	 c5ANBn0XtHpVdLkqkN8LtaQLLu2X2tAy99xtLsGWuaQbG0mCnpNXey3i4D3P36JL1ydbO
	 kbWaNXSIQp7qa6AhwnVISfUvqUviqUs6bFNeYcXZLlCx80QUmFz3l3xXNl5349AfrQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sk.com;
	spf=pass smtp.mailfrom=sk.com;
	dkim=pass header.d=sk.com header.i=@sk.com header.a=rsa-sha256 header.s=skhy1 header.b=dRCYIDb8;
	arc=none smtp.remote-ip=166.125.252.92
Received: from invmail4.hynix.com (exvmail4.skhynix.com [166.125.252.92])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CCEFC606A325
	for <linux-nfs@vger.kernel.org>; Thu, 10 Dec 2026 04:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCEFC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sk.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sk.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sk.com header.i=@sk.com header.a=rsa-sha256 header.s=skhy1 header.b=dRCYIDb8
DKIM-Signature: v=1; a=rsa-sha256; d=sk.com; s=skhy1; c=relaxed/relaxed;
	q=dns/txt; i=@sk.com; t=1796877199; x=1799469199;
	h=From:Sender:Reply-To:Subject:Date:Message-Id:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=AxBEXPt71zTgD52J0Iik1wLlXeMZ1UcP1JZqJW4xITE=;
	b=dRCYIDb8ApAiUJFwKGU7Bo7qdnkoP/sdaexOLAZCDIkV1N5caGCHVstALbBLMtSG
	fKJ6AFyE5THoro5DjNTANZFuzU8YKxk8oeG5rSCpooxYymrLxa6xr2Yzn1s8Lkol
	OMGUDi9lrqRuC3mhMe+AJ7L6zfF/PabM+88k4wx62Vfls1gjHCytqT93jQukxpdq
	ToNNh4k7tVTZ615upKeouOUVaEjL1LwR/NOnp6S1k0vh1aCrP4QhgHgC2XtZ3biX
	rktTmwP/Un07ruOoXFejkeZW8Dx2s3SXOsRNTcuJdXoNwG9tg5/5h3Pt2ph8Z41y
	bgO9KaHWjej2bnTLGdclsw==;
X-AuditID: a67dfc5b-3ebff70000009fae-67-6b1a2b8f85e7
From: Byungchul Park <byungchul@sk.com>
To: chuck.lever@oracle.com,
	jlayton@kernel.org,
	neil@brown.name,
	okorniev@redhat.com,
	Dai.Ngo@oracle.com,
	tom@talpey.com,
	trondmy@kernel.org,
	anna@kernel.org,
	linux-nfs@vger.kernel.org
Cc: max.byungchul.park@gmail.com,
	ysk@kzalloc.com,
	yeoreum.yun@arm.com,
	kernel_team@skhynix.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH] SUNRPC: relocate struct rcu_head to the first field of struct rpc_xprt
Date: Thu, 10 Dec 2026 13:33:18 +0900
Message-Id: <20261210043318.67781-1-byungchul@sk.com>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Brightmail-Tracker: H4sIAAAAAAAAA+NgFvrALMWRmVeSWpSXmKPExsXC9ZZnkW6/tlS2wfel/BatO/+zWPy/+5zJ
	Yv6izWwWP5etYre4vGsOm8WFA6dZLS5M7GW1eHa1jcli0rNP7Banfp1isvg09x+rxdwvhhZf
	Vq9ic+D1WDNvDaNH6wQgsXPWXXaPTas62TwW/n7B7PHx6S0Wj/f7rrJ5XH5yhdHj8ya5AM4o
	LpuU1JzMstQifbsEroyVS06wFLwRrDj0dRpTA+NMvi5GTg4JAROJ3387WWHsy29Xs4HYbALq
	Ejdu/GTuYuTiEBE4wSjRdbyRCcRhFmhllLjecoIFpEpYIFzi1NYVYDaLgKrEomkfwCbxCphK
	zFj4E2qqvMTqDQeYIeKCEidnPgGq5wAapC6xfp4QSJgZqKR562xmiPLbbBIznpdB2JISB1fc
	YJnAyDcLSfcshO5ZSLoXMDKvYhTKzCvLTczMMdHLqMzLrNBLzs/dxAiMh2W1f6J3MH66EHyI
	UYCDUYmH98aUX1lCrIllxZW5hxglOJiVRHjNeMWzhXhTEiurUovy44tKc1KLDzFKc7AoifMa
	fStPERJITyxJzU5NLUgtgskycXBKNTB2fNi0tOnYoz63BoWZmVkHF91iqtvPHPn2lvXabyXX
	38kVsJ0wsMjNlSy+Id71dO0Hxks3eGp1xDabG85Me5xb+0WB9UFnl9S0R6v6rUy8nvCntGsc
	3mFT+mbhQQPFVwu2rkjufFIgGHXyzgtOicn7efdVyade9TrOd+bC/d1tJ/sdptjZGL5QYinO
	SDTUYi4qTgQATc+YiYMCAAA=
X-Brightmail-Tracker: H4sIAAAAAAAAA+NgFrrBLMWRmVeSWpSXmKPExsXC5WfdrNuvLZVt0LmF0aJ1538Wi/93nzNZ
	zF+0mc3i57JV7BaH555ktbi8aw6bxYUDp1ktLkzsZbV4drWNyWLSs0/sFqd+nWKy+DT3H6vF
	3C+GFl9Wr2Jz4PNYM28No0frBCCxc9Zddo9NqzrZPBb+fsHs8fHpLRaP9/uusnksfvGByePy
	kyuMHp83yQVwRXHZpKTmZJalFunbJXBlrFxygqXgjWDFoa/TmBoYZ/J1MXJySAiYSFx+u5oN
	xGYTUJe4ceMncxcjF4eIwAlGia7jjUwgDrNAK6PE9ZYTLCBVwgLhEqe2rgCzWQRUJRZN+8AK
	YvMKmErMWPiTFWKqvMTqDQeYIeKCEidnPgGq5wAapC6xfp4QSJgZqKR562zmCYzcs5BUzUKo
	moWkagEj8ypGkcy8stzEzBxTveLsjMq8zAq95PzcTYzA8F5W+2fiDsYvl90PMQpwMCrx8Dr4
	iWYLsSaWFVfmHmKU4GBWEuE14xXPFuJNSaysSi3Kjy8qzUktPsQozcGiJM47p/RflpBAemJJ
	anZqakFqEUyWiYNTqoFxm/Sk+9rK/yuYbcscfE50bVu3MmwZR6hXYYZSM5NL7fQkjZ27O64l
	WUxkc0qNvpHkGul/fN3/CzM9yndy8ohN89wePTN+dePaP9Omzl1qdUn2t0dL29npDEZrd2dM
	5mrrVFM/eXSHPkvrPNe9ZpsZHy77bPp5+V0XpnUHF5nlboiYc3ilWYSvEktxRqKhFnNRcSIA
	zjMgH2sCAAA=
X-CFilter-Loop: Reflected

While compiling Linux kernel with dept on, the following error was
observed:

   ./include/linux/rcupdate.h:1084:17: note: in expansion of macro
   ‘BUILD_BUG_ON’
   1084 | BUILD_BUG_ON(offsetof(typeof(*(ptr)), rhf) >= 4096);	\
        | ^~~~~~~~~~~~
   ./include/linux/rcupdate.h:1047:29: note: in expansion of macro
   'kvfree_rcu_arg_2'
   1047 | #define kfree_rcu(ptr, rhf) kvfree_rcu_arg_2(ptr, rhf)
        |                             ^~~~~~~~~~~~~~~~
   net/sunrpc/xprt.c:1856:9: note: in expansion of macro 'kfree_rcu'
   1856 | kfree_rcu(xprt, rcu);
        | ^~~~~~~~~
    CC net/kcm/kcmproc.o
   make[4]: *** [scripts/Makefile.build:203: net/sunrpc/xprt.o] Error 1

Since kfree_rcu() assumes 'offset of struct rcu_head in a rcu-managed
struct < 4096', the offest of struct rcu_head in struct rpc_xprt should
not exceed 4096 but does, due to the debug information added by dept.

Relocate struct rcu_head to the first field of struct rpc_xprt from an
arbitrary location to avoid the issue and meet the assumption.

Reported-by: Yunseong Kim <ysk@kzalloc.com>
Signed-off-by: Byungchul Park <byungchul@sk.com>
Reviewed-by: Jeff Layton <jlayton@kernel.org>
---
 include/linux/sunrpc/xprt.h | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/include/linux/sunrpc/xprt.h b/include/linux/sunrpc/xprt.h
index f46d1fb8f71a..666e42a17a31 100644
--- a/include/linux/sunrpc/xprt.h
+++ b/include/linux/sunrpc/xprt.h
@@ -211,6 +211,14 @@ enum xprt_transports {
 
 struct rpc_sysfs_xprt;
 struct rpc_xprt {
+	/*
+	 * Place struct rcu_head within the first 4096 bytes of struct
+	 * rpc_xprt if sizeof(struct rpc_xprt) > 4096, so that
+	 * kfree_rcu() can simply work assuming that.  See the comment
+	 * in kfree_rcu().
+	 */
+	struct rcu_head		rcu;
+
 	struct kref		kref;		/* Reference count */
 	const struct rpc_xprt_ops *ops;		/* transport methods */
 	unsigned int		id;		/* transport id */
@@ -317,7 +325,6 @@ struct rpc_xprt {
 #if IS_ENABLED(CONFIG_SUNRPC_DEBUG)
 	struct dentry		*debugfs;		/* debugfs directory */
 #endif
-	struct rcu_head		rcu;
 	const struct xprt_class	*xprt_class;
 	struct rpc_sysfs_xprt	*xprt_sysfs;
 	bool			main; /*mark if this is the 1st transport */
-- 
2.17.1

