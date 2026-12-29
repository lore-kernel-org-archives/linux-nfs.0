Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561953;
	b=WFKhh5KTtdYHGhmWplj4aolLOKvXPMsCk0QKfMTRAwWiezdIdKsGg60EXKxL5lLB2hrw
	 TDkmgVUmWjGx4P+mQyT/4BIa7eIGZCupfr7H2hJd5EFBgpNy20xd9EPYmT6hI4CG4AWzv
	 jSIFJkLATlKTfvTpz6k45iibNj31IKqDPpqB9nOCdWV3mYfhnEcWFsMzI+IVcUVnOhVJl
	 bcMol4OeGWzS5nccnU4Svjffiuo+glGhFMI6GbYUe5FnHK7CyKnClU+nuSKjeAU1h4GwM
	 UWw+qS2gB9lYqH+vERYpNrvnrApbhUvPzH78NhQi91RnC4uI4qFdTnCQBz1soiGQhIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=S34jcvhBHtxbBWUxo2AEzKlqVmlNdSpbhQs+M0DSreU=;
	b=nJQjUStpsQ7gGkYZpQLqhue0z9kiFb7nuFJ3QU8w/TT0ZnOXUi1takyiG7LwlvKh7oBG
	 TbYCRXSAEeh1S6WJJ0kWoIOO0apRZqrapYetw4GALD5vglogv5EeUpCtlSqALeiq+T0KA
	 uCM6di7GU6WmOlG/YhFauwQwnZZXZnPuISW7qKcXRsE0yJuOslyOZGLst9FV5Mfa6RvwJ
	 b4SjopfTpdHTjRbuYBO7G+BYwI1QMnciUhU5Kx9FCKkHURQdeN41qx6u3EUNa8SoefcL9
	 PRXGHgltMAn1NrC8TTobLSxcnfziaE2h5unav91lDyXgfpEOjs63ytCXujoc079Pk6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uii3kSuE;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19148606A686
	for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 16:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19148606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uii3kSuE
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso2632568a91.3
        for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 08:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798561952; x=1799166752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S34jcvhBHtxbBWUxo2AEzKlqVmlNdSpbhQs+M0DSreU=;
        b=Uii3kSuE2cqDBXG1OP+/3e4xszqHE/wrL+h1uOqKOar52YZWg2qUg0GneZkBawE6tt
         k5EAgBzbzLzFThJ2/lFdruvCEFmnJCimjJVekNI1zd8mP0MwAt1Qa5JHOUtTiO4LMbnP
         31sSsG/E0KSTU8OS4kcgWdu+m/+CyriLW/MwndQVFE2oKJgphasTCa8/oxKAPUPhKJcv
         K46cfwnze7srX8U1kfkfAZZLVgDA5439yJ414Tdx5BK5+H06BjFAi0TljYlMGNhuuShj
         la0/TchfN9bGI7OCk2TG8aPyF1Dh5OOHPDs/9+6hs4NjwOp+ON4ou6yk6e4jj1SAa0nw
         BmbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561952; x=1799166752;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S34jcvhBHtxbBWUxo2AEzKlqVmlNdSpbhQs+M0DSreU=;
        b=HeuCyYV2uhqzFXeFz6inEw963FmcdnvpX+/04Bkf8ygR4P9FEqPJZZQltExhqV1tq3
         C6FAEZs5yo7m7elWYjKPfr+u89DwUq+YkP3i4ZjDwkWJRncoGpaZvCDulx99wr/pKls0
         sFB2Ej/E/Et3rfVWj28shh60qRjcwquj5EhW1sJCd+JClh1l6TL3UqPJc7X/uZTyuB6k
         PPozXVhYBbFZfrYPiZ8dZGKPRb+U9WIImwNUHEXqUr3jjitXWdEcUm2aEYMKAYi8XYt/
         Hmn0kAnFg+HSEvSIqmc1m/zbEnlb3HiK9/iCat2bKls3x6eb8vv+GMFhApgYJbK9VaRT
         Vp2w==
X-Gm-Message-State: AB4q+uH3CN0mC3p8BEBnw9ov/NCk9w66BZLk0iGlWpaI2jX3Eu74j0At
	rcIuxZBiwi5Vt9JbHIwSCD8/AKWuC2Z/zp/BIifI6CFdUCJuHmZAFJed6W12L6TY
X-Gm-Gg: AZFdTZcCss6ZWU9vMtftRmlRRA4MHFePpjgNlyX51nW48WBLORrLRpRxaLMvqTWe7MI
	LvJvptz8qBuelVdvhO42nlY7T+Ndc4/FaQ5obS8O2JnTAoe5Mo4DNysXKCroCFoedMk+i0ZKyZy
	YXrrfV13MbvyNSROScDTQ7J9+v5tB9G1HGSBvdA6irfWLtNgKH81WNOFl4ig/8aAdn0psg7RWll
	HiPpstmg+gcGg34xon4y29Q0JIJtvapRFuah636Zxb/ZK2Fn5O/+Yidx4FfnqXK1ktYM9qxX04V
	um1Wnmw6FwB6G+TuOC7jRX0d2AmjaYFFKCCuEIxFs0KWiw7+Rif3vgEoW4dzL6iM084nKgVdUcH
	K1b8a35JaS+78pGlhqjEOuqW/MpuzQ/RfPpTAsDivSrMzirYZZNGccjkuQrQ8UV9naBH01FqMic
	zEXiuobvPV5BE7nuVmItlQIgTGfkRvfrVpfnkyVJ6xGEE5QagPlZVio/x6T3Co21TEuJfV15G61
	DjnCMxfv9CHD6k4Zs+Djz/tECIuWfvLk+InMR1Ao/LpaK0QiUc0B/PBluk/2RNDX7Tw/5nybo87
	2quj0bhuxXIX5f+0dInkqQ+cdC7sQ6PcjHk9NbyDUNa/oOPcMClIfljutlxMqZVniojyNSUK09d
	Wm4iQMLdk+A0H6cq++mgI+JH3yB281e/Vya8eYQNwd8zCLr0sW0y+uD6dCgEM/wX4HL1+m+COSh
	k=
X-Received: by 2002:a17:90b:4407:b0:3b0:a511:fb75 with SMTP id 98e67ed59e1d1-3bbbb7d1fb9mr18086989a91.40.1798561952273;
        Tue, 29 Dec 2026 08:32:32 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm5184322a91.7.2026.12.29.08.32.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:32:31 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	selinux@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 00/14] Full Mode Labeled NFS with RPCSEC_GSSv3
Date: Wed, 30 Dec 2026 02:32:08 +1000
Message-ID: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
X-Mailer: git-send-email 2.56.0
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

With Labeled NFS (RFC 7862), a client can store and fetch the security
labels of files, but the server does not know the label of the process
making a request. Only the clients enforce the MAC policy.

This series adds the "Full Mode" of RFC 7204: the client asserts the
label of the calling process with RPCSEC_GSSv3 (RFC 7861), and nfsd acts
as that subject, so that the server's own policy is enforced as well.

 - 1-8 are the server side: label assertions, acting as the asserted
   subject, and multi-principal authentication, with which a label is
   only believed if a trusted host vouches for it.
 - 9-12 are the client side, with a new mount option, gss3label=.
 - 13-14 are documentation.

No labels are used by default: the server refuses labels unless
gss3_label_policy is set, and the client asserts none without the mount
option. The server only accepts labels with SELinux.

The client and the server can be merged separately. They are posted
together because neither can be tested in-tree without the other.

The client needs support for version 3 contexts in rpc.gssd and libtirpc,
posted separately.

Known limits:
 - NFSv3 works, but has no file labels.
 - pNFS and LOCALIO are not used on mounts with gss3label.
 - Not tested: NFSv4 migration, and refusing labels with Smack.

Tested between two VMs with SELinux on both, NFSv3 and NFSv4.2, on normal
kernels and earlier versions with KASAN, lockdep and kmemleak.

AI was used to prepare this series, test and review. Claude Opus 5.6.

A follow-up series will add RPCSEC_GSSv3 structured privileges and use
them for server-to-server copy.
