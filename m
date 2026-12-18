Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615873;
	b=hNp+NPYX1uo/QJc0Vviezd25/3vNX2JejvNguTisgDcETGwSpbZ8XwCthexn2HkAd3HB
	 9tlwsmjr8Boyaf+eu5AlOwyHJ8PYAFyyZZcnerFJa1px/EyR+8GJCxxZYtABqVRr8xatJ
	 kyx0n4goCN8yKlhyg9p4l4XvF6nWzXhivouG2dGgbQ+/s4Fi4GSl/dz3VFq8wEkeas02Y
	 Dq1H2LJzML5eXhY6SxyfPYUYl7wuIMXkDUDMhExfGHvOtj3IA3gdsvvI1I6+Ek7uPDzEO
	 RjLua/AJgD9azXTe/LX8UKqFK5OJ+E00gcpC6CWTSmpQfgyivaVIhgulHSPDTTIuJjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LvZVNghxJrIOzvCoQuSbtPfU/KX/8QcKHs5p6b8h03o=;
	b=earJluonioeyCJAQrcch3m5t3QROkwiAVi7/l2Y8s3jYTLeC8V/wZ4tok1WGd+H2xsFp
	 OhXCfjgDu9+yPaY+FZ+RDheoXNKeKIhPHMdoxqHX0SsNo7JvGrF45YhQZB7xtZAI/OqMz
	 NQISJN7k5YpuNOBONbUaWnsTFFkrYjK6rd552rJLnv721rjxiB7V0/p/isWIcKF9UZliO
	 qVmdNJiLQnr+Kg88cBZT+7cqo6RCsAuQ4gHEcrub4TmYkOhGV6qkWKABn+cI2X0ewCjBa
	 Gfr48Hix7zJ+usFr72+A3I1Wc544QHyvskJ+BHHBaf/sXIiJAjWHmXFgQs+7Zltb3eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=MG42jgLY;
	arc=none smtp.remote-ip=209.85.222.98
Received: from mail-ua1-f98.google.com (mail-ua1-f98.google.com [209.85.222.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A4E606A332
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 17:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88A4E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=MG42jgLY
Received: by mail-ua1-f98.google.com with SMTP id a1e0cc1a2514c-9851592ada1so514501241.0
        for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 09:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797615872; x=1798220672; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LvZVNghxJrIOzvCoQuSbtPfU/KX/8QcKHs5p6b8h03o=;
        b=MG42jgLYxffQWhsOnFsWnYrglCk+NZBPXpno7gxthvFV8X7RFay/TEETmpqLER5vf2
         dk3aEFz4vf1RCAGtKP1W9snLXQaS3NcFfiFgekdO6osH3qw+4pkS1h3LodB2hkqGF97s
         xG9rs9krAUrzpm4o7/spaEnBZ9Lby0Ei4fttGpB1aXv2KJWPsND1GqLD2YCDIp3Pv102
         6oWiu4kXm7cyPcdvzBTlzV/hopHvbWIqLlP3nUcLq9TC1qHd0IUbXRCu4H61NRhbUSYi
         B9OLgavMw7mwZfAhCGw7vb/qquu/r/zd6nehtOnKt4nWZ9wgx+G5wxyzJUVp3q241oKY
         lRoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615872; x=1798220672;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LvZVNghxJrIOzvCoQuSbtPfU/KX/8QcKHs5p6b8h03o=;
        b=zmEASoaZBQJ4qy00MPQJE3b9pSBWr7EzU6H9flDXAsxhgHCNS5PUxVGYuJJq1zETuN
         uupqHzCEdaf4cT4XhfaaQ+GzDFoHoWQaMNPwrvM+0NxD7UiWmdIuShSs5TRjXWFQ7lOT
         fzCRrYxSIMC7VSqvSkl1ALxv42WgnW/2joliOsR3rPYSNTzjtwnC5K3bltCE17KVhwsR
         jhw28C3Yf2ZFQ5BYxUdJ2uVA33epeEZutLgPMera3an2WiHdmupQ2xpgBgVd/8e6vW10
         u0XAtfCpqiC/dZ6Zr/nNqMnOHb8CDwx7jeTgfHn5Qo3qMrYD689eXc5Zz8KgCYX6p5rI
         thYA==
X-Forwarded-Encrypted: i=1; AL+hErGL6XMtSYuW6tCcC8WwFSa2AzOZAQjRkoemOxTE/YtNMhHhGKBqdu/+gMMKaEmxeO1G8iqMFEAGS7M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdd63QTxhUeUR1QUbkV4Fmvmy112Mlf+3/tAI+lfCEPbp3bhXg
	NzCGpn2M18+DUXbb8+NhEW/fzfsja3++t5McczG090tXZy9ZTubMSLIrS+C5YNGVOwBOz1FGZQg
	gyJdJBSFICTMjjwj8T83+3Dr4awhUz1BS9d2e
X-Gm-Gg: AZFdTZfj8fNtOvGmtATG1jj2JrUaSX8lzSXK+0WWg3nwF0eKINA0myD5z5FvGYSuqr7
	AtwRLZVtpH+5EmOZFCi2meffOxFCODqP3jSkgxofh7Mqz6kNm9FP9gGVkysn++XZLc3a1G3/F9r
	am0+U5uhzXQpOFeBOtl0FGof6rZqDp/wgoul/ferrriBWJH8/78toV93SQYF5apG7wJ1lscZZeA
	N0Xr8wAVTEi5Pk8z8AyejNFvjv3ij7DCA+INVx9BIEx+5PaXOwv8oEeLeIRNX+6nKdeVB6WaynU
	L282DHOeb9an6PFN6++KM1MWehowe35UNFXsJA9lyNHDiCFX100A5IGa8S/XgzCttFuDRt5jQO0
	0FBl0jGNmMJCvVZ+kK1jxm8uXUeClGfNuAM3zvpr9NIdwtJuOoQ==
X-Received: by 2002:a05:6102:9d8:b0:7a1:f980:e934 with SMTP id ada2fe7eead31-7dd6c1bcb98mr2800995137.16.1797615872521;
        Fri, 18 Dec 2026 09:44:32 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-9a1952526f2sm357295241.8.2026.12.18.09.44.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:44:32 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id A3ED8340622;
	Fri, 18 Dec 2026 09:44:01 -0800 (PST)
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
Subject: Re: [PATCH v3 05/26] NFS: charge write congestion at RPC
 submission, per target client
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Tim Menninger <tmenninger@everpuredata.com>, 
 Gary Kim <gakim@janestreet.com>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261218-nfs-write-congestion-v3-5-1da701b0b38a@kernel.org>
References: <20261218-nfs-write-congestion-v3-0-1da701b0b38a@kernel.org>
 <20261218-nfs-write-congestion-v3-5-1da701b0b38a@kernel.org>
Date: Fri, 18 Dec 2026 17:43:58 +0000
Message-Id: <179761583896.1466430.2826544958742379147.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797615841; l=695;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=urtIgDTDBS6NenIqrS+Wkcv5iCPIu3K0G6JvZsCK4ro=;
 b=kuWtwBNQqcukf2ba3nipKtNVbxDG5aKzYP/Uug2z5MkBxj+zHHFUd/IuzjEqWDH/xOKIku1Xs
 IT1nY1ayqYnAtVazJcl+iXK1wEuEV7t3JvhV6h7oSYSwG7qSbKeEq2z
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

On Fri, 18 Dec 2026 07:46:14 -0500, Jeff Layton <jlayton@kernel.org> wrote:
> Write congestion is accounted per folio: the count goes up in
> nfs_do_writepage() when the folio is marked for writeback and down
> when writeback ends. That has two problems.
> 
> First, the count goes up before the request is sent. Requests queued
> in a pageio descriptor are counted even though they are not in flight,
> so throttling inside the writeback loop is not safe: N writers whose
> queued requests together exceed the OFF threshold could all wait and
> never be woken.
> 
> [...]

Tested-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
