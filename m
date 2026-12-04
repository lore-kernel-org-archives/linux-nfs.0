Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394449;
	b=xZ+PPw+1AkTmxOXZZA4FcdKUnjQUjHX/UAzL7Z70xdVALpTYKuKsXU1o648dc+XiV9OU
	 BzX5am4YJs7PRJTk/iBU/kn9RktiTkeyXlFdwN1ezziqE85C9Ltes7JsWYg0zpT5TO+6f
	 JAFHNElhqcneoqLnbV0H6f/j//BfF56KdnVCdNCn3GysCqtmvAOX0Eqe3agLYLCRDy4wY
	 pIaEazAcz6bt6CQRUlQKjvbdb4yTbXw4hn6Q9sNU7lbyI9Wx/14wjvNpYNfpUaQU/92DM
	 zl5cPGaz2FJM9LMWXoo0n6yJB5e4Tzrx1QyC35TSYuZDpHDVV0NrxOwvO69cl7IVm0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I8I41ztnBwXigFt0YhIVn1cck65c1ilr+FkHG5I7Gqw=;
	b=H27zHJs/+IkVrAXNks5fzLTR/rMqhgtGswETGjAbI6uSqUKg/Y/ouKce5aS6nPczb16y
	 5SmfFhGSI7CwAIN/pxaQdNOw+97fNGcBRZFvDAH4SeWtRQjs5P58Jo95fcNmHidyGaG2G
	 zOgSW0YFlbrAQJCLx2ZuMqqM5/E7q/rBUhfoNzO5ux4MtC+bEdjOyScN2dMQlX9YOSYBp
	 V3qasvVDEqm3Jx0SNYko2M8mGwO8TUrIL42PDFFLBQx5KYfq4kIcWxXZrX5IpAPtPvcdK
	 qVd/to1JQp/gj3vQFk+qUctuzVV78bJhvtAZxcLXzG6OGjZSXwk3wZ1dlIlf6xp0Ozg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=debian.org;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tb9viReu;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7CA606A333
	for <linux-nfs@vger.kernel.org>; Fri,  4 Dec 2026 14:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA7CA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tb9viReu
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso9010965e9.1
        for <linux-nfs@vger.kernel.org>; Fri, 04 Dec 2026 06:27:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394447; x=1796999247; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I8I41ztnBwXigFt0YhIVn1cck65c1ilr+FkHG5I7Gqw=;
        b=tb9viReu2tmSnuqGkOvBvjpUFtUQvHk2MKXbgcPJmUjSU2y9dktjqL4QpUikCWHwNo
         RX6ZQ5+eeQjCspTX2oyShbZwP7sYbY4tYLbiMoS9+v+rWEQEy5ZvAPrabvTjGfy8ACzb
         h2zu8nwzap+qjVzan3MnxHFT89i+P0RgoyxaMMpFTVSHpCHNVNBMlZ15o4XhT2AiM4PJ
         wK1GqEPoyqFeqCkzH/K4ZOUfdpsMgCfihnY1LU/0HC6JO/PC5STp/60G9BMWmfuQmUYU
         jmsXQyKbnS4enS5gw5vgm1YfwQ5y5Vy/0qOZ8oMUSpUrWy6OHSh3P64KDjvI1pXy7y0b
         qRGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394447; x=1796999247;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I8I41ztnBwXigFt0YhIVn1cck65c1ilr+FkHG5I7Gqw=;
        b=tqMVQXKVTz8HKoLiV5oBpi4TKJfcHAiaA6fcKh9gxlc2EPTzumynm/8JLgCdHQMGRc
         UDWQzzBJZE0xXWm5/BJ54GdxG70wrSSK9HpE1Ds99e82byEy+mE+qvv/y9GFCy8egxKP
         UxN7DktD73XJUHz/1PhHfxbWMO1WpINEhiAnyuxhUGUNJbqJfkv5QDIZWq8VAw0TH4gb
         xnOiKvW6nc7Rrk2Tf31t3l6BYbwgyl2TUN7/5/jLu/wDlBL0tw3lljNmnrSTlglBhdH9
         +dzulkPEeSX6RJ4BO3DAZs/4wNY5gcZwBC3UaKEXht09uV6cYTsl7OTFCn2NHa2LYzUQ
         fiFw==
X-Gm-Message-State: APuU4Z+3fIFF1KncU29ja2p+72+XOFFoiD6bQ0d4ljaM/gXqJ2YLxDaY
	KDXpfc+L/C1qsv8KlQtNf+T2MoNtI4WRNCaS3mulZuCFnVAM5z8UEv28
X-Gm-Gg: AZFdTZe9oy5aehIO0NjhWRViBnSzgOtySAyVmac4g1Ktj19P88/KDWVO4OTPkRQOBB0
	Qdf0EqK5HWmP53lmQdgiJLVB27G6gZJJ66ApqajEkQWcY8DG98CE9mFlVVE9nINfdMw+GzRkfJa
	05ZZPjfMYL7b/vYUCeBMIEt0yTy1psbu8Q6Nm034CnTmFOKqIDuAC5orUa2na3fyUNGfsFhpqZ2
	Wy1IM32IUpOU0SKjP+Vd3On6KdAhzV9dGTIZkwdOp2mLU77YBSGda0rLGJZ+N0oJUbN0VROhRjy
	E9VC/iJ53LplXwQ/H8GMp04hyvBZ51CMhkxbBOSIMHAXNixVAwG13nK2fgvDEZLLGFmzaB+ba+e
	8uKMnXoXeI/oCSDcpkKYBXt2KF375C+vx46PaHMYuoivvXF/RpX9d2hFv2ZBPPx/DlNE38IcN3N
	jKIsjynCgmhzNlb+Ko4+Yq8hTi5jDHi3ZHylN6w4RZ/bwopeAhPSKZzl1XEb5TOstGHMkGN6ruA
	pQRALfpmJHrwp5RHk8ZLV7qt4IpipaySLm52He9tVVCk0izFxqjW1BRyrL6SlCKZFIdfP9RqhA6
	v5jg7EQghRTm0m1f/OXD5AwEgZwgDqiUAqw76DLLIP6Mj9siOM3cQ0SU4fLmEpT5
X-Received: by 2002:a05:600c:3b9a:b0:4bb:f078:9a47 with SMTP id 5b1f17b1804b1-4bbf0789a4amr8809965e9.17.1796394446968;
        Fri, 04 Dec 2026 06:27:26 -0800 (PST)
Received: from eldamar.lan (c-82-192-247-196.customer.ggaweb.ch. [82.192.247.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm5989649f8f.37.2026.12.04.06.27.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:27:26 -0800 (PST)
Sender: Salvatore Bonaccorso <salvatore.bonaccorso@gmail.com>
Received: by eldamar.lan (Postfix, from userid 1000)
	id B6853DC04A2; Fri, 04 Dec 2026 15:27:25 +0100 (CET)
From: Salvatore Bonaccorso <carnil@debian.org>
To: Julien Leclerc <julien.leclerc@saatchi.fr>,
	Jeff Layton <jlayton@kernel.org>
Cc: linux-nfs@vger.kernel.org,
	1153524@bugs.debian.org,
	Chuck Lever <chuck.lever@oracle.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org,
	Benjamin Coddington <bcodding@redhat.com>,
	Christian Brauner <brauner@kernel.org>,
	Salvatore Bonaccorso <carnil@debian.org>
Subject: [PATCH 2/4] gfs2/ocfs2: set FOP_ASYNC_LOCK
Date: Fri,  4 Dec 2026 15:20:30 +0100
Message-ID: <20261204142703.1100372-3-carnil@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204142703.1100372-1-carnil@debian.org>
References: <20261204142703.1100372-1-carnil@debian.org>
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

From: Benjamin Coddington <bcodding@redhat.com>

commit 2253ab99f2e978d94693d6f63c83aa5b5d4c7839 upstream.

Both GFS2 and OCFS2 use DLM locking, which will allow async lock requests.
Signal this support by setting FOP_ASYNC_LOCK.

Signed-off-by: Benjamin Coddington <bcodding@redhat.com>
Link: https://lore.kernel.org/r/fc4163dbbf33c58e5a8b8ee8cb8c57e555f53ce5.1726083391.git.bcodding@redhat.com
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Christian Brauner <brauner@kernel.org>
Signed-off-by: Salvatore Bonaccorso <carnil@debian.org>
---
 fs/gfs2/file.c  | 2 ++
 fs/ocfs2/file.c | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/fs/gfs2/file.c b/fs/gfs2/file.c
index 0b5be4ad3a96..1b40ab240913 100644
--- a/fs/gfs2/file.c
+++ b/fs/gfs2/file.c
@@ -1597,6 +1597,7 @@ const struct file_operations gfs2_file_fops = {
 	.splice_write	= gfs2_file_splice_write,
 	.setlease	= simple_nosetlease,
 	.fallocate	= gfs2_fallocate,
+	.fop_flags	= FOP_ASYNC_LOCK,
 };
 
 const struct file_operations gfs2_dir_fops = {
@@ -1609,6 +1610,7 @@ const struct file_operations gfs2_dir_fops = {
 	.lock		= gfs2_lock,
 	.flock		= gfs2_flock,
 	.llseek		= default_llseek,
+	.fop_flags	= FOP_ASYNC_LOCK,
 };
 
 #endif /* CONFIG_GFS2_FS_LOCKING_DLM */
diff --git a/fs/ocfs2/file.c b/fs/ocfs2/file.c
index 451f0c5a5352..2bebb10a0754 100644
--- a/fs/ocfs2/file.c
+++ b/fs/ocfs2/file.c
@@ -2852,6 +2852,7 @@ const struct file_operations ocfs2_fops = {
 	.splice_write	= iter_file_splice_write,
 	.fallocate	= ocfs2_fallocate,
 	.remap_file_range = ocfs2_remap_file_range,
+	.fop_flags	= FOP_ASYNC_LOCK,
 };
 
 WRAP_DIR_ITER(ocfs2_readdir) // FIXME!
@@ -2868,6 +2869,7 @@ const struct file_operations ocfs2_dops = {
 #endif
 	.lock		= ocfs2_lock,
 	.flock		= ocfs2_flock,
+	.fop_flags	= FOP_ASYNC_LOCK,
 };
 
 /*
-- 
2.55.0

